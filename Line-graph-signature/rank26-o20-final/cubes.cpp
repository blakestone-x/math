#include <fstream>
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=20,marks=15;
B g[35]{};
int degs[20]{};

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
int slot[20][20],order[20],pos[20];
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
 B prohibited=bit(u),front=prohibited;
 for(int d=0;d<4;d++){
  B next=0;
  for(B q=front;q;)next|=g[take(q)];
  front=next&~prohibited;
  prohibited|=front;
 }
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))){
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++) {
  link(0,u);link(u,2*u+2);link(u,2*u+3);
 }
 generate(4,5,10);
}

struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,12> part{};int k=0; };
struct Cube { B p=0,n=0; };
struct Dsu {
 array<int,35> p;
 Dsu(){iota(p.begin(),p.end(),0);}
 int root(int a){while(p[a]!=a)a=p[a];return a;}
 bool join(int a,int b){
  a=root(a);b=root(b);
  if(a==b)return false;
  p[a]=b;return true;
 }
};
vector<Link> L;
B adj[35];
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
using W=uint64_t;
uint64_t fallback=0,attempted=0;
int choose[31][31]{};
struct Cert { W edges=0; Cube cube; int size=0; };
int capacity(Cube c) {
 int w=marks-popcount(c.p),f=30-popcount(c.p|c.n);
 if(w<0||w>f)return 0;
 return choose[f][w];
}
Cert makeCert(const vector<E>& K,B mask,W chosen,B used) {
 Cube cube;
 for(W z=chosen;z;z&=z-1){
  auto l=L[countr_zero(z)];
  if(l.a>=n||l.b>=n)cube.p|=bit(l.seed);
  else cube.n|=bit(l.seed);
 }
 Dsu uf;
 for(auto l:L)if((used&l.nodes)==l.nodes){
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 // Protect only marked direct edges that would create cycles in the union.
 for(B z=mask&~cube.p;z;){
  int j=take(z);
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))&&!uf.join(a,b))cube.p|=bit(j);
 }
 assert((cube.p&mask)==cube.p&&!(cube.n&mask));
 return {chosen,cube,capacity(cube)};
}
void auditCert(const vector<E>& K,B mask,Cert c) {
 assert(popcount(c.edges)==12);
 assert(!(c.cube.p&c.cube.n));
 assert((c.cube.p&mask)==c.cube.p&&!(c.cube.n&mask));
 B used=0;
 for(W z=c.edges;z;z&=z-1){
  auto l=L[countr_zero(z)];
  assert(!(used&l.nodes));
  used|=l.nodes;
  if(l.a>=n||l.b>=n)assert(c.cube.p&bit(l.seed));
  else assert(c.cube.n&bit(l.seed));
 }
 assert(popcount(used)==24);
 Dsu uf;
 for(const Link& l:L)if((l.a>=n||l.b>=n)&&(used&l.nodes)==l.nodes){
  assert(c.cube.p&bit(l.seed));
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 for(int j=0;j<int(K.size());j++)if(!(c.cube.p&bit(j))){
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))){
   bool ok=uf.join(a,b);assert(ok);
  }
 }
}
bool exact(const vector<E>& K,B mask,int start,int need,const Forest& F,W e,Cert& answer) {
 if(!need){answer=makeCert(K,mask,e,F.used);return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(K,mask,j+1,need-1,G,e|(W(1)<<j),answer))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
Cert witness(const vector<E>& K,B mark,int greedtries) {
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=n;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==35&&L.size()==45);
 int perm[48];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t state=0xf81af2b7^mark;
 Cert best;
 for(int r=0;r<greedtries;r++){
  attempted++;
  W used=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;used|=W(1)<<z;
   if(++h==12){
    Cert C=makeCert(K,mark,used,F.used);
    if(C.size>best.size)best=C;
    break;
   }
  }
  if(best.size>=10000)break;
  for(int j=int(L.size())-1;j>0;j--)swap(perm[j],perm[rnd(state)%(j+1)]);
  if(r%4<=1)directFirst();
 }
 if(!best.size){
  fallback++;
  if(!exact(K,mark,0,12,Forest{},0,best))return {};
 }
 auditCert(K,mark,best);
 return best;
}
constexpr int lo=6,hi=24;
constexpr B LOW=bit(lo)-1,HIGH=bit(hi)-1;
W lowCube[64][64][7];
vector<W> uncovered(bit(hi));
vector<W> nonempty(bit(hi-6));
uint64_t raw=0,cubes=0,removed=0,wordTouches=0;
void seedMask(B m){
 W z=W(1)<<(m&LOW);
 W& u=uncovered[m>>lo];
 assert(!(u&z));
 if(!u){B h=m>>lo; nonempty[h>>6]|=W(1)<<(h&63);}
 u|=z;raw++;
}
void colors(B a,B c,int need){
 if(!need){seedMask(c);return;}
 while(popcount(a)>=need){
  int j=take(a);
  colors(a,c|bit(j),need-1);
 }
}
uint64_t removeCube(Cube c){
 const B p=c.p>>lo,no=c.n>>lo;
 const W* pat=lowCube[c.p&LOW][c.n&LOW];
 uint64_t cnt=0;
 int need=marks-popcount(p);
 auto descend=[&](auto&& self,B a,B m,int k,W pattern)->void {
  if(!k){
   wordTouches++;
   W& w=uncovered[m];
   if(w){
    cnt+=popcount(w&pattern);
    w&=~pattern;
    if(!w)nonempty[m>>6]&=~(W(1)<<(m&63));
   }
   return;
  }
  for(;popcount(a)>=k;){
   int h=take(a);
   self(self,a,m|bit(h),k-1,pattern);
  }
 };
 B avail=HIGH&~(p|no);
 int exactCapacity=0;
 for(int k=0;k<=6;k++)if(pat[k]&&need>=k&&need-k<=popcount(avail)){
  exactCapacity+=popcount(pat[k])*choose[popcount(avail)][need-k];
  descend(descend,avail,p,need-k,pat[k]);
 }
 assert(exactCapacity==capacity(c));
 return cnt;
}
int main(int argc,char**argv){
 generateSeeds();
 assert(argc==4);
 ofstream certs(argv[3]); assert(certs);
 cerr<<"girth>=6 seeds "<<seeds.size()<<" ; BFS codes "<<seen.size()<<endl;
 assert(seeds.size()==32);
 seen.clear();seen.rehash(0);
 int start=argc>1?stoi(argv[1]):0, stop=argc>2?stoi(argv[2]):int(seeds.size());
 int tries=8;
 assert(0<=start&&start<=stop&&stop<=int(seeds.size())&&tries>=1);
 for(int i=0;i<31;i++){
  choose[i][0]=choose[i][i]=1;
  for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 for(B p=0;p<=LOW;p++)for(B no=0;no<=LOW;no++)if(!(p&no))
  for(B m=0;m<=LOW;m++)if((m&p)==p&&!(m&no))
   lowCube[p][no][popcount(m)]|=W(1)<<m;
 int active=0;
 for(int s=start;s<stop;s++){
  const auto& K=seeds[s];
  uint64_t oldRaw=raw,oldCubes=cubes,oldWords=wordTouches,oldFallback=fallback;
  certs<<"seed "<<s;
  for(auto [a,b]:K) certs<<" "<<a<<"-"<<b;
  certs<<'\n';
  colors(bit(30)-1,0,marks);
  assert(raw-oldRaw==155117520);
  if(raw==oldRaw)continue;
  active++;
  for(B w=0;w<bit(hi-6);w++)while(nonempty[w]){
   B h=(w<<6)|countr_zero(nonempty[w]);
   assert(uncovered[h]);
   B cand=(h<<lo)|countr_zero(uncovered[h]);
   Cert x=witness(K,cand,tries);
   if(!x.size) {
    cout<<"FAIL girth>=6 seed="<<s<<" mask="<<cand;
    for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;
    cout<<endl;return 1;
   }
   uint64_t ct=removeCube(x.cube);
   assert(ct>0&&!(uncovered[h]&(W(1)<<(cand&LOW))));
   certs<<"cube "<<cand<<" "<<x.cube.p<<" "<<x.cube.n<<" "<<ct;
   for(W z=x.edges;z;z&=z-1){
    Link l=L[countr_zero(z)];
    certs<<" "<<l.a<<"-"<<l.b;
   }
   certs<<'\n';
   assert(certs);
   removed+=ct;cubes++;
  }
  assert(raw==removed);
  if(stop-start<=20||s%100==0)
   cerr<<"seed "<<s<<" masks "<<raw-oldRaw<<" cubes "<<cubes-oldCubes
       <<" words "<<wordTouches-oldWords<<" fallback "<<fallback-oldFallback<<endl;
 }
 if(start==0&&stop==32){
  assert(active==32&&raw==4963760640ULL&&removed==raw);
 }
 cout<<"ordinary=20 girth>=6 seeds="<<start<<".."<<stop
     <<" active="<<active<<" raw="<<raw<<" covered="<<removed<<" cubes="<<cubes<<" word-touches="<<wordTouches
     <<" greedy-attempts="<<attempted<<" fallbacks="<<fallback<<endl;
}
