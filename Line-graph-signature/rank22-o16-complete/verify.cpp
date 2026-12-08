#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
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
constexpr int goal=10;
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
B adj[32];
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
ofstream stream("endpoints.bin",ios::binary);
void audit(B left) {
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
bool bridgeless(const vector<E>& K){
 for(size_t excluded=0;excluded<K.size();++excluded){
   B reached=1,old=0;
   while(old!=reached){
     old=reached;
     for(size_t i=0;i<K.size();++i)if(i!=excluded){
       auto [a,b]=K[i]; B pair=bit(a)|bit(b);
       if(pair&reached)reached|=pair;
     }
   }
   if(popcount(reached)!=n)return false;
 }
 return true;
}

int main(int argc,char** argv){
 assert(argc==4);int first=stoi(argv[2]),stop=stoi(argv[3]);assert(0<=first&&first<stop&&stop<=49&&stop-first<=2);
 n=16;marks=13;
 ifstream input(argv[1]);assert(input);int index=0;string line;
 uint64_t total=0;
 ofstream seedlog("bridgeless-seeds.txt");
 while(getline(input,line)){
  istringstream row(line);string key;int id,girth;
  assert(row>>key>>id>>girth&&key=="SEED"&&girth>=5);
  vector<E>K;
  for(int j=0;j<24;j++){
   string s;assert(row>>s);int z=s.find('-');assert(z>=1);
   int a=stoi(s.substr(0,z)),b=stoi(s.substr(z+1));assert(0<=a&&a<b&&b<n);
   K.emplace_back(a,b);
  }
  assert(!(row>>key)&&bridgeless(K));
  int u=index++;if(u<first||u>=stop)continue;
  for(auto [a,b]:K)seedlog<<a<<" "<<b<<" ";
  seedlog<<"\n";
  auto save=total;
  for(B m=bit(marks)-1;m<bit(K.size());m=nextmask(m)){
   total++;
   if(!cert(K,m)){cout<<"FAIL "<<id<<" "<<m<<endl;return 1;}
  }
  assert(total-save==2496144);
 }
 assert(index==49&&total==uint64_t(stop-first)*2496144&&greedy+depth==total&&fail==0);
 cout<<"n=16 shard="<<first<<".."<<stop<<" bridgeless_seeds="<<stop-first<<" masks="<<total<<" greedy="<<greedy<<" audited_exact="<<depth<<" fail="<<fail<<endl;
}
