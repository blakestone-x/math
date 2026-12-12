#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <utility>
#include <unordered_map>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& b){int v=countr_zero(b);b&=b-1;return v;}
constexpr int n=18,N=22,cores=5646,perCore=126;
constexpr uint64_t pairCap=uint64_t(cores)*perCore,autoNodeCap=10'000'000,autOneCap=20'000;
const auto started=chrono::steady_clock::now();
uint64_t autNodes=0,autTotal=0,raw=0,pairOrbits=0,maxAuto=0,maxNodes=0;
void deadline(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(15)){cerr<<"time cap; incomplete\n";exit(2);}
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
template<int V> vector<B> trianglesOf(const Adj<V>& A){
 vector<B> ts;
 for(int a=0;a<V;a++)for(B bs=A[a]&~(bit(a+1)-1);bs;){
  const int b=take(bs);
  for(B cs=A[a]&A[b]&~(bit(b+1)-1);cs;)
   ts.push_back(bit(a)|bit(b)|bit(take(cs)));
 }
 sort(ts.begin(),ts.end());return ts;
}
struct Expanded{vector<E> edges;uint64_t eligible;};
Expanded expand(const vector<E>& E0,B t,bool literalCut){
 const auto A=adjacency<n>(E0);
 array<array<int,n>,n> port{};
 for(auto& a:port)a.fill(-1);
 array<int,N> retract{};
 iota(retract.begin(),retract.end(),0);
 vector<B> expectedTriangles;
 vector<E> E1;
 int z=n;
 for(B q=t;q;){
  const int i=take(q);
  array<int,3> a{i,z,z+1};
  retract[z]=retract[z+1]=i;z+=2;
  expectedTriangles.push_back(bit(a[0])|bit(a[1])|bit(a[2]));
  for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)E1.emplace_back(a[j],a[k]);
  B nbr=A[i];for(int v:a){assert(nbr);const int x=take(nbr);assert(0<=x&&x<n);port[i][x]=v;}
  assert(!nbr);
 }
 assert(z==N&&expectedTriangles.size()==2);
 for(auto [u,v]:E0){
  int x=(t&bit(u))?port[u][v]:u,y=(t&bit(v))?port[v][u]:v;
  assert(x>=0&&y>=0&&x!=y);
  E1.emplace_back(min(x,y),max(x,y));
 }
 sort(E1.begin(),E1.end());
 assert(E1.size()==33);
 const auto Eadj=adjacency<N>(E1);
 sort(expectedTriangles.begin(),expectedTriangles.end());
 assert(trianglesOf<N>(Eadj)==expectedTriangles);
 // Independent literal contraction and markability audit from the
 // validated expanded triangles, not from the construction map.
 vector<B> literal;
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(Eadj[a]&bit(b))
  for(int c=b+1;c<N;c++)if((Eadj[a]&bit(c))&&(Eadj[b]&bit(c)))literal.push_back(bit(a)|bit(b)|bit(c));
 assert(literal.size()==2);
 array<int,N> map{};
 iota(map.begin(),map.end(),0);
 B sterile=0;
 for(B tri:literal){
  assert(!(sterile&tri));sterile|=tri;
  const int center=countr_zero(tri);
  for(B q=tri;q;)map[take(q)]=center;
 }
 assert(map==retract);
 vector<E> back;
 uint64_t eligible=0;
 for(int j=0;j<33;j++){
  const auto[u,v]=E1[j];
  if(map[u]==map[v])continue;
  assert(!(sterile&bit(u))||!(sterile&bit(v)));
  if(!(sterile&(bit(u)|bit(v))))eligible|=uint64_t(1)<<j;
  back.emplace_back(min(map[u],map[v]),max(map[u],map[v]));
 }
 sort(back.begin(),back.end());assert(back==E0&&popcount(eligible)==21);
 if(literalCut)assert(cutClass<N>(E1,sterile)==4);
 return {E1,eligible};
}




template<int V> vector<B> squareSets(const Adj<V>& A){
 vector<B> out;
 for(int i=0;i<V;i++)for(int j=i+1;j<V;j++){
  for(B a=A[i]&A[j];a;){
   const int k=take(a);
   for(B b=a;b;){
    const int l=take(b);
    // The vertices i,j are the lexicographically smaller opposite pair.
    if(i<k)out.push_back(bit(i)|bit(j)|bit(k)|bit(l));
   }
  }
 }
 sort(out.begin(),out.end());
 assert(adjacent_find(out.begin(),out.end())==out.end());
 return out;
}

using Perm=array<int,n>;
vector<Perm> automorphisms(const Adj<n>& A){
 // Distance shell counts are invariant under every automorphism.
 array<array<int,n>,n> color{};
 for(int u=0;u<n;u++){
  B q=bit(u),visited=q;
  for(int j=0;q;j++){
   color[u][j]=popcount(q);
   B p=0;for(B x=q;x;)p|=A[take(x)];
   q=p&~visited;visited|=q;
  }
  assert(visited==bit(n)-1);
 }
 vector<Perm> all;
 Perm image{};image.fill(-1);
 uint64_t local=0;
 auto rec=[&](auto&& self,B domain,B range)->void{
  if(++autNodes>autoNodeCap||++local>autOneCap){cerr<<"automorphism cap; incomplete\n";exit(2);}
  if(domain==0){
   for(int u=0;u<n;u++)for(int v=0;v<n;v++)
    assert(bool(A[u]&bit(v))==bool(A[image[u]]&bit(image[v])));
   all.push_back(image);return;
  }
  int chosen=-1;B accept=0;
  for(B d=domain;d;){
   const int u=take(d);
   B good=0;
   for(B r=range;r;){
    const int v=take(r);
    if(color[u]!=color[v])continue;
    bool ok=true;
    for(B q=(bit(n)-1)^domain;q;){
     const int w=take(q);
     if(bool(A[u]&bit(w))!=bool(A[v]&bit(image[w]))){ok=false;break;}
    }
    if(ok)good|=bit(v);
   }
   if(!good)return;
   if(chosen<0||popcount(good)<popcount(accept)){chosen=u;accept=good;}
  }
  for(B r=accept;r;){
   const int v=take(r);image[chosen]=v;
   self(self,domain^bit(chosen),range^bit(v));
  }
  image[chosen]=-1;
 };
 rec(rec,bit(n)-1,bit(n)-1);
 sort(all.begin(),all.end());
 assert(!all.empty()&&adjacent_find(all.begin(),all.end())==all.end());
 for(int i=0;i<n;i++)assert(all.front()[i]==i);
 autTotal+=all.size();maxAuto=max<uint64_t>(maxAuto,all.size());maxNodes=max(maxNodes,local);
 return all;
}

array<array<uint64_t,7>,28> choose{};
constexpr uint64_t n0=7'795, nPilot=16, callsCap=3'000'000, localCap=100'000, memoCap=100'000;
constexpr uint64_t choices6=54'264;
uint64_t calls=0,localCalls=0,maxCalls=0;
void init(){
 choose[0][0]=1;
 for(int i=1;i<=27;i++){
  choose[i][0]=1;
  for(int j=1;j<=6;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 assert(choose[21][6]==choices6);
}

struct Cycle{ B vertices,duplicate; vector<int> inside,spokes; };
struct Core{
 vector<E> edges;
 Adj<n> A;
 array<array<int,n>,n> ix;
 vector<Cycle> q,p,h;
 explicit Core(const vector<E>& es):edges(es),A(adjacency<n>(es)){
  for(auto& x:ix)x.fill(-1);
  for(int i=0;i<27;i++){auto [u,v]=es[i];ix[u][v]=ix[v][u]=i;}
  q=cycles(4);p=cycles(5);h=cycles(6);
 }
 vector<Cycle> cycles(int length)const{
  vector<Cycle> out;
  array<int,6> path{};
  auto go=[&](auto&&self,int r,int u,B used,int d)->void{
   if(d==length){
    if(!(A[u]&bit(r))||path[1]>u)return;
    Cycle o{used,0,{},{}};
    B neighbors=0;
    for(int i=0;i<length;i++){
     const int x=path[i],y=path[(i+1)%length],z=path[(i+length-1)%length];
     const B outside=A[x]&~(bit(y)|bit(z));
     assert(popcount(outside)==1);
     if(outside&used)return;
     const int w=countr_zero(outside);
     if(outside&neighbors)o.duplicate|=outside;
     neighbors|=outside;
     o.inside.push_back(ix[x][y]);o.spokes.push_back(ix[x][w]);
    }
    const B left=(bit(n)-1)^used;
    B reached=left&(-left),queue=reached;
    while(queue){B add=A[take(queue)]&left&~reached;reached|=add;queue|=add;}
    assert(reached==left);
    out.push_back(o);return;
   }
   for(B q=A[u]&~(used|(bit(r)-1));q;){
    int v=take(q);path[d]=v;self(self,r,v,used|bit(v),d+1);
   }
  };
  for(int r=0;r<n;r++){path[0]=r;go(go,r,r,bit(r),1);}
  return out;
 }
};

array<B,27> conflict{};
unordered_map<B,uint64_t> cache;
uint64_t cacheHits=0,maxMemo=0;
uint64_t solve(B q,int k){
 if(++calls>callsCap||++localCalls>localCap){cerr<<"square-pentagon DP call cap; incomplete\n";exit(2);}
 if(calls%65536==1)deadline();
 if(!k)return 1;
 if(popcount(q)<k)return 0;
 const B key=(q<<3)|k;
 if(auto it=cache.find(key);it!=cache.end()){++cacheHits;return it->second;}
 int e=-1,largest=0;
 for(B a=q;a;){
  const int f=take(a),degree=popcount(conflict[f]&q);
  if(degree>largest){e=f;largest=degree;}
 }
 if(e<0)return choose[popcount(q)][k];
 q^=bit(e);
 const auto no=solve(q,k),yes=solve(q&~conflict[e],k-1);
 if(cache.size()>=memoCap){cerr<<"square-pentagon DP memo cap; incomplete\n";exit(2);}
 cache.emplace(key,no+yes);
 return no+yes;
}
void fold(uint64_t& d,uint64_t x){for(int i=0;i<8;i++){d^=x&255;d*=0x100000001b3ULL;x>>=8;}}

namespace Direct {
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr int N=22,M=33,K=6;
constexpr int fixedWeightMasks=54264;
const auto start=chrono::steady_clock::now();
array<array<int,K+1>,M+1> choose{};
array<bool,4096> hexRule{},hexOldExtend{};
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(15)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
void init(){
 choose[0][0]=1;
 for(int i=1;i<=M;i++){
  choose[i][0]=1;
  for(int j=1;j<=K;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 assert(choose[21][K]==fixedWeightMasks);
 for(int q:{3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577}){
  for(int a=0;a<6;a++)for(int d:{-1,1}){
   int L=0;
   for(int i=0;i<6;i++){
    int v=(a+d*i+6)%6;
    int e=d==1?v:(v+5)%6;
    if(q&1<<i)L|=1<<e;
    if(q&1<<(i+6))L|=1<<(v+6);
   }
   hexRule[L]=true;
  }
 }
 assert(std::count(hexRule.begin(),hexRule.end(),true)==171);
 for(int i=0;i<4096;i++){
  const int inside=i&63,spoke=i>>6;
  if(popcount(B(inside))>=4)continue;
  for(int ss=spoke;;ss=(ss-1)&spoke){
   if(hexRule[inside|(ss<<6)]){hexOldExtend[i]=true;break;}
   if(!ss)break;
  }
 }
}
constexpr int n=N,m=M,marks=K;
constexpr uint64_t exactBudget=2'000'000,witnessMaskCap=10'610,rawAuditCap=8ULL*fixedWeightMasks;
int seedId=-1;
bool firstUnion=false;
uint64_t unionAudits=0;
uint64_t greedySuccess=0,greedyTries=0,fallback=0,exactSuccess=0,exactNodes=0,greedySteps=0,audited=0;
uint64_t digest=0xcbf29ce484222325ULL;
void fold(uint64_t val){for(int i=0;i<8;i++){digest^=val&255;digest*=0x100000001b3ULL;val>>=8;}}
struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,8> part{};int k=0; };
vector<Link> L;
B adj[n+marks];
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
bool exact(int start,int need,const Forest& F,W previous,W& answer){
 if(exactNodes>=exactBudget){cerr<<"exact-search node budget reached"<<endl;exit(2);}
 ++exactNodes;
 if(!need){answer=previous;return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(j+1,need-1,G,previous|bit(j),answer))return true;
 }
 return false;
}
void audit(const vector<E>& K,B mark,W chosen){
 assert(popcount(chosen)==8);
 array<B,n+marks> reconstructed{};
 auto join=[&](int a,int b){reconstructed[a]|=bit(b);reconstructed[b]|=bit(a);};
 for(int j=0;j<m;j++){
  auto [a,b]=K[j];
  if(mark&bit(j)){
   const int u=n+popcount(mark&(bit(j)-1));
   join(a,u);join(u,b);
  }else join(a,b);
 }
 B used=0;
 for(B a=chosen;a;){
  const auto l=L.at(take(a));
  assert(l.a!=l.b&&l.nodes==(bit(l.a)|bit(l.b)));
  assert(reconstructed[l.a]&bit(l.b));
  assert(!(used&l.nodes));used|=l.nodes;
 }
 assert(popcount(used)==16);
 int twiceEdges=0,components=0;
 for(B p=used;p;)twiceEdges+=popcount(reconstructed[take(p)]&used);
 B unseen=used;
 while(unseen){
  ++components;
  B to=bit(take(unseen));
  while(to){B reach=reconstructed[take(to)]&unseen;to|=reach;unseen^=reach;}
 }
 assert(twiceEdges==2*(16-components));

 // Independent selected-graph audit on the first witness at each seed
 // and at dispersed fixed indices: rebuild a literal edge list, then
 // reject any repeated union in the induced graph on chosen endpoints.
 if(firstUnion||audited%4093==0){
  vector<E> literal;
  int unit=n;
  for(int j=0;j<m;j++){
   const auto [u,v]=K[j];
   if(mark&bit(j)){literal.emplace_back(u,unit);literal.emplace_back(v,unit++);}
   else literal.emplace_back(u,v);
  }
  assert(unit==n+marks&&int(literal.size())==m+marks);
  array<int,n+marks> parent{};
  iota(parent.begin(),parent.end(),0);
  auto find=[&](int v){while(parent[v]!=v)v=parent[v];return v;};
  for(auto[u,v]:literal)if((used&bit(u))&&(used&bit(v))){
   const int x=find(u),y=find(v);assert(x!=y);parent[x]=y;
  }
  ++unionAudits;firstUnion=false;
 }
 fold(mark);fold(chosen);
 ++audited;
}
uint32_t rnd(uint32_t& s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
bool witness(const vector<E>& K,B mark){
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=n;
 for(int i=0;i<m;i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==n+marks&&L.size()==m+marks);
 int perm[40];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t salt=0xf81af2b7u^uint32_t(mark)^uint32_t(mark>>32)*0x9e3779b9u;
 if(!salt)salt=1;
 for(int r=0;r<16;r++){
  ++greedyTries;
  W chosen=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   ++greedySteps;
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;chosen|=bit(z);
   if(++h==8){
    ++greedySuccess;audit(K,mark,chosen);return true;
   }
  }
  for(int i=int(L.size())-1;i>0;i--)swap(perm[i],perm[rnd(salt)%(i+1)]);
  if(r%4<=1)directFirst();
 }
 ++fallback;
 W chosen=0;
 if(!exact(0,8,Forest{},0,chosen))return false;
 ++exactSuccess;audit(K,mark,chosen);return true;
}


int hexDischarge(B marks,const vector<Ring>& H){
 bool pure=false;
 for(const auto& h:H)if(h.clean){
  int q=0;
  for(int i=0;i<6;i++){
   if(marks&bit(h.in[i]))q|=1<<i;
   if(marks&bit(h.out[i]))q|=1<<(i+6);
  }
  if(hexOldExtend[q])return 1;
  if(popcount(B(q&63))>=4)pure=true;
 }
 return pure?2:0;
}
struct Tot {uint64_t square=0,penta=0,admitted=0,oldHex=0,pureHex=0;};
// Independent motif oracle: delete the least numbered edge of each
// cycle, then enumerate only length-(l-1) paths between its endpoints
// using edges of larger index. Restore the deleted closing edge.
vector<Ring> literalRings(const vector<E>& edges,int length){
 array<vector<pair<int,int>>,N> neighbors;
 for(int i=0;i<M;i++){
  auto [u,v]=edges[i];
  neighbors[u].push_back({v,i});
  neighbors[v].push_back({u,i});
 }
 vector<Ring> result;
 for(int first=0;first<M;first++){
  const auto [u,v]=edges[first];
  vector<int> path{u},pathEdges;
  auto go=[&](auto&&self,int cur,int remain)->void{
   if(!remain){
    if(cur!=v)return;
    Ring out;out.in=pathEdges;out.in.push_back(first);out.chordless=true;
    array<bool,N> external{};
    bool distinct=true;
    for(int p=0;p<length;p++){
     const int x=path[p],a=path[(p+1)%length],b=path[(p+length-1)%length];
     for(auto[y,id]:neighbors[x])if(y!=a&&y!=b){
      out.out.push_back(id);
      if(find(path.begin(),path.end(),y)!=path.end())out.chordless=false;
      if(external[y])distinct=false;
      external[y]=true;
     }
    }
    assert(out.in.size()==size_t(length)&&out.out.size()==size_t(length));
    if(out.chordless&&distinct){
     array<bool,N> seen{};
     for(int x:path)seen[x]=true;
     int root=0;while(seen[root])++root;
     vector<int> queue{root};seen[root]=true;
     for(size_t i=0;i<queue.size();i++)for(auto[y,j]:neighbors[queue[i]])if(!seen[y]){
      seen[y]=true;queue.push_back(y);
     }
     out.clean=int(queue.size())==N-length;
    }
    result.push_back(out);return;
   }
   if(cur==v)return;
   for(auto[next,id]:neighbors[cur])if(id>first&&find(path.begin(),path.end(),next)==path.end()){
    path.push_back(next);pathEdges.push_back(id);
    self(self,next,remain-1);path.pop_back();pathEdges.pop_back();
   }
  };
  go(go,u,length-1);
 }
 return result;
}
B edgeset(const vector<int>& E0){B b=0;for(int e:E0)b|=bit(e);return b;}
uint64_t literalAudits=0;
Tot literalMaskAudit(B available,const vector<Ring>& S,const vector<Ring>& P,const vector<Ring>& H){
 vector<B> squareInside,squarePairs,pentaInside,pentaPairs;
 for(const auto& q:S){
  assert(q.clean);
  squareInside.push_back(edgeset(q.in));
  squarePairs.push_back(bit(q.out[0])|bit(q.out[2]));
  squarePairs.push_back(bit(q.out[1])|bit(q.out[3]));
 }
 for(const auto& q:P)if(q.clean){
  pentaInside.push_back(edgeset(q.in));
  for(int i=0;i<5;i++)for(int j:{0,1,3})pentaPairs.push_back(bit(q.in[i])|bit(q.out[(i+j)%5]));
 }
 vector<int> rules;
 for(int q=0;q<4096;q++)if(hexRule[q])rules.push_back(q);
 assert(rules.size()==171);
 Tot R;

 vector<int> positions;for(B t=available;t;)positions.push_back(take(t));
 assert(positions.size()==21);
 B bits=63;
 while(bits<bit(21)){
  B mark=0;for(B a=bits;a;)mark|=bit(positions[take(a)]);

  if(++literalAudits>rawAuditCap){cerr<<"literal audit cap; incomplete"<<endl;exit(2);}
  if(literalAudits%65536==1)deadline();
  bool valid=true;
  for(B b:squareInside)if(mark&b){valid=false;break;}
  if(valid)for(B b:squarePairs)if((mark&b)==b){valid=false;break;}
  if(valid){
   ++R.square;
   for(B b:pentaInside)if(popcount(mark&b)>1){valid=false;break;}
   if(valid)for(B b:pentaPairs)if((mark&b)==b){valid=false;break;}
   if(valid){
    ++R.penta;
    bool old=false,pure=false;
    for(const auto& h:H)if(h.clean){
     int q=0;
     for(int i=0;i<6;i++){
      if(mark&bit(h.in[i]))q|=1<<i;
      if(mark&bit(h.out[i]))q|=1<<(i+6);
     }
     if(popcount(B(q&63))>=4)pure=true;
     // Direct subset membership instead of the accelerated 4096-entry table.
     for(int rule:rules)if((q&63)==(rule&63)&&(q&rule)==rule){old=true;break;}
     if(old)break;
    }
    if(old)++R.oldHex;else if(pure)++R.pureHex;else ++R.admitted;
   }
  }
  const B low=bits&(-bits),ripple=bits+low;
  bits=ripple|(((bits^ripple)>>2)/low);
 }
 return R;
}



}
constexpr uint64_t POST=18'189,ACTIVE=2937,ROW=7795,RAW_AUDITS=8,ONE=28;
constexpr uint64_t NONE=0xcbf29ce484222325ULL;
uint64_t projectedVisits=0,expanded=0,literalTypes=0,actualHexAudits=0,actualSquarePentaAudits=0;
uint64_t globalVerdict=NONE,manifestDigest=NONE;
int projectedHex(B mark,const vector<Cycle>& H,B T){
 bool pure=false;
 for(const auto& h:H)if(!(h.vertices&T)&&!(h.duplicate&~T)){
  int code=0;
  for(int i=0;i<6;i++){
   if(mark&bit(h.inside[i]))code|=1<<i;
   if(mark&bit(h.spokes[i]))code|=1<<(i+6);
  }
  if(Direct::hexOldExtend[code])return 1;
  pure|=popcount(B(code&63))>=4;
 }
 return pure?2:0;
}
bool literalSquarePenta(B mark,const vector<Direct::Ring>& S,const vector<Direct::Ring>& P){
 for(const auto& s:S){
  assert(s.clean&&s.chordless);
  if(mark&Direct::edgeset(s.in))return false;
  for(int j:{0,1})if((mark&bit(s.out[j]))&&(mark&bit(s.out[j+2])))return false;
 }
 for(const auto& p:P)if(p.clean){
  if(popcount(mark&Direct::edgeset(p.in))>=2)return false;
  for(int j=0;j<5;j++)if(mark&bit(p.in[j]))
   for(int off:{0,1,3})if(mark&bit(p.out[(j+off)%5]))return false;
 }
 return true;
}
struct Record{
 uint64_t idx=0,order=0,core=0,T=0,q=0,sq=0,pe=0,old=0,pure=0,admit=0,digest=NONE;
 bool operator==(const Record&)const=default;
};
void bind(const Record& r){
 for(auto a:{r.idx,r.order,r.core,r.T,r.q,r.sq,r.pe,r.old,r.pure,r.admit,r.digest})fold(manifestDigest,a);
}
vector<Record> readManifest(const string& name){
 ifstream in(name);assert(in);
 vector<Record> V;
 uint64_t post=0,admit=0,old=0,pure=0,square=0,active=0,hash=NONE;
 for(string line;getline(in,line);)if(line.rfind("row ",0)==0){
  Record r;string w;
  istringstream row(line);
  row>>w>>r.idx>>r.order>>r.core>>r.T>>r.q>>r.sq>>r.pe>>r.old>>r.pure>>r.admit>>hex>>r.digest>>dec;
  assert(row&&w=="row"&&r.idx==V.size()&&V.size()<ROW&&r.order<622497&&r.core<5646&&popcount(r.T)==2);
  assert(4<=r.q&&r.q<=6&&r.sq<=ONE&&r.pe<=r.sq&&r.pe==r.old+r.pure+r.admit);
  post+=r.pe;old+=r.old;pure+=r.pure;admit+=r.admit;square+=r.sq;active+=r.pe!=0;
  for(auto a:{r.idx,r.order,r.core,r.T,r.q,r.sq,r.pe,r.old,r.pure,r.admit,r.digest})fold(hash,a);
  V.push_back(r);
 }
 assert(V.size()==ROW&&post==POST&&active==ACTIVE&&square==27776&&post==old+pure+admit);
 assert(old==4029&&pure==3550&&admit==10610&&hash==0xa0c9dd1e26999d8fULL);
 cout<<"input manifest rows "<<V.size()<<" post-pentagon "<<post<<" admitted "<<admit<<" digest "<<hex<<hash<<dec<<'\n';
 return V;
}
map<int,Direct::Tot> readPilot(const string& name){
 ifstream in(name);assert(in);
 map<int,Direct::Tot> map;
 for(string line;getline(in,line);)if(line.rfind("pilot type ",0)==0){
  int idx=-1;string w;Direct::Tot t;
  istringstream row(line);
  row>>w;assert(w=="pilot");row>>w>>idx;assert(w=="type");
  row>>w>>t.square;assert(w=="square");row>>w>>t.penta;assert(w=="penta");
  row>>w>>t.oldHex;assert(w=="old-hex");row>>w>>t.pureHex;assert(w=="pure-hex");
  row>>w>>t.admitted;assert(w=="admitted"&&row);
  assert(idx==int(map.size())*int(ROW)/16&&map.emplace(idx,t).second);
 }
 assert(map.size()==16);return map;
}
void compare(const Record&r,const Direct::Tot&t){
 assert(r.sq==t.square&&r.pe==t.penta&&r.old==t.oldHex&&r.pure==t.pureHex&&r.admit==t.admitted);
}
struct Actual{
 vector<E> edges;
 B eligible=0;
 array<int,27> map;
 vector<Direct::Ring> s,p,h;
};
Actual actual(const vector<E>&es,B T,bool cuts,int wantedSquares){
 if(expanded>=ACTIVE){cerr<<"active expansion cap; incomplete\n";exit(2);}
 ++expanded;
 const auto x=expand(es,T,cuts);
 Actual ret;
 ret.edges=x.edges;ret.eligible=x.eligible;ret.map.fill(-1);
 B eligible=0;
 for(int i=0;i<27;i++){
  const auto[u,v]=es[i];
  if(T&(bit(u)|bit(v)))continue;
  auto it=lower_bound(ret.edges.begin(),ret.edges.end(),es[i]);
  assert(it!=ret.edges.end()&&*it==es[i]);
  ret.map[i]=it-ret.edges.begin();
  eligible|=bit(ret.map[i]);
 }
 assert(eligible==ret.eligible);
 ret.s=Direct::literalRings(ret.edges,4);ret.p=Direct::literalRings(ret.edges,5);ret.h=Direct::literalRings(ret.edges,6);
 assert(int(ret.s.size())==wantedSquares);
 for(const auto& q:ret.s)assert(q.clean&&q.chordless);
 return ret;
}

int main(int argc,char**argv){
 assert(argc>=2);
 const string mode=argv[1];const bool verify=mode=="--witness";
 assert((verify&&argc==5)||(!verify&&mode=="--count"&&argc==4));
 init();Direct::init();
 ifstream file(argv[2]);assert(file);
 const auto oldPilot=readPilot(argv[3]);
 const auto expected=verify?readManifest(argv[4]):vector<Record>{};
 uint64_t stratum=0,active=0,admitActive=0,matched=0,totalSq=0,totalPe=0,totalOld=0,totalPure=0,totalAdmit=0,maxAdmit=0;
 int gid=-1;
 for(string line;getline(file,line);)if(line.rfind("g4 core ",0)==0){
  if(++gid%128==0)deadline();
  string w;int id=-1;istringstream row(line);
  row>>w;assert(w=="g4");row>>w;assert(w=="core");row>>id;assert(id==gid);row>>w;assert(w==":");
  vector<E> es;
  for(string e;row>>e;){
   const auto z=e.find('-');assert(z!=string::npos);
   es.emplace_back(stoi(e.substr(0,z)),stoi(e.substr(z+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));
  const Core C(es);
  assert(!C.q.empty()&&C.q.size()==squareSets<n>(C.A).size());
  const auto perms=automorphisms(C.A);
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(C.A[i]&bit(j))){
   if(++raw>pairCap){cerr<<"orbits cap; incomplete\n";exit(2);}
   bool rep=true;
   for(const auto& p:perms)if(pair{min(p[i],p[j]),max(p[i],p[j])}<pair{i,j}){rep=false;break;}
   if(!rep)continue;
   const int ord=int(pairOrbits++);
   const B T=bit(i)|bit(j);
   const int qn=count_if(C.q.begin(),C.q.end(),[&](const Cycle&q){return !(q.vertices&T);});
   if(qn<4)continue;
   assert(qn<=6);
   if(stratum>=ROW){cerr<<"high-square cap; incomplete\n";exit(2);}
   const auto idx=stratum++;
   Record r{idx,uint64_t(ord),uint64_t(gid),T,uint64_t(qn)};
   B allowed=0;
   for(int k=0;k<27;k++){const auto[u,v]=es[k];if(!(T&(bit(u)|bit(v))))allowed|=bit(k);}
   assert(popcount(allowed)==21);
   conflict.fill(0);
   auto pairRule=[&](int x,int y){
    assert(x!=y);
    if((allowed&bit(x))&&(allowed&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
   };
   for(const auto& q:C.q)if(!(q.vertices&T)){
    assert(!q.duplicate);
    for(int a:q.inside)allowed&=~bit(a);
    for(int a:{0,1})pairRule(q.spokes[a],q.spokes[a+2]);
   }
   localCalls=0;cache.clear();
   r.sq=solve(allowed,6);
   maxMemo=max<uint64_t>(maxMemo,cache.size());
   for(const auto& p:C.p)if(!(p.vertices&T)&&!(p.duplicate&~T)){
    for(int a=0;a<5;a++){
     for(int b=a+1;b<5;b++)pairRule(p.inside[a],p.inside[b]);
     for(int off:{0,1,3})pairRule(p.inside[a],p.spokes[(a+off)%5]);
    }
   }
   cache.clear();
   r.pe=solve(allowed,6);
   assert(r.pe<=r.sq&&r.sq<=ONE);
   maxCalls=max(maxCalls,localCalls);maxMemo=max<uint64_t>(maxMemo,cache.size());
   bool literal=false;
   Actual X;
   if(r.pe){
    if(active>=ACTIVE){cerr<<"active-type cap; incomplete\n";exit(2);}
    literal=verify&&literalTypes<RAW_AUDITS&&active==literalTypes*ACTIVE/RAW_AUDITS;
    ++active;
    if(verify)X=actual(es,T,literal,qn);
   }
   if(verify){
    const auto& e=expected.at(idx);
    assert(e.idx==r.idx&&e.order==r.order&&e.core==r.core&&e.T==r.T&&e.q==r.q&&e.sq==r.sq&&e.pe==r.pe);
    Direct::seedId=idx;Direct::firstUnion=true;Direct::fold(idx);
   }
   const uint64_t before=Direct::audited;
   uint64_t local=0;
   const auto visit=[&](auto&&self,B links,B chosen,int need)->void{
    if(!need){
     if(projectedVisits>=POST||local>=r.pe){cerr<<"post-pentagon visit cap; incomplete\n";exit(2);}
     ++projectedVisits;++local;
     const int by=projectedHex(chosen,C.h,T);
     fold(r.digest,chosen);fold(r.digest,by);
     fold(globalVerdict,idx);fold(globalVerdict,chosen);fold(globalVerdict,by);
     r.old+=by==1;r.pure+=by==2;r.admit+=by==0;
     if(verify){
      B translated=0;
      for(B z=chosen;z;){
       const int y=X.map[take(z)];assert(y>=0);translated|=bit(y);
      }
      assert(popcount(translated)==6&&!(translated&~X.eligible));
      assert(literalSquarePenta(translated,X.s,X.p));++actualSquarePentaAudits;
      assert(Direct::hexDischarge(translated,X.h)==by);++actualHexAudits;
      const auto& e=expected.at(idx);
      assert(r.old<=e.old&&r.pure<=e.pure&&r.admit<=e.admit);
      if(by==0){
       if(Direct::audited>=Direct::witnessMaskCap){cerr<<"witness cap; incomplete\n";exit(2);}
       if(!Direct::witness(X.edges,translated)){
        cerr<<"NO8 type "<<idx<<" expanded mask "<<translated<<" core mask "<<chosen<<'\n';exit(1);
       }
      }
     }
     return;
    }
    while(popcount(links)>=need){const int k=take(links);self(self,links&~conflict[k],chosen|bit(k),need-1);}
   };
   if(r.pe)visit(visit,allowed,0,6);
   assert(local==r.pe&&r.old+r.pure+r.admit==r.pe);
   if(verify){
    assert(r==expected.at(idx)&&Direct::audited-before==r.admit);
    if(literal){
     constexpr array<uint64_t,8> check{3,962,1783,3142,4075,4838,5979,6915};
     assert(idx==check.at(literalTypes));
     compare(r,Direct::literalMaskAudit(X.eligible,X.s,X.p,X.h));++literalTypes;
     cout<<"literal type "<<idx<<" active index "<<active-1<<" raw 54264\n";
    }
   }else{
    cout<<"row "<<r.idx<<' '<<r.order<<' '<<r.core<<' '<<r.T<<' '<<r.q<<' '
        <<r.sq<<' '<<r.pe<<' '<<r.old<<' '<<r.pure<<' '<<r.admit<<' '<<hex<<r.digest<<dec<<'\n';
   }
   if(auto p=oldPilot.find(idx);p!=oldPilot.end()){compare(r,p->second);++matched;}
   bind(r);
   totalSq+=r.sq;totalPe+=r.pe;totalOld+=r.old;totalPure+=r.pure;totalAdmit+=r.admit;
   admitActive+=r.admit!=0;maxAdmit=max(maxAdmit,r.admit);
  }
 }
 assert(gid+1==cores&&raw==pairCap&&pairOrbits==622497&&stratum==ROW&&matched==16);
 assert(active==ACTIVE&&totalSq==27776&&totalPe==POST&&projectedVisits==POST);
 assert(totalPe==totalOld+totalPure+totalAdmit&&calls==39666&&maxCalls==14&&maxMemo==3);
 assert(totalOld==4029&&totalPure==3550&&totalAdmit==10610&&admitActive==2051&&maxAdmit==28);
 assert(manifestDigest==0xa0c9dd1e26999d8fULL&&globalVerdict==0x0d251bc56b102c7aULL);
 cout<<"mode "<<mode<<" cores "<<cores<<" all expansions "<<pairOrbits<<" stratum "<<stratum<<" active post-pentagon "<<active
     <<" active admitted "<<admitActive<<" max admitted per type "<<maxAdmit<<" pilot reconciliations "<<matched<<'\n';
 cout<<"post-square "<<totalSq<<" post-pentagon "<<totalPe<<" old-hex "<<totalOld<<" pure-hex "<<totalPure<<" direct admitted "<<totalAdmit<<'\n';
 cout<<"DP calls "<<calls<<" manifest digest "<<hex<<manifestDigest<<" verdict digest "<<globalVerdict<<dec<<'\n';
 if(verify){
  assert(expanded==ACTIVE&&literalTypes==RAW_AUDITS&&actualHexAudits==POST&&actualSquarePentaAudits==POST);
  assert(Direct::literalAudits==RAW_AUDITS*54264&&Direct::audited==totalAdmit);
  assert(Direct::unionAudits==2053&&Direct::greedyTries==10615&&Direct::greedySteps==315597);
  assert(Direct::fallback==0&&Direct::exactNodes==0&&Direct::digest==0x1f1353ea5232dc39ULL);
  cout<<"expanded "<<expanded<<" actual square/pentagon checks "<<actualSquarePentaAudits<<" actual hex checks "<<actualHexAudits
      <<" raw literal types "<<literalTypes<<" raw literal decisions "<<Direct::literalAudits<<'\n';
  cout<<"witnessed "<<Direct::audited<<" DSU "<<Direct::unionAudits<<" greedy trials "<<Direct::greedyTries
      <<" greedy steps "<<Direct::greedySteps<<" fallback "<<Direct::fallback<<" exact nodes "<<Direct::exactNodes
      <<" witness digest "<<hex<<Direct::digest<<dec<<'\n';
 }else{
  assert(expanded==0&&Direct::audited==0&&Direct::literalAudits==0&&actualHexAudits==0);
 }
}
