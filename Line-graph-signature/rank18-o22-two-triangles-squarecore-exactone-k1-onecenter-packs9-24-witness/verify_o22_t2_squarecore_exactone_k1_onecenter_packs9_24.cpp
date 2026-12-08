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
constexpr array<Budget,128> exactBlocks{{
 {72,8171,8284,113,106,119903,110505,2434,102,6964,382,11011,5,92,202,0x691cf74723415548ULL,0x792c8de3ffc5d7a1ULL,0xa506379d7faaa64aULL},
 {73,8284,8398,114,110,245688,237017,4158,99,4513,330,11011,6,97,273,0x8afba5e48a27e754ULL,0x235a1586052c02dfULL,0x378a9e3670a43b54ULL},
 {74,8398,8511,113,103,51349,44504,2063,91,4782,387,4224,4,88,139,0x754c46757a44f3e2ULL,0xc203389c9d427ae8ULL,0x867c3b7c818df833ULL},
 {75,8511,8625,114,107,60693,57483,1014,86,2196,204,11011,5,103,208,0x6fa9c32f19131ad3ULL,0xded875d178fe9194ULL,0x86e949032a581fedULL},
 {76,8625,8738,113,108,130867,117820,4146,95,8901,1046,11011,5,99,193,0xe2829b9a5eafcb10ULL,0x3a704bba7d94cb4ULL,0xa882d49e38ab24b0ULL},
 {77,8738,8852,114,110,166200,153510,4460,99,8230,1023,11011,4,86,178,0xecaf64c6e7f591deULL,0x541ae2a9c87b7048ULL,0xad802c9eb7b86949ULL},
 {78,8852,8965,113,109,135024,121823,2393,98,10808,3567,11011,5,100,216,0x3f2c02059e49f769ULL,0xe05d27120614c019ULL,0xdf9305a4e7f0cb85ULL},
 {79,8965,9079,114,112,320647,311793,2188,96,6666,579,11011,4,103,323,0x974f3b217104d69ULL,0xf69877e5b561474cULL,0xdb343347563ec089ULL},
 {80,9079,9192,113,103,77396,70956,2054,93,4386,360,11011,5,96,172,0x4d0a681956bac4e8ULL,0xd369222a5bd00590ULL,0x882275341b2e7604ULL},
 {81,9192,9306,114,104,95905,82464,4199,96,9242,1953,11011,6,87,159,0x9ce48cc29576d73aULL,0xfee54d744ce87333ULL,0x55e162571765baf8ULL},
 {82,9306,9419,113,104,135775,120818,2430,99,12527,1484,11011,4,78,150,0x2dd2c29ee251a41dULL,0x747edb18adee273bULL,0x37cdb32ebf61ababULL},
 {83,9419,9533,114,113,233100,213634,6476,102,12990,968,11011,7,112,242,0xd066aad411c344deULL,0x61d84d57835dbf94ULL,0xf095ee37c54ff92cULL},
 {84,9533,9646,113,110,138321,130880,2715,100,4726,627,11011,6,108,236,0x19c5c3066307ae26ULL,0x82463f7035b15859ULL,0x854391d26457eb77ULL},
 {85,9646,9760,114,110,142066,130601,3589,102,7876,912,11011,5,84,186,0x9b9dde7d486a011eULL,0x1da70981dc2b698aULL,0x722f8731aecccd7ULL},
 {86,9760,9873,113,106,178375,168398,3584,90,6393,1134,11011,6,100,230,0x8db67633f2aa6229ULL,0xbd89b03bc0af03a4ULL,0x84d26590688a4779ULL},
 {87,9873,9987,114,105,112132,97701,3972,102,10459,1129,11011,5,81,159,0xbad8ee648163f743ULL,0xe66240fb50c75175ULL,0xa0810e8129df1057ULL},
 {88,9987,10100,113,109,163305,150435,3999,104,8871,1078,11011,5,101,204,0x12a395c842f9a798ULL,0x813c0efed30b7dcaULL,0xbdf96cbadffaad5dULL},
 {89,10100,10214,114,107,78008,68304,2276,90,7428,803,4224,5,90,168,0x5fece4752e58047ULL,0xf378577187773e7bULL,0x9075bee06d856a83ULL},
 {90,10214,10327,113,108,147499,130438,5218,103,11843,1115,11011,7,94,167,0xac354b0f368fc4d9ULL,0xd6d962d42fb81a8fULL,0x833e8d27dc1bf6ecULL},
 {91,10327,10441,114,108,198155,183049,5271,97,9835,1078,11011,5,91,177,0xb05496db50853abfULL,0xb73f462571e4c6c7ULL,0xc33e47404c7615b7ULL},
 {92,10441,10554,113,108,196681,179149,3846,95,13686,2044,11011,5,87,188,0x1bf0334bc8c8587bULL,0xb565383fa31ca00ULL,0x8770a3800e8f17cfULL},
 {93,10554,10668,114,99,56114,43682,3678,89,8754,632,11011,5,74,98,0x7470457ca07fa871ULL,0xf5bb8a51c6aade88ULL,0x53971e8eca6fa507ULL},
 {94,10668,10781,113,111,184073,170716,3812,101,9545,1129,11011,5,105,218,0xe769851223fd0170ULL,0x1654231ddb4883f1ULL,0x2e3317decc1612e8ULL},
 {95,10781,10895,114,111,286560,271521,5196,104,9843,852,11011,9,108,231,0x36aa360e8e647101ULL,0x1c0873b298536213ULL,0xa635763677e27b77ULL},
 {96,10895,11008,113,105,83722,69817,3154,96,10751,1134,3354,5,90,158,0x1a45db74bccca40dULL,0xa45bad1b4c2bf71ULL,0x5fec50e3eb1b89ccULL},
 {97,11008,11122,114,107,136859,123920,3908,98,9031,812,11011,7,85,167,0x3de7e30e3cbe1340ULL,0x3f2aab6037cdf516ULL,0xf1be4aec7c6b29fbULL},
 {98,11122,11235,113,105,116780,108400,2078,91,6302,1023,11011,5,94,221,0xd338c5c83b75b8e8ULL,0xc1bb697aef7ac472ULL,0xe6907d13997d5a7fULL},
 {99,11235,11349,114,109,203560,188787,4415,103,10358,1134,11011,8,101,196,0x414e5f2e49b84265ULL,0xd23b37f5801852f1ULL,0xa689fabb2f109e47ULL},
 {100,11349,11462,113,109,182721,174099,2718,95,5904,617,11011,5,95,243,0x9118a688954928a3ULL,0x6ebd3c17af5d688eULL,0x1c7333e31333baf0ULL},
 {101,11462,11576,114,112,137424,129178,2783,96,5463,360,11011,6,104,192,0xacd50ae3180b5d3aULL,0xdaf4583c86a17514ULL,0xd6c93255fb7bf5bfULL},
 {102,11576,11689,113,111,255424,240774,4715,95,9935,2044,11011,5,104,260,0x4a76c16cda6acf5cULL,0xef312030823f1099ULL,0x641d1b37c638c935ULL},
 {103,11689,11803,114,111,155143,143700,3303,105,8140,912,11011,6,103,203,0x91a73acf7aefe1e5ULL,0x398beecab8897dcfULL,0x8d801e4419e01e3bULL},
 {104,11803,11916,113,111,173843,163789,3850,96,6204,603,11011,5,91,198,0xb4db767a2e236d94ULL,0xf67a608ca10760d9ULL,0x1d1554db27798a17ULL},
 {105,11916,12030,114,105,71301,59263,3704,92,8334,1844,11011,6,96,158,0xbcfbde5bd9cc4081ULL,0x15dd8a78033f239fULL,0x156388f92c05d604ULL},
 {106,12030,12143,112,104,224887,214735,3373,97,6779,832,11011,6,99,253,0x15137ca359ea1cddULL,0x4e9116a826a576aaULL,0xc6613a217481f748ULL},
 {107,12143,12257,114,109,68300,57866,3837,98,6597,632,4224,6,89,143,0xefea9b2f7ef8e4fdULL,0x22b1aaea0ea5753bULL,0xd2fe12f1836325cULL},
 {108,12257,12370,113,106,154183,145576,2589,96,6018,1484,11011,4,87,219,0xb38528dfd3dcd46ULL,0x17c96ea11c772d44ULL,0x5a83537ca0f8d356ULL},
 {109,12370,12484,114,114,249571,240602,3118,104,5851,812,11011,5,110,282,0xb78f807f221f026eULL,0x55fee21707d4b8bfULL,0x1e48728c05a0c73cULL},
 {110,12484,12597,113,107,362923,352719,3246,94,6958,561,11011,5,104,310,0xd6b1351c5b724b5bULL,0x8ef4b20fc31f91fULL,0x3c35d83a9180b078ULL},
 {111,12597,12711,114,109,163394,146293,5025,95,12076,1129,11011,6,100,205,0x1d266892f3b1baaeULL,0x5113c9af6cd9b9aeULL,0x55393e72c39d1177ULL},
 {112,12711,12824,113,111,121898,111412,2688,93,7798,1037,11011,7,105,199,0x3c36e1a6c57e9edfULL,0xdc58aeb8b18cb866ULL,0xde304e8d78297f81ULL},
 {113,12824,12938,114,109,140332,127283,4807,100,8242,1484,11011,8,92,172,0x409d994a936be1edULL,0xcd95fb9df0dacc3fULL,0x484a1e4b174bd3c6ULL},
 {114,12938,13051,113,110,93619,84179,2996,99,6444,652,11011,7,94,182,0x697df54a00ff0e2fULL,0x9fbd16fb6b1f1b22ULL,0xe439028594c5fde6ULL},
 {115,13051,13165,114,108,387250,369525,6256,103,11469,3567,11011,7,102,250,0x38770c9f1653cfbbULL,0x64b2e4eeba3c1febULL,0xa726575a87bc524fULL},
 {116,13165,13278,113,103,73530,60168,3346,90,10016,1953,4224,5,90,163,0xf742dc8ef8d99fefULL,0x5a47609b280bd4abULL,0x497dbd55cf92e10bULL},
 {117,13278,13392,114,107,290640,277661,2979,101,10000,1953,11011,5,101,280,0x84924b93b524a122ULL,0xb2e33818518e87ULL,0x74c2bcfa2260a70eULL},
 {118,13392,13505,113,106,75289,62803,3935,92,8551,1309,4014,7,89,172,0x82849f31e83e2933ULL,0xa54d7071f6d2fb9aULL,0x6e1ba60c40c7d54eULL},
 {119,13505,13619,114,110,106782,91365,5352,97,10065,1134,11011,5,95,186,0x4fb91d85440f42f8ULL,0xbc0c09cbe8e75907ULL,0xfff53b682fa4744ULL},
 {120,13619,13732,113,108,144484,130425,5892,96,8167,817,11011,6,102,186,0x4118a7c90c25b5f9ULL,0x30a9b18f22b90476ULL,0xa79c95c9ebfa4884ULL},
 {121,13732,13846,114,105,151683,140159,4280,97,7244,1129,11011,8,88,156,0x614423f0379aafd1ULL,0x7c9b968e90f9be20ULL,0x9e586eba72d2cb89ULL},
 {122,13846,13959,113,102,117836,108871,2976,90,5989,530,11011,5,82,152,0x30e74775ecc5d35cULL,0xdfd50689fb89fcc6ULL,0x8e025a9879af92ccULL},
 {123,13959,14073,114,108,247370,222977,6580,99,17813,3567,11011,6,94,196,0x15c337bf5ee18787ULL,0x94c1b4df5dfdecb0ULL,0xe729d5c8e51d87d0ULL},
 {124,14073,14186,113,111,221182,206813,3994,105,10375,1134,11011,6,103,228,0xb39fec62ebd8ba41ULL,0x744f51463448469ULL,0xeba57d736743c2cULL},
 {125,14186,14300,114,111,163848,147783,4209,105,11856,1023,11011,6,90,172,0x7878186d0327ebf4ULL,0xa55bcb5c4bf08b8eULL,0x4a65fa12b78d0194ULL},
 {126,14300,14413,113,113,286968,272533,4736,102,9699,1354,11011,9,112,252,0xd189b2cb629297f9ULL,0x832981fdf1f27e5cULL,0x56cfbd592fd4df9dULL},
 {127,14413,14527,114,113,244772,227148,4915,98,12709,2044,11011,5,110,277,0xe2cef191b115a413ULL,0xfa7e5bb60d6db61dULL,0xd098e1b6d483ecaeULL},
 {128,14527,14640,113,107,294561,282144,4487,96,7930,1182,11011,6,106,305,0xbf56d73a3b0c6535ULL,0xeda3723f0493a191ULL,0x74425befc709331aULL},
 {129,14640,14753,113,109,244114,220046,7155,100,16913,3354,11011,7,104,223,0xb1285432d34af335ULL,0xc5301cbe8407203ULL,0x37a47af68d70b056ULL},
 {130,14753,14867,114,111,447511,433676,5116,108,8719,1129,11011,9,104,292,0xe4808792dca214b9ULL,0x887f2284d23e6644ULL,0x902f4a9974295722ULL},
 {131,14867,14980,113,105,181593,169009,4587,99,7997,2044,11011,9,91,180,0x8e9a3aefeac43404ULL,0x8ebbf817f6d654d8ULL,0x89c22725a25696d3ULL},
 {132,14980,15094,114,104,137814,115118,8215,95,14481,2044,11011,9,79,124,0x72ef0f929e4df14aULL,0xf4264b94ec662284ULL,0x75466b500aa70bceULL},
 {133,15094,15207,113,101,115469,105876,2609,89,6984,485,11011,8,90,189,0x414ac33fb474c067ULL,0x81f338b3720f1ca0ULL,0x1daeff8108e114ddULL},
 {134,15207,15321,114,102,88600,81168,3721,93,3711,272,11011,6,84,162,0xcd274a6f0be363f2ULL,0x85b23c91e49d5654ULL,0xc11f7b1e94dc70d6ULL},
 {135,15321,15434,113,107,82068,75333,3124,96,3611,424,11011,4,80,166,0x3d20b0d40fff7936ULL,0xa7af819345a2eeeaULL,0x406461072039c438ULL},
 {136,15434,15548,114,112,293680,284342,2647,100,6691,1046,11011,4,108,319,0x2a02cff54ddd8d13ULL,0x56c758d8e781698dULL,0x3df4af3457e4ce2cULL},
 {137,15548,15661,113,109,245866,230172,3552,99,12142,1953,11011,5,95,192,0xfa2264c6d7798b2fULL,0x3da123364a61293eULL,0xc0be112b09ec181cULL},
 {138,15661,15775,114,112,171397,159202,4991,105,7204,842,11011,5,102,241,0x2c437631c5123049ULL,0x6fd7070e5e8e1327ULL,0x90651e9e233b7210ULL},
 {139,15775,15888,113,108,108020,97743,3291,96,6986,1023,4224,5,90,169,0xc86f1bff6cfb13d7ULL,0xd440397697cd376aULL,0xdfc36ccb160a2848ULL},
 {140,15888,16002,114,110,154220,144779,4148,95,5293,562,11011,5,94,205,0x8c3cfd46b2a17632ULL,0x3ffed86b3b685883ULL,0x8d5aa43904f25ba2ULL},
 {141,16002,16115,113,105,95394,89302,1386,88,4706,446,11011,4,89,191,0x57f318e221c42b35ULL,0xf17df3e55fa354afULL,0x80ffa30a7b62111fULL},
 {142,16115,16229,114,109,196761,184885,4405,100,7471,617,11011,5,92,195,0x720f391d265d969dULL,0x9f6672d57bffd78dULL,0x475bf69e95eb2ad7ULL},
 {143,16229,16342,113,107,152907,139521,3817,98,9569,1666,11011,5,98,214,0x89a8029c7b0755e9ULL,0xfbf36671913337a5ULL,0x8a005a1c2a288b75ULL},
 {144,16342,16456,114,110,226566,214446,3898,93,8222,1953,11011,5,96,238,0x907991437dc02508ULL,0x5f203507a8cc5d5fULL,0x4113c5f88749bb88ULL},
 {145,16456,16569,113,109,68376,59519,1932,95,6925,812,11011,6,83,158,0x594883cd843d234bULL,0x6af9161b34dd8e6ULL,0x236cf648deed9e27ULL},
 {146,16569,16683,114,113,364396,346078,3992,102,14326,1844,11011,6,102,295,0x390a5dbee59b63bdULL,0xa483debf10dcad49ULL,0x63c5a4292dcd0ea9ULL},
 {147,16683,16796,113,111,91686,75049,2927,102,13710,1134,4014,7,104,187,0xba2fbb219bb48383ULL,0x4caf934ccc0ed700ULL,0x952abffb3ae01cdaULL},
 {148,16796,16910,113,105,129243,115954,3008,91,10281,1155,11011,6,91,184,0x485c70dce1ebabb9ULL,0x6dd62681e5068d30ULL,0x7123534f9f43be3eULL},
 {149,16910,17023,113,111,281988,262359,7406,106,12223,1915,11011,5,110,243,0x9f5dff6dd640fcb1ULL,0xe88dae932e8bd2c8ULL,0x17977d9fff8aafbdULL},
 {150,17023,17137,114,109,187049,179562,2570,98,4917,625,11011,5,103,276,0x28b0b067dd670830ULL,0x34c687e1e9c1d189ULL,0xab4d19f96627ef0aULL},
 {151,17137,17250,113,112,185245,174236,2388,91,8621,3354,11011,6,108,283,0x8216bf3bcb407b67ULL,0x7d361eeb71ecaeaaULL,0xae1a59570b76bbf7ULL},
 {152,17250,17364,114,112,320027,306144,4436,102,9447,1631,11011,5,107,278,0x632797e3d8bfdc8fULL,0x8fccb19204c06950ULL,0x12008182f6af0b72ULL},
 {153,17364,17477,113,106,134550,124227,3626,88,6697,912,11011,5,102,219,0x9d420921122ded95ULL,0x592f5a8f5f4c1339ULL,0xce143e4677f7f3e2ULL},
 {154,17477,17591,114,110,398991,385038,3059,98,10894,1484,11011,5,107,329,0x4e8d410b9ae021d8ULL,0x88975f1b23049fdaULL,0xe7228afc24493e31ULL},
 {155,17591,17704,113,109,68952,59581,3268,97,6103,617,4224,5,103,174,0x8e9b7e1706e594ccULL,0xda4343c12c02079aULL,0x260dd332531a8fe6ULL},
 {156,17704,17818,114,111,162279,143640,6084,105,12555,1631,11011,5,102,189,0xa4989d790a238199ULL,0x83f9a021626c6df7ULL,0x34ddcc4814f46083ULL},
 {157,17818,17931,113,101,112880,102455,2718,89,7707,788,11011,6,86,170,0x845c6272a603f033ULL,0x91a84cc492c94208ULL,0xfe941983ed20bcdcULL},
 {158,17931,18045,114,102,94210,86771,2027,88,5412,507,11011,6,82,183,0xb243d24df381d5b7ULL,0xcdbe5343b73e0c44ULL,0xdfcdd5252fb45239ULL},
 {159,18045,18158,113,101,109161,97832,3516,81,7813,2044,11011,5,90,183,0x72605e6d1e533255ULL,0xa93e16e397a04de5ULL,0xd9d17298b6b64fe7ULL},
 {160,18158,18272,114,113,262836,242759,6257,104,13820,1484,11011,4,105,241,0xe1c221bfc133bc1aULL,0x3fd56c9a308a60bcULL,0xc160fc45cadfda11ULL},
 {161,18272,18385,113,103,207421,186290,3766,91,17365,1631,11011,6,92,180,0xa1e1e32448c1c72aULL,0xd1f8de77bad9a3b3ULL,0x44176c5089b4c277ULL},
 {162,18385,18499,114,109,206821,186584,4479,102,15758,3567,11011,6,99,197,0x11f19cb220c35d7fULL,0xe96e750883c4fd30ULL,0x84fd278b8f957c51ULL},
 {163,18499,18612,113,105,150791,139469,2773,92,8549,1484,11011,6,83,171,0x10359b50af2446adULL,0x2a046a4fb0dc557ULL,0xa9a8f73b2aad061dULL},
 {164,18612,18726,114,113,229904,218133,3792,107,7979,812,11011,5,106,248,0xa0c705ace3220899ULL,0x31ba4bed748b6e43ULL,0x932e403202236dcULL},
 {165,18726,18839,113,104,160028,144751,4572,92,10705,2044,11011,6,90,162,0xc0d932cd7d916f12ULL,0xc518cc61d89ed471ULL,0x9bd49675def97c4cULL},
 {166,18839,18953,114,113,397614,374282,5781,105,17551,1694,11011,6,107,284,0xf640d182e920b4f2ULL,0x5cb3a981ef9e0610ULL,0x8e006999a742d53dULL},
 {167,18953,19066,113,105,165479,156310,2399,92,6770,968,11011,6,102,227,0xed5e56ce2ed77003ULL,0x8e7b48032582b740ULL,0xddd5193d8d2378c0ULL},
 {168,19066,19180,114,111,390721,371769,7902,110,11050,803,11011,10,102,254,0x9699f3813bac50bbULL,0xd1f04d06a5837c3eULL,0x5f922676050f5365ULL},
 {169,19180,19293,113,108,119668,107309,4274,98,8085,1631,11011,7,97,197,0xd158bcec7ba91055ULL,0x3706c8bcb2cbf3e1ULL,0xcc81ef8ea21b3956ULL},
 {170,19293,19407,114,113,234837,220453,3807,100,10577,3354,11011,9,101,259,0x8dcd4549a5fb2ff8ULL,0x5550a77262851df9ULL,0xe087d661510e7bd6ULL},
 {171,19407,19520,113,112,243316,229454,3734,104,10128,1631,11011,6,97,233,0xca338126f7754187ULL,0x28b4ceca47e955afULL,0x4008c2b0eb60a52eULL},
 {172,19520,19634,114,109,150706,136364,3540,100,10802,1037,11011,10,101,194,0x8cf8923a05d39078ULL,0x81bd682cebd041dULL,0x3f1ce50fd970ea8dULL},
 {173,19634,19747,113,109,93206,82540,3188,100,7478,788,11011,9,92,135,0x2b396f5efc8b0707ULL,0x3fdaaad2fe08a1deULL,0xc2d5b440d21eec6cULL},
 {174,19747,19861,114,113,267992,242426,9575,111,15991,3354,11011,9,100,195,0x9fe8054730dcaefcULL,0x396f46d0653be347ULL,0x6ec36754b4627332ULL},
 {175,19861,19974,113,111,206636,197357,3395,98,5884,515,11011,9,102,235,0xe0d0586bd842e27dULL,0xa5d4cc9804f4a56bULL,0xa1de75fc6becf98aULL},
 {176,19974,20088,114,108,160238,150876,2883,102,6479,1182,11011,4,98,230,0xf09c16d51f8b92bfULL,0x6ae5a5442f6cd368ULL,0xb6977bce1c9e95aULL},
 {177,20088,20201,113,103,99275,90917,1507,91,6851,1309,11011,5,79,142,0xcb15af63afde7745ULL,0x67aca3f5597da980ULL,0xa71284cab61855b3ULL},
 {178,20201,20315,114,107,45668,36471,1532,88,7665,1023,4224,5,94,141,0xc395d19be14d7917ULL,0x71a9e4f0828dcae8ULL,0x20abe8f4671cc703ULL},
 {179,20315,20428,113,110,143457,132581,2884,97,7992,1484,11011,5,103,219,0x35e6a77c1620d37eULL,0x1744a898defbe944ULL,0x91bd03b1630a5114ULL},
 {180,20428,20542,114,110,111106,102588,3222,95,5296,666,11011,6,96,180,0xeb6aa247da810b56ULL,0x62ec55eb824b2078ULL,0x74d1181bf8bb618ULL},
 {181,20542,20655,113,110,161918,152356,2839,105,6723,490,11011,9,102,217,0x6f372ee8819d8b86ULL,0xed192e9e8a419269ULL,0x8db68e86740e9c00ULL},
 {182,20655,20769,114,107,300279,289773,4032,100,6474,502,11011,5,100,259,0x56706aff80168636ULL,0xa735e6190a56237dULL,0x36132d0f61aa3d5bULL},
 {183,20769,20882,113,111,146491,135678,4186,101,6627,652,11011,5,101,190,0x497db932d776c05aULL,0xdd23b7f16596b512ULL,0x4d6d1d6cdc3c0e58ULL},
 {184,20882,20996,114,112,305455,289204,4649,105,11602,1915,11011,4,103,257,0x6c9584fb1879f16eULL,0xe745043bba9568e6ULL,0x210215ee812bf0caULL},
 {185,20996,21109,113,113,355679,341602,3713,106,10364,1182,11011,5,111,312,0x98272ac32920267bULL,0xbbd9cb37001a765cULL,0x6450d2ce680c44d8ULL},
 {186,21109,21223,114,114,301387,289128,4197,109,8062,617,11011,5,112,281,0xbd3d92159f9f25b4ULL,0xf6d5959be9c65a76ULL,0x1b343a18f625f441ULL},
 {187,21223,21336,113,108,239822,231213,3026,95,5583,812,11011,5,104,257,0x599f97a22cc6c1deULL,0xd38f97eb6a635c13ULL,0xe18e7aa6b6ace6d5ULL},
 {188,21336,21450,114,110,301448,287606,5603,104,8239,446,11011,4,97,227,0x47656a3b6c7d151bULL,0x40ab83fe863a0dc2ULL,0x835cda55f2fc12fULL},
 {189,21450,21563,113,111,328870,316003,5431,102,7436,552,11011,8,109,281,0xf3664475f9f8b71fULL,0x367b23565241e86bULL,0x494c6711b77ce07eULL},
 {190,21563,21677,114,109,245261,235374,2927,106,6960,490,11011,8,89,221,0x4a5edb83e3f063e6ULL,0xb025040f096b8130ULL,0xca6db26aeef41ef7ULL},
 {191,21677,21790,113,108,148437,135185,4463,100,8789,1023,11011,10,99,179,0x9b99b7ae2f0fa8d4ULL,0xc4523d0f2f13b807ULL,0xbdf735c219e26d9bULL},
 {192,21790,21903,113,106,83539,78136,1709,84,3694,506,11011,5,95,206,0x458be469058cb3b4ULL,0x208c18e771b5b8f6ULL,0x2bed258a74c87443ULL},
 {193,21903,22017,114,106,197136,186224,3091,100,7821,632,11011,11,88,231,0xc02985da4a4c66fbULL,0x194d084d5f655a36ULL,0x3480764d36266975ULL},
 {194,22017,22130,113,107,232639,216270,6378,98,9991,1078,11011,8,99,215,0xb0051692aa16a8eeULL,0xb621ec887aefe8beULL,0xd55229ef90951a5aULL},
 {195,22130,22244,114,106,192253,187970,1428,87,2855,227,11011,5,94,245,0x572170b5f6eabb2eULL,0xe68a85f5d67ea64ULL,0xdfb5f1d4e8643e96ULL},
 {196,22244,22357,113,101,224142,204056,3959,96,16127,1844,11011,5,86,185,0xe65b1d7790870b32ULL,0x3ca624943da107d8ULL,0xd1721ed7f4179212ULL},
 {197,22357,22471,114,112,199820,181728,3981,108,14111,1694,11011,7,99,197,0xf0fbb6e60b01b811ULL,0x6c76ef62265f102eULL,0x9c77a012a7edc8a2ULL},
 {198,22471,22584,113,102,55618,42545,4102,91,8971,803,4014,4,73,101,0x4d9eab276cc47096ULL,0xd084323b04c19d45ULL,0x7fc4fd23ca1ce063ULL},
 {199,22584,22698,114,110,267791,250696,5750,104,11345,1680,11011,10,105,245,0xb4f07aa1fdfff470ULL,0x9845878680c64b70ULL,0xcbeb585ac70241c0ULL},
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
 assert(b.rows>0&&b.rows<=b.b-b.a&&b.b-b.a<=114&&b.active<=114&&b.pe<=447511&&b.direct<=17813&&b.maxDirect<=3567&&b.coreRecords<=11);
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
