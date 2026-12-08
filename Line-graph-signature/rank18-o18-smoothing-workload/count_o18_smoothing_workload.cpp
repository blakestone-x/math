#include <chrono>
#include <cstdlib>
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
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=16,N=22;
constexpr uint64_t nodeCap=60'000'000,codeCap=3'400'000,pairCap=644'784;
const auto clock0=chrono::steady_clock::now();
uint64_t nodes=0;
void timeCheck(){
 if(chrono::steady_clock::now()-clock0>=chrono::seconds(20)){cerr<<"wall cap; incomplete"<<endl;exit(2);}
}
B g[24]{};
int degs[18]{};

struct Code {
 array<uint64_t,2> z{};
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

struct Table {
 vector<Code> a;
 size_t total=0;
 static constexpr Code empty{};
 void init(){a.resize(size_t(1)<<22);}
 size_t slotFor(const Code& x)const{
  assert(x!=empty);
  size_t i=Hash{}(x)&(a.size()-1);
  while(a[i]!=empty&&a[i]!=x)i=(i+1)&(a.size()-1);
  return i;
 }
 bool contains(const Code& x)const{return a[slotFor(x)]==x;}
 void insert(const Code& x){auto i=slotFor(x);if(a[i]==empty){a[i]=x;++total;}}
 size_t size()const{return total;}
 void clear(){vector<Code>().swap(a);}
};
static_assert(sizeof(Code)==16);
Table seen;
vector<vector<E>> seeds;
void addBfsRelabellings(int i,int next,B known) {
 if(i==n) {
  Code c;
  for(int a=0;a<n;a++) {
   B nv=g[a]&~(bit(a+1)-1);
   while(nv) c.set(slot[pos[a]][pos[take(nv)]]);
  }
  seen.insert(c);
  if(seen.size()>codeCap){cerr<<"code cap; incomplete"<<endl;exit(2);}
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
 if(seeds.size()>4060){cerr<<"core cap; incomplete"<<endl;exit(2);}
 for(int r=0;r<n;r++) {
  order[0]=r;pos[r]=0;
  addBfsRelabellings(0,1,bit(r));
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(++nodes>nodeCap){cerr<<"core node cap; incomplete"<<endl;exit(2);}
 if(nodes%8192==1)timeCheck();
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

Code encode(const array<int,16>& p){
 Code c;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[p[i]]&bit(p[j]))c.set(slot[i][j]);
 return c;
}
vector<array<int,16>> automorphisms(){
 array<int,16> p{};
 iota(p.begin(),p.end(),0);
 Code id=encode(p);
 vector<array<int,16>> ans;
 auto orders=[&](auto&&self,int i,int next,B known)->void{
  if(i==n){if(encode(p)==id)ans.push_back(p);return;}
  array<int,3> fresh{};int k=0;
  for(B s=g[p[i]]&~known;s;)fresh[k++]=take(s);
  B nk=known|g[p[i]];
  do {
   for(int j=0;j<k;j++)p[next+j]=fresh[j];
   self(self,i+1,next+k,nk);
  }while(next_permutation(fresh.begin(),fresh.begin()+k));
 };
 for(int root=0;root<n;root++){p[0]=root;orders(orders,0,1,bit(root));}
 assert(!ans.empty());
 return ans;
}

template<int V> using Adj=array<B,V>;
template<int V> Adj<V> adjacency(const vector<E>& edges){
 Adj<V> A{};
 for(auto [x,y]:edges){
  assert(0<=x&&x<y&&y<V&&!(A[x]&bit(y)));
  A[x]|=bit(y);A[y]|=bit(x);
 }
 for(B a:A)assert(popcount(a)==3);
 return A;
}

template<int V> int cutClass(const vector<E>& edges,B triangles=0){
 auto A=adjacency<V>(edges);
 const auto toggle=[&](int k){auto [u,v]=edges[k];A[u]^=bit(v);A[v]^=bit(u);};
 const auto reach=[&](){
  B seen=1,q=1;
  while(q){B z=A[take(q)]&~seen;q|=z;seen|=z;}
  return seen;
 };
 assert(reach()==bit(V)-1);
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  if(reach()!=bit(V)-1)return 1;
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   if(reach()!=bit(V)-1)return 2;
   toggle(j);
  }
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   for(int k=j+1;k<int(edges.size());k++){
    toggle(k);B side=reach();toggle(k);
    int nn=popcount(side);
    if(nn>1&&nn<V-1){
     if(triangles&&min(nn,V-nn)==3){
      if(nn>V/2)side^=bit(V)-1;
      if((side&triangles)==side)continue;
     }
     return 3;
    }
   }
   toggle(j);
  }
  toggle(i);
 }
 return 4;
}
int literalCoreCut(const vector<E>& E0){
 int best=4;
 for(B A=1;A<bit(n)-1;A+=2){
  const int s=popcount(A);
  if(s==1||s==n-1)continue;
  int cut=0;
  for(auto[u,v]:E0)cut+=bool(A&bit(u))!=bool(A&bit(v));
  best=min(best,cut);
 }
 return best;
}
template<int V> vector<B> trianglesOf(const Adj<V>& A){
 vector<B> ts;
 for(int a=0;a<V;a++)for(B bs=A[a]&~(bit(a+1)-1);bs;){
  const int b=take(bs);
  for(B cs=A[a]&A[b]&~(bit(b+1)-1);cs;)
   ts.push_back(bit(a)|bit(b)|bit(take(cs)));
 }
 sort(ts.begin(),ts.end());return ts;
}

constexpr int m=24;
struct Parent{
 array<array<int,n>,n> ix{};
 Adj<n> A{};
 vector<B> triangles,squares;
 vector<pair<B,B>> cuts;
};
Parent profile(const vector<E>& edges){
 assert(edges.size()==m);
 Parent P;
 P.A=adjacency<n>(edges);
 for(int i=0;i<m;i++){const auto[u,v]=edges[i];P.ix[u][v]=P.ix[v][u]=i;}
 for(B x:trianglesOf<n>(P.A)){
  const int a=take(x),b=take(x),c=take(x);
  P.triangles.push_back(bit(P.ix[a][b])|bit(P.ix[b][c])|bit(P.ix[a][c]));
 }
 for(int a=0;a<n;a++)for(int c=a+1;c<n;c++){
  for(B N0=P.A[a]&P.A[c];N0;){
   const int b=take(N0);
   for(B rest=N0;rest;){
    const int d=take(rest);
    P.squares.push_back(bit(P.ix[a][b])|bit(P.ix[b][c])|bit(P.ix[c][d])|bit(P.ix[d][a]));
   }
  }
 }
 sort(P.squares.begin(),P.squares.end());
 for(size_t i=0;i<P.squares.size();i+=2){
  assert(i+1<P.squares.size()&&P.squares[i]==P.squares[i+1]);
  if(i+2<P.squares.size())assert(P.squares[i]!=P.squares[i+2]);
 }
 P.squares.erase(unique(P.squares.begin(),P.squares.end()),P.squares.end());
 auto A=P.A;
 const auto toggle=[&](int i){const auto[u,v]=edges[i];A[u]^=bit(v);A[v]^=bit(u);};
 const auto reach=[&](){
  B seen=1,q=1;
  while(q){const B s=A[take(q)]&~seen;seen|=s;q|=s;}
  return seen;
 };
 for(int i=0;i<m;i++){
  toggle(i);
  for(int j=i+1;j<m;j++){
   toggle(j);
   for(int k=j+1;k<m;k++){
    toggle(k);const B side=reach();toggle(k);
    if(popcount(side)<=1||popcount(side)>=n-1)continue;
    B S0=0,S1=0;
    for(int e=0;e<m;e++){
     const auto[x,y]=edges[e];
     const B both=bit(x)|bit(y);
     if((side&both)==both)S0|=bit(e);
     if(!(side&both))S1|=bit(e);
    }
    assert(popcount(S0)+popcount(S1)==m-3);
    P.cuts.emplace_back(S0,S1);
   }
   toggle(j);
  }
  toggle(i);
 }
 sort(P.cuts.begin(),P.cuts.end());
 assert(adjacent_find(P.cuts.begin(),P.cuts.end())==P.cuts.end());
 return P;
}
bool crossEndpoint(const Adj<n>& A,const E& e,const E& f){
 const auto[a,b]=e;const auto[c,d]=f;
 return bool((A[a]|A[b])&(bit(c)|bit(d)));
}
struct Result{
 uint64_t disjoint=0,hitTriangles=0,allLegal=0,four=0,high=0,orbitFour=0,orbitHigh=0;
};
int main(){
 seen.init();generateSeeds();
 assert(seeds.size()==4060&&nodes==54800818&&seen.size()==3311918);
 cout<<"parent catalogue "<<seeds.size()<<" BFS codes "<<seen.size()<<" prefix nodes "<<nodes<<endl;
 seen.clear();
 array<uint64_t,5> cutBins{},active{};
 Result counts;
 uint64_t burnside=0,triangleFreeParents=0,cyclicParents=0,activeG4=0,activeHigh=0;
 uint64_t maxOrbits=0,maxLegal=0;
 for(size_t gid=0;gid<seeds.size();gid++){
  if(gid%64==0)timeCheck();
  const auto& e=seeds[gid];
  const int cut=cutClass<n>(e);++cutBins[cut];
  if(cut<3)continue;
  const Parent P=profile(e);
  assert(P.cuts.empty()==(cut==4));
  triangleFreeParents+=P.triangles.empty();cyclicParents+=(cut==4);
  // Type 1 denotes a prospective child with a square; type 2 has
  // girth >=5.  No order-18 adjacency is created in this program.
  array<array<int,m>,m> grade{};
  uint64_t raw=0,n4=0,n5=0,kept=0;
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){
   auto [a,b]=e[i];auto[c,d]=e[j];
   if(a==c||a==d||b==c||b==d)continue;
   ++raw;
   if(++counts.disjoint>pairCap){cerr<<"parent pair cap; incomplete"<<endl;return 2;}
   const B x=bit(i)|bit(j);
   if(any_of(P.triangles.begin(),P.triangles.end(),[&](B T){return !(T&x);}))continue;
   ++counts.hitTriangles;
   if(any_of(P.cuts.begin(),P.cuts.end(),[&](auto cc){return !(cc.first&x)||!(cc.second&x);}))continue;
   ++kept;++counts.allLegal;
   bool square=(!P.triangles.empty()||crossEndpoint(P.A,e[i],e[j])
       ||any_of(P.squares.begin(),P.squares.end(),[&](B S){return !(S&x);}));
   grade[i][j]=grade[j][i]=square?1:2;
   counts.four+=square;counts.high+=!square;
   n4+=square;n5+=!square;
  }
  assert(raw==228&&kept==n4+n5);
  active[cut]+=kept>0;activeG4+=n4>0;activeHigh+=n5>0;
  maxLegal=max(maxLegal,kept);
  if(!kept)continue;
  fill(begin(g),end(g),0);fill(begin(degs),end(degs),0);
  for(auto [u,v]:e)link(u,v);
  vector<array<int,m>> group;
  for(const auto& p:automorphisms()){
   array<int,m> image{};
   for(int i=0;i<m;i++){
    const auto[u,v]=e[i];image[i]=P.ix[p[u]][p[v]];
   }
   group.push_back(image);
  }
  uint64_t f4=0,f5=0,o4=0,o5=0;
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(const int y=grade[i][j]){
   const B x=bit(i)|bit(j);
   bool can=true;
   for(const auto& p:group){
    assert(grade[p[i]][p[j]]==y);
    const B z=bit(p[i])|bit(p[j]);
    can&=z>=x;
    f4+=y==1&&z==x;f5+=y==2&&z==x;
   }
   o4+=y==1&&can;o5+=y==2&&can;
  }
  assert(f4==o4*group.size()&&f5==o5*group.size());++burnside;
  counts.orbitFour+=o4;counts.orbitHigh+=o5;
  maxOrbits=max(maxOrbits,o4+o5);
 }
 timeCheck();
 assert((cutBins==array<uint64_t,5>{0,186,1046,2221,607}));
 assert(counts.disjoint==pairCap&&cyclicParents==607&&triangleFreeParents==750);
 assert(active[3]==1794&&active[4]==607&&activeG4==2401&&activeHigh==449);
 assert(counts.hitTriangles==235770&&counts.allLegal==201252&&counts.four==186698&&counts.high==14554);
 assert(counts.orbitFour==134783&&counts.orbitHigh==9214&&burnside==2401);
 assert(maxLegal==228&&maxOrbits==228);
 cout<<"3-edge-connected parents "<<cutBins[3]+cutBins[4]<<" triangle-free parents "<<triangleFreeParents
     <<" cyclic4 parents "<<cyclicParents<<" active nontrivial-cut parents "<<active[3]
     <<" active cyclic4 parents "<<active[4]<<" active g4 "<<activeG4<<" active high "<<activeHigh<<endl;
 cout<<"prospective disjoint pairs "<<counts.disjoint<<" triangle-hitting "<<counts.hitTriangles
     <<" pass all pretests "<<counts.allLegal<<" square child "<<counts.four<<" high child "<<counts.high<<endl;
 cout<<"parent automorphism orbits square "<<counts.orbitFour<<" high "<<counts.orbitHigh
     <<" maximum legal pairs/parent "<<maxLegal<<" maximum orbits/parent "<<maxOrbits
     <<" Burnside parent audits "<<burnside<<endl;
}
