#ifdef NDEBUG
#error "certificate verification must have assertions enabled"
#endif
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
uint64_t autNodes=0,autTotal=0,maxAuto=0,maxNodes=0;
void deadline(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(40)){cerr<<"time cap; incomplete\n";exit(2);}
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


namespace W {
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr int N=22,M=33,K=6;
constexpr B vertices=bit(N)-1,links=bit(M)-1;
constexpr int fixedWeightMasks=54264;
constexpr uint64_t dpCap=4'000'000;
const auto start=chrono::steady_clock::now();
uint64_t calls=0;
array<array<int,K+1>,M+1> choose{};
array<B,M> conflict{};
array<bool,4096> hexRule{},hexOldExtend{};
unordered_map<B,uint64_t> memo;
using Graph=array<B,N>;
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(40)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
void addConflict(int a,int b){
 assert(0<=a&&a<M&&0<=b&&b<M&&a!=b);
 conflict[a]|=bit(b);conflict[b]|=bit(a);
}
uint64_t count(B q,int k){
 if(!k)return 1;
 if(popcount(q)<k)return 0;
 if(++calls>dpCap){cerr<<"exact counting cap; incomplete"<<endl;exit(2);}
 if(calls%8192==1)deadline();
 const B key=(q<<3)|k;
 if(auto i=memo.find(key);i!=memo.end())return i->second;
 int piv=-1,largest=0;
 for(B z=q;z;){
  int v=take(z),d=popcount(conflict[v]&q);
  if(d>largest){piv=v;largest=d;}
 }
 if(!largest)return choose[popcount(q)][k];
 q^=bit(piv);
 const uint64_t skip=count(q,k),keep=count(q&~conflict[piv],k-1);
 const uint64_t a=skip+keep;
 memo.emplace(key,a);
 return a;
}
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
vector<Ring> rings(const Graph& A,const array<array<int,N>,N>& I,int L){
 vector<Ring> out;
 array<int,N> P{};
 auto go=[&](auto&&self,int root,int u,int d,B seen)->void{
  if(d==L){
   if(!(A[u]&bit(root))||P[1]>=u)return;
   Ring r;
   r.chordless=true;
   B outside=0;
   for(int i=0;i<L;i++){
    int a=P[i],b=P[(i+1)%L],c=P[(i+L-1)%L];
    r.in.push_back(I[a][b]);
    B s=A[a]&~(bit(b)|bit(c));
    assert(popcount(s)==1);
    int v=countr_zero(s);
    if(s&seen)r.chordless=false;
    if(!(outside&s))outside|=s;
    r.out.push_back(I[a][v]);
   }
   if(r.chordless&&popcount(outside)==L){
    B left=vertices^seen,reach=bit(countr_zero(left)),q=reach;
    while(q){B n=A[take(q)]&left&~reach;reach|=n;q|=n;}
    r.clean=reach==left;
   }
   out.push_back(r);return;
  }
  for(B z=A[u]&~(seen|(bit(root)-1));z;){
   const int v=take(z);P[d]=v;self(self,root,v,d+1,seen|bit(v));
  }
 };
 for(int root=0;root<N;root++){P[0]=root;go(go,root,root,1,bit(root));}
 return out;
}

constexpr int n=N,m=M,marks=K;
constexpr uint64_t exactBudget=2'000'000,rawAuditCap=2ULL*fixedWeightMasks;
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
 if(exactNodes==exactBudget){cerr<<"exact-search node budget reached"<<endl;exit(2);}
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
void addTotals(Tot& a,const Tot& b){
 a.square+=b.square;a.penta+=b.penta;a.admitted+=b.admitted;
 a.oldHex+=b.oldHex;a.pureHex+=b.pureHex;
}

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
void compareRings(const vector<Ring>& a,const vector<Ring>& b){
 auto signatures=[](const vector<Ring>& V){
  vector<tuple<B,B,bool,bool>> r;
  for(const auto& c:V){
   B inside=0,outside=0;for(int x:c.in)inside|=bit(x);for(int x:c.out)outside|=bit(x);
   r.emplace_back(inside,outside,c.chordless,c.clean);
  }
  sort(r.begin(),r.end());
  return r;
 };
 assert(signatures(a)==signatures(b));
}
B edgeset(const vector<int>& E0){B b=0;for(int e:E0)b|=bit(e);return b;}
uint64_t literalAudits=0;
bool conflictAccepts(B mark,B allowed,const array<B,M>& graph){
 if(mark&~allowed)return false;
 for(B x=mark;x;)if(graph[take(x)]&mark)return false;
 return true;
}
Tot literalMaskAudit(B available,B allowed,const array<B,M>& squareConflict,
                     const vector<Ring>& S,const vector<Ring>& P,const vector<Ring>& H){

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
  assert(valid==conflictAccepts(mark,allowed,squareConflict));
  if(valid){
   ++R.square;
   for(B b:pentaInside)if(popcount(mark&b)>1){valid=false;break;}
   if(valid)for(B b:pentaPairs)if((mark&b)==b){valid=false;break;}
   assert(valid==conflictAccepts(mark,allowed,conflict));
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
    const int b=old?1:(pure?2:0);
    assert(b==hexDischarge(mark,H));
    if(old)++R.oldHex;else if(pure)++R.pureHex;else ++R.admitted;
   }
  }
  const B low=bits&(-bits),ripple=bits+low;
  bits=ripple|(((bits^ripple)>>2)/low);
 }
 return R;
}


void reconcile(const Tot&a,const Tot&b){
 assert(a.square==b.square&&a.penta==b.penta&&a.oldHex==b.oldHex&&a.pureHex==b.pureHex&&a.admitted==b.admitted);
}

}
constexpr uint64_t NONE=0xcbf29ce484222325ULL;
void fold(uint64_t& d,uint64_t x){for(int i=0;i<8;i++){d^=x&255;d*=0x100000001b3ULL;x>>=8;}}
struct Budget {
 int j,a,b,rows,active,pe,old,pure,activeDirect,direct,maxDirect,maxPost,coreRecords,cleanTypes,cleanIncidences;
 uint64_t preFold,rowFold,verdictFold;
};
constexpr array<Budget,64> exactBlocks{{
 {8,907,1021,114,112,175986,164899,4030,101,7057,652,11011,4,102,254,0xd9c710f290a0b686ULL,0xe68f75a967e28aa0ULL,0x189ab1392ee713dfULL},
 {9,1021,1134,113,112,183565,174569,2663,100,6333,842,11011,7,111,270,0x7a9f0aae0abb7f34ULL,0xf3da996f6f58c52bULL,0x5ca7a4d512135848ULL},
 {10,1134,1248,114,110,134069,128515,1768,89,3786,274,11011,6,106,274,0x9310f88f18112439ULL,0x2f2f7b68ba28c741ULL,0x7baeb82665c0f68dULL},
 {11,1248,1361,113,107,190075,181717,2915,100,5443,517,11011,4,102,221,0x4dbfa3c551a56e56ULL,0x698d4babc5ec13adULL,0x880c75108ca901f6ULL},
 {12,1361,1475,114,109,124342,115117,2705,104,6520,506,11011,5,99,188,0x504c3487f8f6ed68ULL,0x95117be98c7abdbbULL,0xbee0a2e9d6e5a894ULL},
 {13,1475,1588,113,104,56462,44779,2318,91,9365,1309,4224,5,81,130,0x9465e56cd7a5c3f4ULL,0x9688f4eb69f7c83eULL,0x6e8f1530d4368a77ULL},
 {14,1588,1702,114,108,83085,77521,1923,93,3641,285,11011,5,95,207,0xcb62a07fc3caf5ULL,0x9b55fae0f64dc61fULL,0x36dfbb9689aaf8a3ULL},
 {15,1702,1815,113,107,112418,106880,2187,90,3351,420,11011,4,106,250,0xad485ba5727757e2ULL,0x241e3dc5f426f4faULL,0x6a5ccb2e9d5b510eULL},
 {16,1815,1929,114,111,123587,116012,2797,87,4778,390,11011,5,109,242,0xe6cbf8a9ec25e139ULL,0xbe8c8327f70205fbULL,0x452235dc88bc24d4ULL},
 {17,1929,2042,111,75,21471,12369,1817,62,7285,1309,1484,5,54,77,0x6c3451dd97c4af00ULL,0x1b37a62a0f9556b8ULL,0x2c60a516131ef9feULL},
 {18,2042,2156,114,105,107838,98000,1848,90,7990,1953,11011,5,100,203,0x11cdd0ae39104377ULL,0x342ccfea3a3bbe76ULL,0xdc5931e40ba0cae0ULL},
 {19,2156,2269,113,103,127761,114429,2344,95,10988,832,11011,4,84,170,0x7e4f67b7eff38a74ULL,0x70fa815076999586ULL,0xe9b76d77c5d73069ULL},
 {20,2269,2383,114,104,181200,164981,2830,103,13389,1115,11011,5,75,156,0xcc8ed5a10f5487a4ULL,0xd4893a5ab2149492ULL,0x2d4e7d83050a44cULL},
 {21,2383,2496,113,103,151338,139946,3306,96,8086,562,11011,5,76,167,0xc8b250aad3ee42eeULL,0xb266675a8d37389cULL,0xba3b91d529e55a3dULL},
 {22,2496,2610,114,114,265648,255184,3529,109,6935,832,11011,4,111,281,0x82386047134e77d8ULL,0x81807a8e0d46dd3bULL,0xf85cd96ea96ad3dULL},
 {23,2610,2723,113,107,189848,174909,4051,101,10888,2044,11011,5,96,209,0xae3d89c5a5ab5f31ULL,0x10e0d36f2464be94ULL,0xcae203149cdbe72bULL},
 {24,2723,2837,114,100,27497,15881,1758,94,9858,788,3354,6,56,75,0x1060c882df5a0cf8ULL,0x2b582f8a2f9dcff8ULL,0x8b266c4efe728663ULL},
 {25,2837,2950,113,108,141500,127849,4331,99,9320,842,11011,5,102,191,0xf394cb7f7d708f15ULL,0xf1f19c920e586d1ULL,0xeb7ed35c02ca2daaULL},
 {26,2950,3064,114,104,36408,23705,3072,99,9631,1484,2100,5,55,79,0x8a4cdd1357e7f8f6ULL,0xe32ab792da4384d8ULL,0xaa4efdf61a8c8fc7ULL},
 {27,3064,3177,113,108,61944,54428,3041,101,4475,617,4224,5,91,155,0xb838452cc8034eedULL,0x81790172d418e7bcULL,0xb3ca427e4a030792ULL},
 {28,3177,3291,114,104,85858,78895,1896,94,5067,632,11011,5,86,169,0xd0a3c31eefacce62ULL,0xbac23b40e8662977ULL,0xbe7b2de221eacee6ULL},
 {29,3291,3404,113,99,56798,53238,925,84,2635,357,11011,5,88,190,0x39ff7386d79ac2a3ULL,0xb71fb6ebd6b8fbdaULL,0x6d109202071e59f0ULL},
 {30,3404,3518,114,110,168407,150890,5086,97,12431,3567,11011,4,101,197,0x82e56fe1e73857bcULL,0xe77ed92cd47e67ccULL,0xf8112756f0185d0aULL},
 {31,3518,3631,113,106,118429,111299,2511,94,4619,772,11011,5,97,213,0x68451f69fdb89aa8ULL,0xfc917ff351c11fb2ULL,0x79cee14854d34df0ULL},
 {32,3631,3745,114,111,146512,135949,3324,94,7239,551,11011,5,105,251,0x54a13b90700a6420ULL,0x3669617067e7d7d0ULL,0xaee330540aedab17ULL},
 {33,3745,3858,113,102,155612,142915,3644,93,9053,1484,11011,6,80,175,0x2a9424787b167102ULL,0xfa936a32394698e8ULL,0x87e2088a8bd9268dULL},
 {34,3858,3972,114,110,225479,215383,3100,97,6996,1484,11011,4,96,247,0xb41a5e510ca6acf0ULL,0x57d6754ee26a4430ULL,0x8eb2ff3ad1156195ULL},
 {35,3972,4085,113,105,274847,267375,1929,91,5543,817,11011,5,99,255,0x66844b654aa3e4a9ULL,0x9fd28201ad004158ULL,0x49318b3d9bdea17bULL},
 {36,4085,4199,114,102,31945,25526,1212,87,5207,442,4224,6,68,112,0x67e3e297a889993aULL,0x111f4a231817f83aULL,0x6f22296d62c30d43ULL},
 {37,4199,4312,113,108,90900,76940,4273,99,9687,968,11011,8,83,142,0x7e7cdc5387d6d05eULL,0x8736b5c577f8e30cULL,0xb55eab8ce6b1e71cULL},
 {38,4312,4426,114,110,168945,157886,4589,101,6470,663,11011,7,100,234,0x4512d582e2114437ULL,0x58a94160d3777ebULL,0xbb1fcff61ac6fc9cULL},
 {39,4426,4539,113,110,195271,175016,6610,106,13645,2174,11011,6,104,217,0x1fa339bae3cfb757ULL,0x6941bd3d4c53a6eeULL,0x7d9391115d5b100bULL},
 {40,4539,4653,114,109,136064,122422,3303,102,10339,1037,11011,4,103,212,0xfb0e33b9e8ce2c1aULL,0xddfd70589b1a61d6ULL,0xbcbf20b22be47d8bULL},
 {41,4653,4766,113,109,237109,224211,4018,96,8880,570,11011,4,105,257,0x5144c01c839c1e15ULL,0xf36a4ddf2e377760ULL,0x75ba82307ea067eeULL},
 {42,4766,4880,114,105,92115,86276,2058,93,3781,435,11011,5,97,191,0x3131e4569caba3f7ULL,0x55eeae127621b3b3ULL,0x34d5e3665494abcbULL},
 {43,4880,4993,113,106,192539,181836,3244,98,7459,1182,11011,5,104,243,0xa3f2d8737663043bULL,0xbee6d0959a014c40ULL,0xe7987d234505015aULL},
 {44,4993,5107,114,114,90209,80509,4246,99,5454,334,4014,5,105,211,0xf21af400615171efULL,0x4eab5009ecd34459ULL,0x564a65150379d6aaULL},
 {45,5107,5220,113,111,364978,357901,1845,105,5232,506,11011,8,109,334,0xb5c49edbf81fb944ULL,0xc169780e0ebabd0cULL,0x31fc169c2c9ba1afULL},
 {46,5220,5334,114,95,61402,57791,1263,76,2348,198,11011,8,74,148,0x3f76036eb4a812aaULL,0x6619ee2ca22a50bbULL,0x873ed875e0eb322ULL},
 {47,5334,5447,112,102,132033,125686,2661,82,3686,522,11011,5,91,190,0xf3debfcb95d119f9ULL,0x4e15af23d9318c40ULL,0xba823c3a50275cb2ULL},
 {48,5447,5561,114,104,164171,153829,4457,91,5885,479,11011,5,83,209,0x3afcfe45e5bea405ULL,0xce2c3aea1bb799d4ULL,0xa3d7d1ec16d3a51aULL},
 {49,5561,5674,113,109,118034,105813,3807,94,8414,1115,11011,5,96,183,0x9d45eb5b301c53cbULL,0xf6bc6be85b12403bULL,0xa1a3370e7ca3829bULL},
 {50,5674,5788,114,108,157464,146311,3700,99,7453,1354,11011,6,95,235,0xb783803ebb365008ULL,0x5b34c35252909dddULL,0xfd52e62210302489ULL},
 {51,5788,5901,113,106,74690,62751,3045,93,8894,1115,11011,5,90,145,0x38c4b6b5f2c14fdcULL,0x57f9f9e3364a916fULL,0x5d23cf4b4f4cbc97ULL},
 {52,5901,6015,114,112,128369,121473,2571,91,4325,617,11011,4,101,253,0xbda63469373aea65ULL,0xb96f3fd4bbe68d91ULL,0x502e99521224ce54ULL},
 {53,6015,6128,113,104,296788,288124,3186,93,5478,526,11011,5,101,244,0x4768d3ecfa22ba93ULL,0x7857d0c85974b764ULL,0xd0f3ac07082b9c5aULL},
 {54,6128,6242,114,107,135704,130142,2027,94,3535,435,11011,4,101,251,0xae31dcb2a890b30eULL,0x23d21a205b40656fULL,0xd59d079e277356ULL},
 {55,6242,6355,113,108,150048,136689,3478,96,9881,817,11011,4,84,168,0xc765555b47fdf066ULL,0x4c04ff78f3f893bULL,0xb55c92b790b1d622ULL},
 {56,6355,6469,114,110,255772,242096,1697,96,11979,3354,11011,8,101,309,0x8a58b681ec624ccbULL,0xa30193e3d83e3929ULL,0xa1a65a45e5e2386aULL},
 {57,6469,6582,113,106,128225,115867,4967,95,7391,666,11011,7,90,148,0x51e885223ff649a2ULL,0x7528f7b08b3fecbbULL,0x679a7c9c0a918d79ULL},
 {58,6582,6696,114,110,82906,72968,1827,98,8111,1309,11011,7,95,208,0x1c577b86695f85edULL,0x82e151d46c1cd319ULL,0x54ee921d87ea9ab7ULL},
 {59,6696,6809,113,112,87726,81749,2253,96,3724,414,4014,5,109,260,0x821242880060b7bdULL,0xaf7904a1406911ceULL,0xbb3428bbfdeda65ULL},
 {60,6809,6923,114,111,150919,143752,1463,96,5704,1182,11011,4,94,225,0x73b1d3c7f11d7c83ULL,0xcfa2f96beee5f6bcULL,0x577bca4c7943aed3ULL},
 {61,6923,7036,113,108,325984,320902,1587,91,3495,488,11011,15,86,323,0x8605a07feea71aa0ULL,0x1e56283005240250ULL,0x605fa1474341974aULL},
 {62,7036,7150,114,113,214920,206907,3749,97,4264,400,11011,8,109,282,0xa19498ee48610a4cULL,0x68dac6fb3f6ccbd2ULL,0xdef13734354d1fd1ULL},
 {63,7150,7263,113,111,319845,308856,4488,104,6501,793,11011,7,107,273,0x60b5a59694ad1a5bULL,0x8f87ddf5ea455134ULL,0x7dcf7bd7c2e3061bULL},
 {64,7263,7376,113,102,73301,60080,3888,91,9333,912,11011,5,90,126,0xbce24132f00e5ddfULL,0xb9d8f99e32867ca9ULL,0x84cced0e9e1b2a91ULL},
 {65,7376,7490,114,102,98403,86408,3046,98,8949,1953,11011,4,60,112,0xa150641727717a05ULL,0xf287235cd1a70588ULL,0xdc9da29c5a2385e7ULL},
 {66,7490,7603,113,110,177829,168124,2710,99,6995,663,11011,8,105,263,0x1d4c97a704088aa8ULL,0xa9f565f86caa87d6ULL,0x93fb87af4ca0a6adULL},
 {67,7603,7717,114,112,278144,263746,5688,100,8710,818,11011,7,108,269,0xd20a1b30996e6d3bULL,0x9c3d455eca06006bULL,0xd4910b6d09a004a3ULL},
 {68,7717,7830,113,113,167345,159339,2380,102,5626,772,11011,6,105,254,0xde8c7b416091e5f4ULL,0x3de0c91f8b66943dULL,0x7bb2673154932f40ULL},
 {69,7830,7944,113,99,265100,258719,2452,90,3929,500,11011,6,87,229,0x50ba2d59ee513685ULL,0xce7f147f7dac9f15ULL,0x7e33f813414ae1f3ULL},
 {70,7944,8057,112,99,195381,186175,3500,88,5706,663,11011,4,91,160,0x721433a5084604cULL,0x3c928e4f1cfa7378ULL,0x40c5fa580f2fe40eULL},
 {71,8057,8171,113,107,243246,226572,6090,95,10584,788,11011,13,90,197,0xa4ae72a30bf4f254ULL,0xb2938b85dcf03efeULL,0x992e78a9ca74ac01ULL},
}};
struct Row {
 uint64_t idx=0,ord=0,gid=0,T=0,q=0,sq=0,pe=0,old=0,pure=0,direct=0,digest=0;
};
vector<Row> readManifest(const string& path,const Budget& b){
 ifstream in(path);assert(in);
 vector<Row> out;
 uint64_t pe=0,old=0,pure=0,direct=0,active=0,ad=0;
 for(string line;getline(in,line);)if(line.rfind("row ",0)==0){
  Row r;string w;
  istringstream s(line);
  s>>w>>r.idx>>r.ord>>r.gid>>r.T>>r.sq>>r.pe>>r.old>>r.pure>>r.direct>>hex>>r.digest>>dec;
  assert(s&&w=="row"&&r.idx<270896&&r.ord<622497&&r.gid<5646&&popcount(r.T)==2&&r.T<bit(18));
  r.q=1;
  assert(r.pe<=r.sq&&r.sq==11011&&r.pe<=uint64_t(b.maxPost)&&r.pe==r.old+r.pure+r.direct&&r.direct<=uint64_t(b.maxDirect));
  string suffix; assert(!(s>>suffix));
  assert(out.size()<uint64_t(b.rows));
  assert(out.empty()||(out.back().idx<r.idx&&out.back().ord<r.ord&&out.back().gid<=r.gid));
  out.push_back(r);
  pe+=r.pe;old+=r.old;pure+=r.pure;direct+=r.direct;active+=r.pe!=0;ad+=r.direct!=0;
 }
 assert(int(out.size())==b.rows&&pe==uint64_t(b.pe)&&old==uint64_t(b.old)&&pure==uint64_t(b.pure)&&direct==uint64_t(b.direct));
 assert(active==uint64_t(b.active)&&ad==uint64_t(b.activeDirect));
 return out;
}
void checkPre(const string& path,const vector<Row>& rows,const Budget& b){
 ifstream in(path);assert(in);
 uint64_t preFold=NONE;
 for(const auto& r:rows){
  string line;assert(getline(in,line));
  istringstream q(line);
  string tag;
  uint64_t idx,ord,gid,T,Q,k,sq,pe;
  q>>tag>>idx>>ord>>gid>>T>>Q>>k>>sq>>pe;
  assert(q&&tag=="row"&&idx==r.idx&&ord==r.ord&&gid==r.gid&&T==r.T&&Q==1&&k==1&&sq==r.sq&&pe==r.pe);
  assert(!(q>>tag));
  for(uint64_t z:{idx,ord,gid,T,Q,k,sq,pe})fold(preFold,z);
 }
 string line;assert(!getline(in,line));
 assert(preFold==b.preFold);
}
map<int,vector<E>> loadCores(const string& p,const Budget& b){
 ifstream in(p);assert(in);
 map<int,vector<E>> C;
 for(string line;getline(in,line);){
  istringstream row(line);string w;int id=-1;
  row>>w;assert(w=="g4");row>>w;assert(w=="core");row>>id;assert(id>=0&&id<5646&&(C.empty()||id>C.rbegin()->first)&&int(C.size())<b.coreRecords);
  row>>w;assert(w==":");
  vector<E> es;
  for(string x;row>>x;){
   const size_t sep=x.find('-');assert(sep!=string::npos);
   es.emplace_back(stoi(x.substr(0,sep)),stoi(x.substr(sep+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));
  assert(C.emplace(id,es).second);
 }
 assert(C.size()==uint64_t(b.coreRecords));return C;
}
bool literalGate(B mark,const vector<W::Ring>&S,const vector<W::Ring>&P){
 for(const auto& s:S){
  if(mark&W::edgeset(s.in))return false;
  for(int j:{0,1})if((mark&bit(s.out[j]))&&(mark&bit(s.out[j+2])))return false;
 }
 for(const auto& p:P)if(p.clean){
  if(popcount(mark&W::edgeset(p.in))>=2)return false;
  for(int j=0;j<5;j++)if(mark&bit(p.in[j]))
   for(int off:{0,1,3})if(mark&bit(p.out[(j+off)%5]))return false;
 }
 return true;
}

int main(int argc,char**argv){
 assert(argc==5);
 const int j=stoi(argv[1]);
 const auto it=find_if(exactBlocks.begin(),exactBlocks.end(),[&](Budget x){return x.j==j;});
 assert(it!=exactBlocks.end());const Budget b=*it;
 assert(b.a==j*116216/1024&&b.b==(j+1)*116216/1024);
 assert(b.rows>0&&b.rows<=b.b-b.a&&b.b-b.a<=114&&b.active<=114&&b.pe<=364978&&b.direct<=13645&&b.maxDirect<=3567&&b.coreRecords<=15);
 const auto rows=readManifest(argv[4],b);
 checkPre(argv[3],rows,b);
 const auto C=loadCores(argv[2],b);
 W::init();
 uint64_t blockVerdict=NONE,rowsDigest=NONE,visited=0,litTypes=0,expanded=0,adActive=0,oldCount=0,pureCount=0,directCount=0,postSquare=0,zeroRows=0;
 uint64_t literalGateAudits=0,rebuilds=0,maxDirect=0,cleanTypes=0,cleanIncidences=0;
 int cachedCores=0;
 int lastCore=-1;
 vector<Perm> perms;
 for(const auto& r:rows){
  deadline();
  for(auto z:{r.idx,r.ord,r.gid,r.T,r.sq,r.pe,r.old,r.pure,r.direct,r.digest})fold(rowsDigest,z);
  postSquare+=r.sq;
  W::fold(r.idx);
  const auto& old=C.at(r.gid);
  const auto A=adjacency<n>(old);
  const int u=countr_zero(r.T),v=countr_zero(r.T^bit(u));
  assert(u<v&&v<n&&!(A[u]&bit(v)));
  if(lastCore!=int(r.gid)){
   lastCore=r.gid;++cachedCores;assert(trianglesOf<n>(A).empty()&&cutClass<n>(old)==4);
   perms=automorphisms(A);
  }
  for(const auto& p:perms)assert((pair{min(p[u],p[v]),max(p[u],p[v])}>=pair{u,v}));
  const auto oldSquares=squareSets<n>(A);
  vector<B> surv;
  for(B q:oldSquares)if(!(q&r.T))surv.push_back(q);
  assert(surv.size()==1);
  B hits=0,out=0;
  for(B b=surv[0];b;){
   const int x=take(b);const B nbr=A[x]&~surv[0];
   assert(popcount(nbr)==1&&!(nbr&out));out|=nbr;
   if(nbr&r.T)hits|=bit(x);
  }
  assert(popcount(hits)==1&&popcount(out&r.T)==1);
  const B near=out&r.T,far=r.T^near;
  assert(far&&A[countr_zero(far)]!=(out^near));
  const bool literal=r.pe&&litTypes<2&&expanded==litTypes*uint64_t(b.active)/2;
  if(++rebuilds>uint64_t(b.rows)){cerr<<"rebuild cap; incomplete\n";exit(2);}
  if(r.pe){
   if(expanded>=uint64_t(b.active)){cerr<<"active-type cap; incomplete\n";exit(2);}
   ++expanded;
  }else{assert(r.digest==NONE);++zeroRows;}
  const auto X=expand(old,r.T,literal);
  const auto s=W::literalRings(X.edges,4),p=W::literalRings(X.edges,5),h=W::literalRings(X.edges,6);
  assert(s.size()==1&&s[0].clean&&s[0].chordless);
  B interiors=0,square=0;
  for(int x:s[0].in){
   assert(!(interiors&bit(x)));interiors|=bit(x);
   const auto[u,v]=X.edges.at(x);square|=bit(u)|bit(v);
  }
  assert(square==surv[0]&&popcount(interiors)==4&&popcount(square)==4);
  array<B,22> actualAdj{};
  for(auto[x,y]:X.edges){actualAdj[x]|=bit(y);actualAdj[y]|=bit(x);}
  array<int,22> project{};
  iota(project.begin(),project.end(),0);
  B tri=0,centers=0;
  for(int x=0;x<22;x++)for(int y=x+1;y<22;y++)if(actualAdj[x]&bit(y)){
   for(int z=y+1;z<22;z++)if((actualAdj[x]&bit(z))&&(actualAdj[y]&bit(z))){
    const B a=bit(x)|bit(y)|bit(z);
    assert(!(tri&a));tri|=a;centers|=bit(x);project[y]=project[z]=x;
   }
  }
  assert(popcount(tri)==6&&centers==r.T&&!(square&tri));
  int centerSpokes=0;
  for(int i=0;i<4;i++){
   const int e=s[0].out[i];const auto[x,y]=X.edges.at(e);
   const bool a=bool(square&bit(x)),b=bool(square&bit(y));
   assert(a!=b);
   const int exterior=a?y:x;
   const bool hits=r.T&bit(project[exterior]);
   assert(hits==!(X.eligible&bit(e)));
   if(hits)centerSpokes|=1<<i;
  }
  assert(popcount(B(centerSpokes))==1);
  if(r.pe){
   const auto count=std::count_if(h.begin(),h.end(),[](const auto& q){return q.clean;});
   cleanTypes+=count!=0;cleanIncidences+=count;
  }
  array<int,33> coreIndex{};coreIndex.fill(-1);
  B copied=0;
  for(int i=0;i<27;i++){
   const auto[a,z]=old[i];if(r.T&(bit(a)|bit(z)))continue;
   const auto x=lower_bound(X.edges.begin(),X.edges.end(),old[i]);
   assert(x!=X.edges.end()&&*x==old[i]);
   coreIndex[x-X.edges.begin()]=i;copied|=bit(x-X.edges.begin());
  }
  assert(copied==X.eligible);
  B allowed=X.eligible;
  W::conflict.fill(0);
  for(const auto& q:s){
   assert(q.clean&&q.chordless);
   for(int a:q.in)allowed&=~bit(a);
   for(int a:{0,1})W::addConflict(q.out[a],q.out[a+2]);
  }
  assert(popcount(allowed)==17);
  int twice=0;
  for(B v=allowed;v;){
   const int y=take(v),d=popcount(W::conflict[y]&allowed);
   assert(d<=1);twice+=d;
  }
  assert(twice==2);
  const auto squareConflict=W::conflict;
  W::memo.clear();const auto sq=W::count(allowed,6);
  for(const auto& q:p)if(q.clean){
   assert(q.chordless);
   for(int a=0;a<5;a++){
    for(int z=a+1;z<5;z++)W::addConflict(q.in[a],q.in[z]);
    for(int off:{0,1,3})W::addConflict(q.in[a],q.out[(a+off)%5]);
   }
  }
  W::memo.clear();const auto pe=W::count(allowed,6);
  assert(sq==r.sq&&pe==r.pe);
  uint64_t oldSeen=0,pureSeen=0,direct=0,local=0,verdict=NONE;
  W::seedId=r.idx;W::firstUnion=true;
  const auto go=[&](auto&&self,B q,B mark,int need)->void{
   if(!need){
    if(visited>=uint64_t(b.pe)||local>=r.pe){cerr<<"post-pentagon cap; incomplete\n";exit(2);}
    ++visited;++local;
    assert(literalGate(mark,s,p));++literalGateAudits;
    const int by=W::hexDischarge(mark,h);
    assert(!(mark&interiors));
    B coreMask=0;
    for(B z=mark;z;){
     const int a=coreIndex.at(take(z));assert(a>=0);coreMask|=bit(a);
    }
    assert(popcount(coreMask)==6);
    fold(verdict,coreMask);fold(verdict,by);
    for(auto a:{r.idx,coreMask,uint64_t(by)})fold(blockVerdict,a);
    oldSeen+=by==1;pureSeen+=by==2;direct+=by==0;
    if(oldSeen>r.old||pureSeen>r.pure||direct>r.direct){cerr<<"per-type verdict cap; incomplete\n";exit(2);}
    if(by==0){
     if(W::audited>=uint64_t(b.direct)){cerr<<"direct block cap; incomplete\n";exit(2);}
     if(!W::witness(X.edges,mark)){cerr<<"NO8 type "<<r.idx<<" expanded mask "<<mark<<" core mask "<<coreMask<<'\n';exit(1);}
    }
    return;
   }
   while(popcount(q)>=need){const int i=take(q);self(self,q&~W::conflict[i],mark|bit(i),need-1);}
  };
  go(go,allowed,0,6);
  assert(local==r.pe&&oldSeen==r.old&&pureSeen==r.pure&&direct==r.direct&&verdict==r.digest);
  if(literal){
   W::Graph x{};
   array<array<int,22>,22> I{};
   for(int i=0;i<33;i++){
    auto[a,z]=X.edges[i];x[a]|=bit(z);x[z]|=bit(a);I[a][z]=I[z][a]=i;
   }
   const auto s2=W::rings(x,I,4),p2=W::rings(x,I,5),h2=W::rings(x,I,6);
   W::compareRings(s,s2);W::compareRings(p,p2);W::compareRings(h,h2);
   const W::Tot target{r.sq,r.pe,r.direct,r.old,r.pure};
   W::reconcile(target,W::literalMaskAudit(X.eligible,allowed,squareConflict,s2,p2,h2));
   cout<<"literal type "<<r.idx<<" active index "<<expanded-1<<" raw 54264\n";
   ++litTypes;
  }
  oldCount+=oldSeen;pureCount+=pureSeen;directCount+=direct;adActive+=direct!=0;maxDirect=max(maxDirect,direct);
 }
 assert(expanded==uint64_t(b.active)&&visited==uint64_t(b.pe)&&literalGateAudits==visited);
 assert(oldCount==uint64_t(b.old)&&pureCount==uint64_t(b.pure)&&directCount==uint64_t(b.direct)&&adActive==uint64_t(b.activeDirect));
 assert(litTypes==2&&W::literalAudits==108528&&W::audited==uint64_t(b.direct)&&zeroRows+expanded==rows.size());
 assert(rebuilds==uint64_t(b.rows)&&cachedCores==b.coreRecords);
 assert(maxDirect==uint64_t(b.maxDirect)&&cleanTypes==uint64_t(b.cleanTypes)&&cleanIncidences==uint64_t(b.cleanIncidences));
 assert(rowsDigest==b.rowFold&&blockVerdict==b.verdictFold);
 assert(W::unionAudits>=uint64_t(b.activeDirect)&&W::exactSuccess==W::fallback&&W::greedySuccess+W::exactSuccess==W::audited);
 cout<<"block "<<j<<" ordinals "<<b.a<<' '<<b.b<<" rows "<<rows.size()<<" zero rows "<<zeroRows<<" active expansions "<<expanded<<" all rebuilds "<<rebuilds<<" cores "<<cachedCores<<'\n';
 cout<<"post-square "<<postSquare<<" post-pentagon "<<visited<<" literal geometric masks "<<literalGateAudits
     <<" old-hex "<<oldCount<<" pure-hex "<<pureCount<<" direct "<<directCount<<" direct active "<<adActive<<" max-direct "<<maxDirect<<'\n';
 cout<<"witnessed "<<W::audited<<" DSU "<<W::unionAudits<<" greedy trials "<<W::greedyTries
     <<" greedy steps "<<W::greedySteps<<" fallback "<<W::fallback<<" exact nodes "<<W::exactNodes
     <<" witness digest "<<hex<<W::digest<<dec<<'\n';
 cout<<"active clean-hex types "<<cleanTypes<<" clean-hex incidences "<<cleanIncidences<<'\n';
 cout<<"literal raw "<<W::literalAudits<<" DP calls "<<W::calls<<" row digest "<<hex<<rowsDigest<<" verdict digest "<<blockVerdict<<dec<<'\n';
}
