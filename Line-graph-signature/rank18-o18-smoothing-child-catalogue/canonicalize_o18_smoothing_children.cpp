#include <fstream>
#include <set>
#include <sstream>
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

constexpr int n=16;
constexpr uint64_t nodeCap=60'000'000,codeCap=3'400'000,pairCap=644'784;
const auto clock0=chrono::steady_clock::now();
uint64_t nodes=0;
int wallSeconds=20;
void timeCheck(){
 if(chrono::steady_clock::now()-clock0>=chrono::seconds(wallSeconds)){cerr<<"wall cap; incomplete"<<endl;exit(2);}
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

struct ChildCode {
 array<uint64_t,3> z{};
 bool operator==(const ChildCode&)const=default;
 void set(int i){assert(0<=i&&i<153);z[i/64]|=uint64_t(1)<<(i%64);}
};
constexpr int N=18, newM=27;
constexpr uint64_t expectedFour=134783,expectedHigh=9214,pilotFour=2048;
constexpr int childNodesCap=20'000;
constexpr uint64_t globalCanonCap=20'000'000;
using Colours=array<int,N>;
using Child=Adj<N>;
uint64_t irNodes=0,irLeaves=0,canonCalls=0,relabelAudits=0,cutAudits=0;
int maxIrNodes=0,maxIrLeaves=0;
array<array<int,N>,N> cslot{};
struct Canonical {
 ChildCode key{};
 array<int,N> order{};
 int nodes=0,leaves=0;
};
ChildCode childCode(const Child&A,const array<int,N>&p){
 ChildCode c;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(A[p[i]]&bit(p[j]))c.set(cslot[i][j]);
 return c;
}
Child decode(const ChildCode& Q){
 Child g{};
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
  int k=cslot[i][j];
  if(Q.z[k/64]&(uint64_t(1)<<(k%64))){g[i]|=bit(j);g[j]|=bit(i);}
 }
 for(B x:g)assert(popcount(x)==3);
 return g;
}
Child relabel(const Child&A,const array<int,N>&p){
 Child h{};
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(A[p[i]]&bit(p[j])){
  h[i]|=bit(j);h[j]|=bit(i);
 }
 return h;
}
using NB=array<array<int,3>,N>;
NB neighbors(const Child&A){
 NB B0{};
 for(int i=0;i<N;i++){
  B q=A[i];
  assert(popcount(q)==3);
  for(int& x:B0[i])x=take(q);
 }
 return B0;
}
Colours initial(const Child&A,const NB& neighbor){
 array<array<int,24>,N> profile{};
 for(int r=0;r<N;r++){
  B seen=bit(r),front=seen;
  for(int d=0;front;d++){
   profile[r][d]=popcount(front);
   if(d>=17)break;
   B next=0;
   for(B q=front;q;)next|=A[take(q)];
   front=next&~seen;seen|=front;
  }
  assert(seen==bit(N)-1);
  array<int,N> u{},v{};
  u[r]=1;
  for(int d=1;d<=9;d++){
   for(int j=0;j<N;j++){
    const auto[a,b,c]=neighbor[j];
    v[j]=u[a]+u[b]+u[c];
   }
   u=v;
   if(d>=4)profile[r][18+d-4]=u[r];
  }
 }
 array<int,N> order{};
 iota(order.begin(),order.end(),0);
 sort(order.begin(),order.end(),[&](int a,int b){return profile[a]<profile[b];});
 Colours c{};
 int k=0;
 for(int i=0;i<N;i++){
  if(i&&profile[order[i-1]]!=profile[order[i]])++k;
  c[order[i]]=k;
 }
 return c;
}
int refine(Colours& C,int colours,const NB& neighbor){
 while(colours<N){
  array<pair<int,int>,N> info{};
  for(int i=0;i<N;i++){
   const auto [u,v,w]=neighbor[i];
   int a=C[u],b=C[v],c=C[w];
   if(a>b)swap(a,b);
   if(b>c)swap(b,c);
   if(a>b)swap(a,b);
   info[i]={(((C[i]<<5)|a)<<10)|(b<<5)|c,i};
  }
  sort(info.begin(),info.end());
  int k=0;
  for(int i=0;i<N;i++){
   if(i&&info[i-1].first!=info[i].first)++k;
   C[info[i].second]=k;
  }
  assert(k+1>=colours);
  if(k+1==colours)break;
  colours=k+1;
 }
 return colours;
}
Canonical canonical(const Child&A){
 Canonical best;
 best.key.z.fill(UINT64_MAX);
 const auto NB0=neighbors(A);
 Colours base=initial(A,NB0);
 auto search=[&](auto&&self,Colours C,int colours)->void{
  if(++best.nodes>childNodesCap||++irNodes>globalCanonCap){cerr<<"canonical node cap; incomplete"<<endl;exit(2);}
  colours=refine(C,colours,NB0);
  if(colours==N){
   ++best.leaves;++irLeaves;
   array<int,N> p{};
   for(int i=0;i<N;i++)p[C[i]]=i;
   const ChildCode candidate=childCode(A,p);
   if(candidate.z<best.key.z){best.key=candidate;best.order=p;}
   return;
  }
  array<int,N> sizes{};
  for(int x:C)++sizes[x];
  int pick=-1;
  for(int i=0;i<colours;i++)if(sizes[i]>1&&(pick<0||sizes[i]<sizes[pick]))pick=i;
  assert(pick>=0);
  for(int v=0;v<N;v++)if(C[v]==pick){
   Colours next=C;
   for(int j=0;j<N;j++)if(j!=v&&next[j]>=pick)++next[j];
   self(self,next,colours+1);
  }
 };
 search(search,base,1+*max_element(base.begin(),base.end()));
 assert(best.leaves>0&&best.key.z[2]!=UINT64_MAX);
 assert(decode(best.key)==relabel(A,best.order));
 ++canonCalls;maxIrNodes=max(maxIrNodes,best.nodes);maxIrLeaves=max(maxIrLeaves,best.leaves);
 return best;
}
using Keys=set<array<uint64_t,3>>;
Child makeChild(const vector<E>& e,int i,int j,bool square){
 vector<E> f;
 const auto [a,b]=e[i];const auto [c,d]=e[j];
 for(int k=0;k<m;k++)if(k!=i&&k!=j)f.push_back(e[k]);
 for(int v:{a,b})f.emplace_back(v,16);
 for(int v:{c,d})f.emplace_back(v,17);
 f.emplace_back(16,17);
 sort(f.begin(),f.end());
 const auto A=adjacency<N>(f);
 assert(trianglesOf<N>(A).empty());
 int squares=0;
 for(int u=0;u<N;u++)for(int v=u+1;v<N;v++){
  const int z=popcount(A[u]&A[v]);squares+=z*(z-1)/2;
 }
 assert(squares%2==0&&(squares>0)==square);
 vector<E> back;
 for(int u=0;u<16;u++)for(B q=A[u]&(bit(16)-1)&~(bit(u+1)-1);q;)back.emplace_back(u,take(q));
 for(int v:{16,17}){
  B q=A[v]&(bit(16)-1);assert(popcount(q)==2);
  int x=take(q),y=take(q);back.emplace_back(x,y);
 }
 sort(back.begin(),back.end());assert(back==e);
 return A;
}
vector<E> edgesOf(const Child&A){
 vector<E> e;
 for(int i=0;i<N;i++)for(B q=A[i]&~(bit(i+1)-1);q;)e.emplace_back(i,take(q));
 assert(e.size()==newM);
 return e;
}
void auditChild(const Child&A,const ChildCode& c,uint64_t i){
 if(i%257==1){
  array<int,N> p{};iota(p.begin(),p.end(),0);
  uint64_t x=i+1;
  for(int j=N-1;j>0;j--){
   x=x*6364136223846793005ULL+1;
   swap(p[j],p[x%uint64_t(j+1)]);
  }
  assert(canonical(relabel(A,p)).key==c);++relabelAudits;
 }
 if(i%509==1){assert(cutClass<N>(edgesOf(A))==4);++cutAudits;}
}
Keys knownHigh(const string& filename){
 ifstream in(filename);assert(in);
 array<bool,455> used{};
 Keys K;
 int types=0;
 for(string line;getline(in,line);)if(line.rfind("type ",0)==0){
  istringstream words(line);
  string w;int i=-1,cid=-1;
  words>>w>>i;assert(w=="type"&&i==types++);
  words>>w>>cid;assert(w=="core"&&0<=cid&&cid<455);
  if(used[cid])continue;
  used[cid]=true;
  const auto z=line.find(':');assert(z!=string::npos);
  istringstream row(line.substr(z+1));
  vector<E> es;
  for(string e;row>>e;){
   size_t q=e.find('-');assert(q!=string::npos);
   es.emplace_back(stoi(e.substr(0,q)),stoi(e.substr(q+1)));
  }
  assert(es.size()==33);
  const auto A=adjacency<22>(es);
  auto T=trianglesOf<22>(A);
  assert(T.size()==2&&!(T[0]&T[1]));
  array<int,22> p{};
  iota(p.begin(),p.end(),0);
  for(B t:T){int j=countr_zero(t);while(t)p[take(t)]=j;}
  vector<E> e;
  for(auto[u,v]:es)if(p[u]!=p[v])e.emplace_back(min(p[u],p[v]),max(p[u],p[v]));
  sort(e.begin(),e.end());assert(e.size()==newM);
  const auto H=adjacency<N>(e);
  const auto c=canonical(H);
  assert(K.insert(c.key.z).second);
 }
 assert(types==42122&&K.size()==454);
 return K;
}

uint64_t automorphismNodes=0,automorphismMatches=0,unrootedCutAudits=0;
int edgeOrbitsDirect(const Child& A){
 const auto nb=neighbors(A);
 Colours color=initial(A,nb);
 refine(color,1+*max_element(color.begin(),color.end()),nb);
 const auto E0=edgesOf(A);
 array<array<int,N>,N> ix{};
 for(int i=0;i<newM;i++){
  auto [u,v]=E0[i];ix[u][v]=ix[v][u]=i;
 }
 array<int,newM> parent{};iota(parent.begin(),parent.end(),0);
 const auto root=[&](int z){while(parent[z]!=z)z=parent[z];return z;};
 array<int,N> img{};img.fill(-1);
 int localNodes=0,localAut=0;
 constexpr uint64_t globalAutoCap=10'000'000;
 const B all=bit(N)-1;
 auto visit=[&](auto&&self,B assigned,B used)->void{
  if(++localNodes>childNodesCap||++automorphismNodes>globalAutoCap){cerr<<"direct automorphism cap; incomplete"<<endl;exit(2);}
  if(assigned==all){
   assert(relabel(A,img)==A);
   ++localAut;++automorphismMatches;
   for(int k=0;k<newM;k++){
    const auto [x,y]=E0[k];
    int a=root(k),b=root(ix[img[x]][img[y]]);
    if(a!=b)parent[a]=b;
   }
   return;
  }
  int chosen=-1,smallest=N+1;
  B choice=0;
  for(B z=all&~assigned;z;){
   const int u=take(z);B good=0;
   for(B q=all&~used;q;){
    const int v=take(q);
    if(color[u]!=color[v])continue;
    bool equal=true;
    for(B k=assigned;k;){
     const int w=take(k);
     if(bool(A[u]&bit(w))!=bool(A[v]&bit(img[w]))){equal=false;break;}
    }
    if(equal)good|=bit(v);
   }
   const int size=popcount(good);
   if(!size)return;
   if(size<smallest){smallest=size;chosen=u;choice=good;}
  }
  assert(chosen>=0);
  for(B q=choice;q;){
   int v=take(q);
   img[chosen]=v;
   self(self,assigned|bit(chosen),used|bit(v));
  }
  img[chosen]=-1;
 };
 visit(visit,0,0);
 assert(localAut>=1);
 int orbits=0;
 for(int i=0;i<newM;i++)orbits+=root(i)==i;
 return orbits;
}
uint64_t auditUnrooted(const Keys& K){
 uint64_t roots=0;
 for(const auto& bits:K){
  if(unrootedCutAudits%128==0)timeCheck();
  const auto G=decode(ChildCode{bits});
  assert(cutClass<N>(edgesOf(G))==4);++unrootedCutAudits;
  assert(canonical(G).key.z==bits);
  roots+=edgeOrbitsDirect(G);
 }
 return roots;
}
int main(int argc,char**argv){
 assert(argc==3);
 string mode=argv[1];
 assert(mode=="--pilot"||mode=="--complete");
 const bool full=mode=="--complete";
 wallSeconds=full?55:20;
 const uint64_t limitFour=full?expectedFour:pilotFour;
 int cs=0;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)cslot[i][j]=cslot[j][i]=cs++;
 assert(cs==153);
 const Keys highReference=knownHigh(argv[2]);
 Keys fours,highs;
 uint64_t madeFour=0,madeHigh=0;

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
   if(!can)continue;
   if(y==1&&madeFour==limitFour)continue;
   if(y==2&&madeHigh==expectedHigh){cerr<<"high child cap; incomplete"<<endl;return 2;}
   const auto H=makeChild(e,i,j,y==1);
   const auto C=canonical(H);
   if(y==1){++madeFour;fours.insert(C.key.z);auditChild(H,C.key,madeFour);}
   else {++madeHigh;highs.insert(C.key.z);auditChild(H,C.key,madeHigh);}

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
 assert(madeFour==limitFour&&madeHigh==expectedHigh&&highs==highReference);
 assert(highs.size()==454&&maxIrNodes==379&&maxIrLeaves==216);
 if(full){
  assert(fours.size()==5646&&canonCalls==145012&&irNodes==213419&&irLeaves==179496);
  assert(relabelAudits==561&&cutAudits==284);
 }else{
  assert(fours.size()==1221&&canonCalls==11760&&irNodes==22881&&irLeaves==17477);
  assert(relabelAudits==44&&cutAudits==24);
 }
 cout<<"mode "<<(full?"complete":"pilot")<<" constructed g4 "<<madeFour<<" unique g4 "<<fours.size()
     <<" constructed high "<<madeHigh<<" unique high "<<highs.size()
     <<" exact high reference equality 1"<<endl;
 cout<<"canonical calls "<<canonCalls<<" nodes "<<irNodes<<" leaves "<<irLeaves
     <<" max nodes "<<maxIrNodes<<" max leaves "<<maxIrLeaves
     <<" relabel audits "<<relabelAudits<<" dispersed cut audits "<<cutAudits<<endl;
 const uint64_t highRoots=auditUnrooted(highs);
 assert(highRoots==expectedHigh);
 const uint64_t fourRoots=full?auditUnrooted(fours):0;
 if(full){
  assert(fourRoots==expectedFour&&unrootedCutAudits==6100&&automorphismNodes==164258&&automorphismMatches==9328);
 }else assert(unrootedCutAudits==454&&automorphismNodes==20510&&automorphismMatches==1121);
 cout<<"independent edge-orbit totals high "<<highRoots<<" g4 "<<fourRoots
     <<" complete unrooted cut audits "<<unrootedCutAudits<<" automorphism search nodes "<<automorphismNodes
     <<" exact automorphisms "<<automorphismMatches<<endl;
 if(full){
  int id=0;
  for(const auto& key:fours){
   cout<<"g4 core "<<id++<<" :";
   for(auto[u,v]:edgesOf(decode(ChildCode{key})))cout<<" "<<u<<"-"<<v;
   cout<<'\n';
  }
 }

}
