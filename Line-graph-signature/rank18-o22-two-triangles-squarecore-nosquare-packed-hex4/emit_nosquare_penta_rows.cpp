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
constexpr uint64_t n0=94'149, n64=64, callsCap=14'000'000, localCap=100'000, memoCap=100'000;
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
 vector<Cycle> p;
 explicit Core(const vector<E>& es):edges(es),A(adjacency<n>(es)){
  for(auto& x:ix)x.fill(-1);
  for(int i=0;i<27;i++){auto [u,v]=es[i];ix[u][v]=ix[v][u]=i;}
  p=cycles(5);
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
 if(++calls>callsCap||++localCalls>localCap){cerr<<"pentagon-DP call cap; incomplete\n";exit(2);}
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
 if(cache.size()>=memoCap){cerr<<"pentagon-DP memo cap; incomplete\n";exit(2);}
 cache.emplace(key,no+yes);
 return no+yes;
}
void fold(uint64_t& d,uint64_t x){for(int i=0;i<8;i++){d^=x&255;d*=0x100000001b3ULL;x>>=8;}}
struct Fixture{int oid,core;B centers;uint64_t penta;};
map<uint64_t,Fixture> fixtures(const string& name){
 map<uint64_t,Fixture> out;
 ifstream in(name);assert(in);
 for(string line;getline(in,line);)if(line.rfind("stratum index ",0)==0){
  uint64_t idx=0,rawCount=0;
  Fixture x{};
  istringstream row(line);string w;
  row>>w;assert(w=="stratum");row>>w>>idx;assert(w=="index");
  row>>w;assert(w=="global");row>>w>>x.oid;assert(w=="ordinal");
  row>>w>>x.core;assert(w=="core");row>>w>>x.centers;assert(w=="centers");
  row>>w>>rawCount;assert(w=="square"&&rawCount==choices6);
  row>>w>>x.penta;assert(w=="penta"&&x.penta<=choices6);
  assert(idx==out.size()*n0/n64&&out.emplace(idx,x).second);
 }
 assert(out.size()==n64);return out;
}
int main(int argc,char**argv){
 assert(argc==3);
 init();
 ifstream file(argv[1]);assert(file);
 const auto previous=fixtures(argv[2]);
 struct Tot {uint64_t types=0,admitted=0,active=0;};
 map<int,Tot> strata;
 uint64_t nored=0,nActive=0,nP=0,withP=0,nPmax=0,minCount=UINT64_MAX,maxCount=0,total=0,matched=0,pilotSum=0;
 uint64_t digest=0xcbf29ce484222325ULL;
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
  const auto Q=squareSets<n>(C.A);assert(!Q.empty());
  const auto P=automorphisms(C.A);
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(C.A[i]&bit(j))){
   if(++raw>pairCap){cerr<<"orbits cap; incomplete\n";exit(2);}
   bool rep=true;
   for(const auto& p:P)if(pair{min(p[i],p[j]),max(p[i],p[j])}<pair{i,j}){rep=false;break;}
   if(!rep)continue;
   const int ord=int(pairOrbits++);
   const B T=bit(i)|bit(j);
   if(any_of(Q.begin(),Q.end(),[&](B q){return !(q&T);}))continue;
   if(nored>=n0){cerr<<"no-square cap; incomplete\n";exit(2);}
   const auto idx=nored++;
   B allowed=0;
   for(int k=0;k<27;k++){const auto[u,v]=es[k];if(!(T&(bit(u)|bit(v))))allowed|=bit(k);}
   assert(popcount(allowed)==21);
   conflict.fill(0);
   auto pairRule=[&](int x,int y){
    assert(x!=y);
    if((allowed&bit(x))&&(allowed&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
   };
   int clean=0;
   for(const auto& p:C.p)if(!(p.vertices&T)&&!(p.duplicate&~T)){
    ++clean;
    for(int a=0;a<5;a++){
     for(int b=a+1;b<5;b++)pairRule(p.inside[a],p.inside[b]);
     for(int off:{0,1,3})pairRule(p.inside[a],p.spokes[(a+off)%5]);
    }
   }
   localCalls=0;cache.clear();
   const auto c=solve(allowed,6);
   assert(c<=choices6);
   maxCalls=max(maxCalls,localCalls);maxMemo=max<uint64_t>(maxMemo,cache.size());
   nActive+=c!=0;total+=c;minCount=min(minCount,c);maxCount=max(maxCount,c);
   nP+=clean;withP+=clean!=0;nPmax=max<uint64_t>(nPmax,clean);
   auto &t=strata[clean];++t.types;t.active+=c!=0;t.admitted+=c;
   if(auto z=previous.find(idx);z!=previous.end()){
    const auto e=z->second;
    assert(e.oid==ord&&e.core==gid&&e.centers==T&&e.penta==c);
    ++matched;pilotSum+=c;
   }
   fold(digest,idx);fold(digest,ord);fold(digest,gid);fold(digest,T);fold(digest,c);
   cout << "row " << idx << ' ' << ord << ' ' << gid << ' ' << T << ' ' << clean << ' ' << c << '\n';
  }
 }
 assert(gid+1==cores&&raw==pairCap&&pairOrbits==622497&&nored==n0&&matched==n64&&pilotSum==378396);
 assert(nored*choices6==5108901336ULL&&total==542493561&&nActive==93149);
 assert(minCount==0&&maxCount==54264&&withP==91477&&nP==241820&&nPmax==7);
 assert(calls==7628775&&maxCalls==315&&maxMemo==157&&cacheHits==111794);
 assert(digest==0x4c248d8a9d2a7eb2ULL);
 const array<array<uint64_t,3>,8> expected{{
  {2672,2672,144993408}, {13016,13016,211321812},
  {29467,29467,143071147}, {30188,30188,37170841},
  {15080,15000,5536277}, {3381,2670,394519},
  {334,136,5557}, {11,0,0}
 }};
 assert(strata.size()==expected.size());
 for(auto [p,t]:strata)assert((expected.at(p)==array<uint64_t,3>{t.types,t.active,t.admitted}));
 cout<<"cores "<<cores<<" labeled pairs "<<raw<<" all square-core expansions "<<pairOrbits
     <<" no-surviving-square scope "<<nored<<" outside scope "<<pairOrbits-nored<<" pilot reconciliations "<<matched<<'\n';
 cout<<"raw cardinality "<<nored*choices6<<" post-pentagon "<<total<<" discharged by pentagons "<<nored*choices6-total
     <<" active types "<<nActive<<" minimum survivors "<<minCount<<" maximum survivors "<<maxCount<<'\n';
 cout<<"types with clean pentagon "<<withP<<" clean pentagon incidences "<<nP<<" maximum clean pentagons "<<nPmax<<'\n';
 for(auto [p,t]:strata)cout<<"clean pentagons "<<p<<" types "<<t.types<<" active "<<t.active<<" post-pentagon "<<t.admitted<<'\n';
 cout<<"DP calls "<<calls<<" max calls per type "<<maxCalls<<" max memo per type "<<maxMemo
     <<" memo hits "<<cacheHits<<" per-type count digest "<<hex<<digest<<dec<<'\n';
}
