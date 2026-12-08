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
constexpr array<Budget,18> exactBlocks{{
 {0,0,96,95,95,323165,309521,1942,94,11702,1048,16588,2,95,340,0xfb0e6c8542c8d254ULL,0x61e7492fb21b1a8bULL,0xb5be7ee2fe119224ULL},
 {1,96,192,96,96,267436,241621,3978,95,21837,1493,16588,3,90,226,0xd01f95ae60364b3fULL,0xa8b1995ea34ce102ULL,0xfa0d5ae8ac70a009ULL},
 {2,192,288,96,95,307775,283291,4172,94,20312,1512,16588,4,95,262,0xa29a4d4904b6a825ULL,0x1a9442c2b6c91a65ULL,0xce880bb09da15ce9ULL},
 {3,288,384,96,96,210885,190837,5416,93,14632,1124,9297,4,94,223,0x9a344fa0a92816d7ULL,0x5c559f6518e6ef66ULL,0x76d0809fd5d9668dULL},
 {364,24213,24226,13,13,395444,391523,720,13,3201,504,54264,1,13,77,0x362b2e13e5112869ULL,0xa991999b5df46fccULL,0x367bfc0085248c3aULL},
 {365,24226,24249,23,23,393347,387100,1181,23,5066,1340,54264,2,23,99,0x763fd7bf6f6444d5ULL,0xf638f1a103d9a4eaULL,0xcbb6f4be46013a7bULL},
 {366,24249,24337,88,88,389672,366432,5992,88,17248,2835,16588,2,88,223,0x268dc72d19d6d9dfULL,0x38de5ee516d46c48ULL,0x4edd0d5b148a2a3dULL},
 {367,24337,24427,90,90,396948,366672,8278,90,21998,2881,16588,3,90,211,0xbcf61c11a3e1d807ULL,0xc99a6625c1fac1f5ULL,0x227d238f70dde337ULL},
 {368,24427,24523,96,96,354001,333391,3905,93,16705,1043,16588,3,96,312,0x37a0449e8de933c5ULL,0xa7dab8378507f913ULL,0x13351432c7ceb7c6ULL},
 {746,47562,47658,96,92,342093,288932,5700,92,47461,3941,16588,8,72,160,0xf1a12def5321a50ULL,0xea95ee47c985e7beULL,0x94c3db6fa0f07af7ULL},
 {747,47658,47753,95,93,393169,348044,9419,92,35706,3143,19305,13,87,208,0xe67fb216a43b05beULL,0x24e66cc3e48e577bULL,0x22f444b71a1bced7ULL},
 {748,47753,47849,96,95,345555,328536,2611,94,14408,2553,54264,7,93,245,0xa3ece80b9ba0f8fbULL,0xdcb2f8e1bd1cf082ULL,0x461ccd0c95ed593eULL},
 {749,47849,47910,61,61,397973,379592,4095,60,14286,1786,54264,5,55,155,0x13a447ab655d2971ULL,0x7c64627dc0f55353ULL,0x1513c5c63936a1cbULL},
 {1139,71274,71291,17,17,386971,383660,640,17,2671,466,54264,1,17,106,0xebd9fbd30b120976ULL,0xd809285c924d06d5ULL,0x2b89a6ff0d07d037ULL},
 {1140,71291,71317,26,26,392544,385672,990,26,5882,1043,54264,2,26,130,0x18edc03947f1f346ULL,0xa29d5ec71f4e9a72ULL,0x1bda9863ae4ec6a8ULL},
 {1141,71317,71359,42,42,397854,388453,1166,40,8235,1050,54264,3,42,164,0xbd595347aca17c22ULL,0x3b107fed28ff5d0cULL,0x110859ff30c6612eULL},
 {1142,71359,71368,9,9,386580,382537,252,9,3791,1306,54264,1,9,80,0xe83a2a6e14486d9fULL,0x733ad1bceb9c620bULL,0x711dbe366ba3385ULL},
 {1143,71368,71389,21,21,391286,382133,386,21,8767,1679,54264,2,21,113,0x44174e26383bede6ULL,0x6f2e8dda783677cULL,0xa493bf57482210d6ULL},
}};
struct Row {
 uint64_t idx=0,ord=0,gid=0,T=0,clean=0,sq=0,pe=0,old=0,pure=0,direct=0,digest=0;
};
vector<Row> readManifest(const string& path,const Budget& b){
 ifstream in(path);assert(in);
 vector<Row> out;
 uint64_t pe=0,old=0,pure=0,direct=0,active=0,ad=0;
 for(string line;getline(in,line);)if(line.rfind("row ",0)==0){
  Row r;string w;
  istringstream s(line);
  s>>w>>r.idx>>r.ord>>r.gid>>r.T>>r.sq>>r.pe>>r.old>>r.pure>>r.direct>>hex>>r.digest>>dec;
  assert(s&&w=="row"&&r.idx>0&&r.idx<94149&&r.ord<622497&&r.gid<5646&&popcount(r.T)==2&&r.T<bit(18));
  assert(r.pe<=r.sq&&r.sq==54264&&r.pe<=uint64_t(b.maxPost)&&r.pe==r.old+r.pure+r.direct&&r.direct<=uint64_t(b.maxDirect));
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
void checkPre(const string& path,vector<Row>& rows,const Budget& b){
 ifstream in(path);assert(in);
 uint64_t preFold=NONE;
 for(auto& r:rows){
  string line;assert(getline(in,line));
  istringstream q(line);
  string tag;
  uint64_t idx,ord,gid,T,clean,pe;
  q>>tag>>idx>>ord>>gid>>T>>clean>>pe;
  assert(q&&tag=="row"&&idx==r.idx&&ord==r.ord&&gid==r.gid&&T==r.T&&clean<=7&&pe==r.pe);
  assert(!(q>>tag));r.clean=clean;
  for(uint64_t z:{idx,ord,gid,T,clean,pe})fold(preFold,z);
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
 assert(b.a>=0&&b.b<=94149&&b.b-b.a==b.rows+(j==0));
 assert(b.rows>0&&b.rows<=b.b-b.a&&b.b-b.a<=96&&b.active<=96&&b.pe<=397973&&b.direct<=47461&&b.maxDirect<=3941&&b.coreRecords<=13);
 auto rows=readManifest(argv[4],b);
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
  assert(!oldSquares.empty());
  for(B q:oldSquares)assert(q&r.T);
  const bool literal=r.pe&&litTypes<2&&expanded==litTypes*uint64_t(b.active)/2;
  if(++rebuilds>uint64_t(b.rows)){cerr<<"rebuild cap; incomplete\n";exit(2);}
  if(r.pe){
   if(expanded>=uint64_t(b.active)){cerr<<"active-type cap; incomplete\n";exit(2);}
   ++expanded;
  }else{assert(r.digest==NONE);++zeroRows;}
  const auto X=expand(old,r.T,literal);
  const auto s=W::literalRings(X.edges,4),p=W::literalRings(X.edges,5),h=W::literalRings(X.edges,6);
  assert(s.empty());
  assert(uint64_t(std::count_if(p.begin(),p.end(),[](const auto& q){return q.clean;}))==r.clean);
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
  assert(popcount(allowed)==21);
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
    assert(popcount(mark)==6&&!(mark&~X.eligible));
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
 cout<<"raw "<<postSquare<<" post-pentagon "<<visited<<" literal geometric masks "<<literalGateAudits
     <<" old-hex "<<oldCount<<" pure-hex "<<pureCount<<" direct "<<directCount<<" direct active "<<adActive<<" max-direct "<<maxDirect<<'\n';
 cout<<"witnessed "<<W::audited<<" DSU "<<W::unionAudits<<" greedy trials "<<W::greedyTries
     <<" greedy steps "<<W::greedySteps<<" fallback "<<W::fallback<<" exact nodes "<<W::exactNodes
     <<" witness digest "<<hex<<W::digest<<dec<<'\n';
 cout<<"active clean-hex types "<<cleanTypes<<" clean-hex incidences "<<cleanIncidences<<'\n';
 cout<<"literal raw "<<W::literalAudits<<" DP calls "<<W::calls<<" row digest "<<hex<<rowsDigest<<" verdict digest "<<blockVerdict<<dec<<'\n';
}
