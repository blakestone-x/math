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
#include <optional>
#include <set>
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

array<array<uint64_t,7>,28> choose{};
constexpr uint64_t n0=192'209, nPilot=16, callsCap=1'000'000, localCap=100'000, memoCap=100'000;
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
constexpr uint64_t NONE=0xcbf29ce484222325ULL;
uint64_t visits=0,globalVerdict=NONE,manifestDigest=NONE,preDigest=NONE;
array<bool,4096> chart{},oldAccept{};
void initHex(){
 for(int p:{3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577})
  for(int a=0;a<6;a++)for(int d:{-1,1}){
   int key=0;
   for(int j=0;j<6;j++){
    const int v=(a+d*j+6)%6,e=d==1?v:(v+5)%6;
    if(p&1<<j)key|=1<<e;
    if(p&1<<(j+6))key|=1<<(v+6);
   }
   chart[key]=true;
  }
 assert(count(chart.begin(),chart.end(),true)==171);
 for(int z=0;z<4096;z++){
  const int inside=z&63,outside=z>>6;
  if(popcount(B(inside))>=4)continue;
  for(int p=outside;;p=(p-1)&outside){
   if(chart[inside|(p<<6)]){oldAccept[z]=true;break;}
   if(!p)break;
  }
 }
}
int verdict(B chosen,const vector<const Cycle*>& H){
 bool pure=false;
 for(const auto h:H){
  int m=0;
  for(int j=0;j<6;j++){
   if(chosen&bit(h->inside[j]))m|=1<<j;
   if(chosen&bit(h->spokes[j]))m|=1<<(j+6);
  }
  if(oldAccept[m])return 1;
  pure|=popcount(B(m&63))>=4;
 }
 return pure?2:0;
}

struct Block{int j,rows,active,square,post,one,cores;};
constexpr array<Block,32> blocks{{
 {0,113,109,1244243,109141,11011,4},
 {1,113,105,1244243,133113,11011,5},
 {2,114,106,1255254,72274,11011,4},
 {3,113,92,1244243,35201,4014,7},
 {4,114,113,1255254,172523,11011,5},
 {5,113,102,1244243,86581,11011,5},
 {6,114,109,1255254,95079,11011,5},
 {7,113,103,1244243,87676,11011,4},
 {256,113,110,1244243,187901,11011,9},
 {257,113,109,1244243,176779,11011,13},
 {258,114,102,1255254,41738,4014,5},
 {259,113,107,1244243,87834,4224,4},
 {260,114,106,1255254,103787,11011,4},
 {261,113,110,1244243,157952,11011,5},
 {262,114,105,1255254,126923,11011,4},
 {263,113,103,1244243,172701,11011,5},
 {512,113,104,1244243,129509,11011,5},
 {513,113,113,1244243,347018,11011,5},
 {514,114,108,1255254,222575,11011,8},
 {515,113,110,1244243,190106,11011,6},
 {516,114,109,1255254,142952,11011,4},
 {517,113,106,1244243,143522,11011,5},
 {518,114,101,1255254,62153,11011,7},
 {519,113,111,1244243,186953,11011,7},
 {768,113,109,1244243,194255,11011,5},
 {769,113,108,1244243,158713,11011,4},
 {770,114,105,1255254,97877,11011,5},
 {771,113,107,1244243,122727,11011,5},
 {772,114,112,1255254,170059,11011,5},
 {773,113,109,1244243,119049,11011,5},
 {774,114,105,1255254,126182,11011,5},
 {775,113,100,1244243,104120,11011,4}
}};
struct Pack{int j,start,stop,rows,active,square,post,one,cores;};
constexpr array<Pack,4> packs{{
 {0,0,8,907,839,9986977,791588,11011,32},
 {32,256,264,907,852,9986977,1055615,11011,43},
 {64,512,520,907,862,9986977,1424788,11011,42},
 {96,768,776,907,855,9986977,1092982,11011,31}
}};
struct Pre{uint64_t idx,ord,gid,T,q,k,square,post;};
vector<Pre> readRows(const string& path,const Pack&p){
 ifstream f(path);assert(f);
 vector<Pre> rows;
 uint64_t active=0,sq=0,pe=0;
 for(string line;getline(f,line);){
  string w;Pre q{};istringstream r(line);
  r>>w>>q.idx>>q.ord>>q.gid>>q.T>>q.q>>q.k>>q.square>>q.post;
  assert(r&&w=="row"&&q.idx<270896&&q.ord<622497&&q.gid<5646&&popcount(q.T)==2&&q.T<bit(18));
  assert(q.q==1&&q.k==1&&q.square==11011&&q.post<=q.square);
  if(!rows.empty())assert(rows.back().idx<q.idx&&rows.back().ord<q.ord&&rows.back().gid<=q.gid);
  if(rows.size()>=uint64_t(p.rows)){cerr<<"pack row cap; incomplete\n";exit(2);}
  rows.push_back(q);active+=q.post!=0;sq+=q.square;pe+=q.post;
 }
 assert(rows.size()==uint64_t(p.rows)&&active==uint64_t(p.active)&&sq==uint64_t(p.square)&&pe==uint64_t(p.post));
 return rows;
}
map<int,vector<E>> readCores(const string& path,const Pack&p){
 ifstream f(path);assert(f);
 map<int,vector<E>> G;
 int last=-1;
 for(string line;getline(f,line);){
  string w;int gid=-1;istringstream r(line);
  r>>w;assert(w=="g4");r>>w;assert(w=="core");r>>gid;assert(last<gid&&gid<5646);
  r>>w;assert(w==":");
  vector<E> es;
  for(string t;r>>t;){
   const size_t k=t.find('-');assert(k!=string::npos);
   es.emplace_back(stoi(t.substr(0,k)),stoi(t.substr(k+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));
  if(G.size()>=uint64_t(p.cores)){cerr<<"pack core cap; incomplete\n";exit(2);}
  assert(G.emplace(gid,std::move(es)).second);
  last=gid;
 }
 assert(G.size()==uint64_t(p.cores));return G;
}
int main(int argc,char** argv){
 assert(argc==4);const int j=stoi(argv[1]);
 const auto pit=find_if(packs.begin(),packs.end(),[&](Pack p){return p.j==j;});
 assert(pit!=packs.end());
 const Pack pack=*pit;
 assert(pack.start==8*j&&pack.stop==pack.start+8&&pack.rows<=907&&pack.active<=862&&pack.post<=1424788&&pack.cores<=43);
 init();initHex();
 const auto G=readCores(argv[2],pack);
 const auto pre=readRows(argv[3],pack);
 const auto first=find_if(blocks.begin(),blocks.end(),[&](Block b){return b.j==pack.start;});
 assert(first!=blocks.end()&&first+8<=blocks.end());
 int last=-1;
 optional<Core> cached;
 vector<Perm> perms;
 uint64_t layouts=0,packVisits=0,packActive=0,packSquare=0,packOld=0,packPure=0,packDirect=0,packDirectActive=0,packNode=0;
 size_t i=0;
 for(int k=0;k<8;k++){
  const Block block=*(first+k);
  assert(block.j==pack.start+k&&block.rows<=114&&block.active<=113&&block.post<=347018&&block.one<=11011);
  const size_t stop=i+block.rows;
  assert(stop<=pre.size());
  uint64_t sqSum=0,active=0,oldSum=0,pureSum=0,directSum=0,directActive=0,largest=0,maxSeen=0;
  uint64_t cleanTypes=0,cleanInc=0;
  visits=0;preDigest=manifestDigest=globalVerdict=NONE;calls=0;maxCalls=0;maxMemo=0;cacheHits=0;
  set<int> usedCores;
  for(;i<stop;i++){
   deadline();
   const auto& r=pre[i];
   for(auto t:{r.idx,r.ord,r.gid,r.T,r.q,r.k,r.square,r.post})fold(preDigest,t);
   const auto& es=G.at(r.gid);
   if(last!=int(r.gid)){
    assert(last<int(r.gid)&&layouts<uint64_t(pack.cores));
    last=r.gid;cached.emplace(es);perms=automorphisms(cached->A);++layouts;
   }
   const auto& C=*cached;
   usedCores.insert(r.gid);
   auto t=r.T;const int u=take(t),v=take(t);assert(!t&&!(C.A[u]&bit(v)));
   for(const auto&p:perms)assert((pair{min(p[u],p[v]),max(p[u],p[v])}>=pair{u,v}));
   vector<const Cycle*> Q,P,H;
   for(const auto&q:C.q)if(!(q.vertices&r.T))Q.push_back(&q);
   assert(Q.size()==1&&Q[0]->duplicate==0);
   const auto& sq=*Q[0];
   B Eout=0;
   for(int e:sq.spokes){
    const auto[x,y]=es[e];
    const bool a=sq.vertices&bit(x),b=sq.vertices&bit(y);assert(a!=b);
    const B w=bit(a?y:x);assert(!(Eout&w));Eout|=w;
   }
   const B a=Eout&r.T,b=r.T&~Eout;
   assert(popcount(Eout)==4&&popcount(a)==1&&popcount(b)==1);
   assert(C.A[countr_zero(b)]!=(Eout^a));   // independently reject closed fan3
   for(const auto&p:C.p)if(!(p.vertices&r.T)&&!(p.duplicate&~r.T))P.push_back(&p);
   if(r.post){
    for(const auto&h:C.h)if(!(h.vertices&r.T)&&!(h.duplicate&~r.T))H.push_back(&h);
    cleanTypes+=!H.empty();cleanInc+=H.size();
   }
   B allowed=0;
   for(int e=0;e<27;e++){const auto[x,y]=es[e];if(!(r.T&(bit(x)|bit(y))))allowed|=bit(e);}
   assert(popcount(allowed)==21);
   conflict.fill(0);
   auto add=[&](int x,int y){
    assert(x!=y);
    if((allowed&bit(x))&&(allowed&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
   };
   for(int e:sq.inside)allowed&=~bit(e);
   for(int x:{0,1})add(sq.spokes[x],sq.spokes[x+2]);
   assert(popcount(allowed)==17);
   int doubled=0;
   for(B q=allowed;q;){const int e=take(q),d=popcount(conflict[e]&allowed);assert(d<=1);doubled+=d;}
   assert(doubled==2);
   localCalls=0;cache.clear();
   const auto square=solve(allowed,6);assert(square==11011&&square==r.square);
   for(const auto p:P)for(int x=0;x<5;x++){
    for(int y=x+1;y<5;y++)add(p->inside[x],p->inside[y]);
    for(int off:{0,1,3})add(p->inside[x],p->spokes[(x+off)%5]);
   }
   cache.clear();
   const auto post=solve(allowed,6);
   assert(post==r.post&&post<=uint64_t(block.one)&&post<=11011);
   maxCalls=max(maxCalls,localCalls);maxSeen=max(maxSeen,post);
   uint64_t local=0,old=0,pure=0,direct=0,vd=NONE;
   if(post){
    if(active>=uint64_t(block.active)||packActive>=uint64_t(pack.active)){cerr<<"active cap; incomplete\n";exit(2);}
    ++active;++packActive;
    auto visit=[&](auto&& self,B left,B mark,int need)->void{
     if(!need){
      if(local>=post||visits>=uint64_t(block.post)||packVisits>=uint64_t(pack.post)){cerr<<"mask cap; incomplete\n";exit(2);}
      ++local;++visits;++packVisits;
      if(packVisits%65536==1)deadline();
      const int by=verdict(mark,H);
      old+=by==1;pure+=by==2;direct+=by==0;
      fold(vd,mark);fold(vd,by);
      for(auto z:{r.idx,mark,uint64_t(by)})fold(globalVerdict,z);
      return;
     }
     while(popcount(left)>=need){const int e=take(left);self(self,left&~conflict[e],mark|bit(e),need-1);}
    };
    visit(visit,allowed,0,6);
   }
   assert(local==post&&old+pure+direct==post);
   sqSum+=square;oldSum+=old;pureSum+=pure;directSum+=direct;directActive+=direct!=0;largest=max(largest,direct);
   for(auto z:{r.idx,r.ord,r.gid,r.T,square,post,old,pure,direct,vd})fold(manifestDigest,z);
   cout<<"row "<<r.idx<<' '<<r.ord<<' '<<r.gid<<' '<<r.T<<' '<<square<<' '<<post<<' '<<old<<' '<<pure<<' '<<direct<<' '<<hex<<vd<<dec<<'\n';
  }
  assert(active==uint64_t(block.active)&&visits==uint64_t(block.post)&&sqSum==uint64_t(block.square));
  assert(maxSeen==uint64_t(block.one)&&usedCores.size()==uint64_t(block.cores));
  assert(oldSum+pureSum+directSum==visits);
  cout<<"logical "<<block.j<<" rows "<<block.rows<<" active "<<active<<" square "<<sqSum<<" post "<<visits
      <<" old "<<oldSum<<" pure "<<pureSum<<" direct "<<directSum<<" direct-active "<<directActive<<" max-direct "<<largest<<'\n';
  cout<<"folds "<<block.j<<' '<<hex<<preDigest<<' '<<manifestDigest<<' '<<globalVerdict<<dec
      <<" dp "<<calls<<" max-dp/type "<<maxCalls<<" clean-types "<<cleanTypes<<" clean-incidences "<<cleanInc<<'\n';
  packSquare+=sqSum;packOld+=oldSum;packPure+=pureSum;packDirect+=directSum;packDirectActive+=directActive;packNode+=calls;
 }
 assert(i==pre.size()&&layouts==uint64_t(pack.cores)&&packVisits==uint64_t(pack.post)&&packActive==uint64_t(pack.active));
 assert(packSquare==uint64_t(pack.square)&&packOld+packPure+packDirect==packVisits&&packNode<=8'000'000);
 cout<<"pack "<<pack.j<<" rows "<<i<<" active "<<packActive<<" square "<<packSquare<<" post "<<packVisits<<" old "<<packOld
     <<" pure "<<packPure<<" direct "<<packDirect<<" direct-active "<<packDirectActive<<" core-decodes "<<layouts
     <<" dp "<<packNode<<" expansions 0 witnesses 0\n";
}
