#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <functional>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

int n,marks;
constexpr int goal=9;
B g[24]{};
int degs[18]{};

struct Code {
 array<uint64_t,3> z{};
 bool operator==(const Code&) const=default;
 void set(int i) { z[i/64]|=uint64_t(1)<<(i%64); }
};
struct Hash {
 size_t operator()(const Code& c) const {
  uint64_t h=0x4aea92420ebf1b37ULL;
  for(auto z:c.z) {
   h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);
   h=(h^(h>>27))*0x94d049bb133111ebULL;
  }
  return h;
 }
};
int slot[18][18],order[18],pos[18];
unordered_set<Code,Hash> seen;
vector<vector<E>> seeds;
void addBfsRelabellings(int i,int next,B known) {
 if(i==n) {
  Code c;
  for(int a=0;a<n;a++) {
   B nv=g[a]&~(bit(a+1)-1);
   while(nv) c.set(slot[pos[a]][pos[take(nv)]]);
  }
  seen.insert(c);
  return;
 }
 assert(i<next);
 array<int,3> fresh{};
 int k=0;
 for(B z=g[order[i]]&~known;z;) fresh[k++]=take(z);
 B nk=known|g[order[i]];
 do {
  for(int j=0;j<k;j++) pos[fresh[j]]=next+j,order[next+j]=fresh[j];
  addBfsRelabellings(i+1,next+k,nk);
 } while(next_permutation(fresh.begin(),fresh.begin()+k));
}
void record() {
 Code c;
 vector<E> es;
 for(int i=0;i<n;i++){
  B m=g[i]&~(bit(i+1)-1);
  while(m){int j=take(m);es.emplace_back(i,j);c.set(slot[i][j]);}
 }
 assert(es.size()==size_t(3*n/2));
 if(seen.contains(c))return;
 seeds.push_back(es);
 for(int r=0;r<n;r++) {
  order[0]=r;pos[r]=0;
  addBfsRelabellings(0,1,bit(r));
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}
 B prohibited=bit(u)|g[u];
 
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++)link(0,u);
 generate(1,2,4);
}

struct Link {int a,b; B nodes;};
struct Forest {B used=0; array<B,goal> part{};int k=0;};
B adj[28];
vector<Link> links;
bool extend(const Forest& before,Forest& after,const Link& e) {
 if(before.used&e.nodes)return false;
 const B a=adj[e.a]&before.used,b=adj[e.b]&before.used;
 after.used=before.used|e.nodes;
 after.k=0;
 B merged=e.nodes;
 for(int k=0;k<before.k;k++) {
  B p=before.part[k],v=p&a,w=p&b;
  if(v&&w)return false;
  B z=v|w;
  if(z&(z-1))return false;
  if(z)merged|=p;
  else after.part[after.k++]=p;
 }
 after.part[after.k++]=merged;
 return true;
}
ofstream stream;
B currentMask=0;
void audit(B left) {
 stream.write(reinterpret_cast<const char*>(&currentMask),sizeof(currentMask));
 stream.write(reinterpret_cast<const char*>(&left),sizeof(left));
 assert(stream);
 int twiceEdges=0,components=0;
 assert(popcount(left)==2*goal);
 for(B m=left;m;)twiceEdges+=popcount(adj[take(m)]&left);
 while(left){
   ++components; B todo=bit(take(left));
   while(todo){B reach=adj[take(todo)]&left;todo|=reach;left^=reach;}
 }
 assert(twiceEdges==2*(2*goal-components));
}
bool exact(int i,int k,const Forest& f) {
 if(!k){audit(f.used);return true;}
 if(i+k>int(links.size()))return false;
 for(int j=i;j+k<=int(links.size());j++){
  Forest a;
  if(extend(f,a,links[j])&&exact(j+1,k-1,a))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
uint64_t greedy=0,depth=0,fail=0;
bool cert(const vector<E>& K,B mask) {
 fill(adj,adj+n+marks,0);
 links.clear();
 auto add=[&](int a,int b) {adj[a]|=bit(b);adj[b]|=bit(a);links.push_back({a,b,bit(a)|bit(b)});};
 int t=n;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mask&bit(i)){add(a,t);add(t++,b);}
  else add(a,b);
 }
 assert(t==n+marks);
 int perm[40];
 iota(perm,perm+links.size(),0);
 stable_sort(perm,perm+links.size(),[](int a,int b){
  int da=popcount(adj[links[a].a])+popcount(adj[links[a].b]);
  int db=popcount(adj[links[b].a])+popcount(adj[links[b].b]);
  return da<db;
 });
 uint32_t r=0xf81af2b7;
 for(int attempt=0;attempt<10;attempt++) {
  Forest before;
  int k=0;
  for(int j=0;j<int(links.size());j++) {
   Forest after;
   if(!extend(before,after,links[perm[j]]))continue;
   before=after;
   if(++k==goal){
    audit(before.used);
    ++greedy;return true;
   }
  }
  for(int i=int(links.size())-1;i>0;i--)swap(perm[i],perm[rnd(r)%(i+1)]);
 }
 if(exact(0,goal,Forest{})){++depth;return true;}
 ++fail;return false;
}
B nextmask(B b) {
 B f=b&-b,r=b+f;
 return (((r^b)>>2)/f)|r;
}

int main(int argc,char** argv){
 assert(argc==4);
 const string sel=argv[1];
 const int lo=0,hi=stoi(argv[2]);const uint64_t quota=stoull(argv[3]);
 assert(lo>=0&&lo<hi&&hi<=5646&&hi-lo<=600&&quota<=900000);
 n=18;marks=10;
 ifstream input("scope-"+sel+".txt");
 stream.open("endpoints-"+sel+".bin",ios::binary);
 assert(input&&stream);
 int row=lo,id,active=0;uint64_t total=0;
 while(input>>id){
  int seed,mode,j1,j2,j3,want;assert(input>>seed>>mode>>j1>>j2>>j3>>want);assert(id==row++&&id<hi&&want>0&&seed>=0&&seed<455);
  array<B,27> C;
  for(B& v:C){assert(input>>v);assert((v>>27)==0);}
  for(int i=0;i<27;i++){assert((C[i]&bit(i))==0);for(B v=C[i];v;){int j=take(v);assert(C[j]&bit(i));}}
  vector<E>K(27);array<int,18> deg{};
  for(auto& [a,b]:K){assert(input>>a>>b);assert(a>=0&&a<b&&b<n);deg[a]++;deg[b]++;}
  assert(is_sorted(K.begin(),K.end()));
  for(int d:deg)assert(d==3);
  if(want==0)continue;
  active++;uint64_t before=total;B prev=0;
  function<void(B,int,B)> go=[&](B avail,int left,B chosen){
   if(!left){
    assert(chosen>prev);prev=chosen;currentMask=chosen;total++;
    if(!cert(K,chosen)){cout<<"FAIL seed "<<id<<" mask "<<chosen<<endl;exit(1);}
    return;
   }
   if(popcount(avail)<left)return;
   for(B rest=avail;rest;){
    int i=take(rest);B below=avail&(bit(i)-1)&~C[i];
    if(popcount(below)>=left-1)go(below,left-1,chosen|bit(i));
   }
  };
  assert(mode>=1&&mode<=3&&j1>=9&&j1<27);
 B chosen=bit(j1);int low=j1;
 if(mode>=2){assert(j2>=0&&j2<low);chosen|=bit(j2);low=j2;}else assert(j2==-1);
 if(mode==3){assert(j3>=0&&j3<low);chosen|=bit(j3);low=j3;}else assert(j3==-1);
 B avail=bit(low)-1;
 for(B f=chosen;f;){int i=take(f);assert(!(C[i]&chosen));avail&=~C[i];}
 go(avail,marks-mode,chosen);
  assert(total-before==uint64_t(want));
 }
 assert(input.eof()&&row==hi&&total==quota&&greedy+depth==total&&fail==0);
 cout<<"selector="<<sel<<" rows="<<hi-lo<<" active="<<active<<" masks="<<total<<" greedy="<<greedy<<" audited_fallback="<<depth<<endl;
}
