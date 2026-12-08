#ifdef NDEBUG
#error "count certificate needs assertions enabled"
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
constexpr int n=18,cores=5646;
constexpr uint64_t autoNodeCap=10'000'000,autOneCap=20'000;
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
constexpr uint64_t callsCap=1'000'000, localCap=100'000, memoCap=100'000;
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
     assert(ix[x][y]>=0&&ix[x][w]>=0);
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
constexpr array<Block,304> blocks{{
 {200,113,109,1244243,102516,11011,10},
 {201,114,112,1255254,204040,11011,7},
 {202,113,105,1244243,202878,11011,7},
 {203,113,101,1244243,181329,11011,7},
 {204,113,105,1244243,70733,11011,5},
 {205,114,104,1255254,95679,11011,6},
 {206,113,109,1244243,172136,11011,7},
 {207,114,114,1255254,425460,11011,5},
 {208,113,111,1244243,128348,11011,10},
 {209,114,112,1255254,284121,11011,8},
 {210,113,108,1244243,103487,11011,7},
 {211,114,110,1255254,259186,11011,11},
 {212,113,109,1244243,170741,11011,6},
 {213,114,107,1255254,214608,11011,8},
 {214,113,108,1244243,324688,11011,6},
 {215,114,112,1255254,265156,11011,10},
 {216,113,113,1244243,234737,11011,8},
 {217,114,106,1255254,149883,11011,12},
 {218,113,109,1244243,281675,11011,11},
 {219,114,114,1255254,258872,11011,9},
 {220,113,112,1244243,438075,11011,13},
 {221,114,112,1255254,82426,4224,5},
 {222,113,106,1244243,100376,11011,5},
 {223,114,114,1255254,199412,11011,4},
 {224,113,97,1244243,107846,11011,6},
 {225,114,103,1255254,102157,11011,4},
 {226,113,105,1244243,93420,11011,5},
 {227,114,107,1255254,70804,11011,5},
 {228,113,110,1244243,243362,11011,6},
 {229,114,113,1255254,173446,11011,5},
 {230,113,104,1244243,207807,11011,4},
 {231,114,104,1255254,90066,11011,7},
 {232,113,108,1244243,113637,11011,6},
 {233,114,108,1255254,151953,11011,6},
 {234,113,113,1244243,215885,11011,6},
 {235,114,113,1255254,207040,11011,5},
 {236,113,109,1244243,67883,1953,5},
 {237,114,108,1255254,98411,11011,6},
 {238,113,106,1244243,94206,11011,5},
 {239,114,105,1255254,150617,11011,6},
 {240,113,104,1244243,64901,3354,8},
 {241,114,99,1255254,123870,11011,6},
 {242,113,102,1244243,134021,11011,5},
 {243,114,108,1255254,299301,11011,6},
 {244,113,101,1244243,145478,11011,5},
 {245,114,106,1255254,97815,11011,7},
 {246,113,103,1244243,174356,11011,8},
 {247,114,91,1255254,52327,11011,5},
 {248,113,102,1244243,310866,11011,6},
 {249,114,106,1255254,300933,11011,6},
 {250,113,109,1244243,265475,11011,6},
 {251,114,111,1255254,118583,11011,7},
 {252,113,109,1244243,221294,11011,7},
 {253,114,93,1255254,269171,11011,8},
 {254,113,110,1244243,300882,11011,9},
 {255,114,108,1255254,275059,11011,9},
 {264,114,113,1255254,329649,11011,4},
 {265,113,111,1244243,206383,11011,5},
 {266,114,108,1255254,271663,11011,6},
 {267,113,109,1244243,159542,11011,8},
 {268,114,113,1255254,288987,11011,7},
 {269,113,109,1244243,147223,11011,7},
 {270,114,113,1255254,215084,11011,4},
 {271,113,110,1244243,239677,11011,6},
 {272,114,113,1255254,282309,11011,4},
 {273,113,101,1244243,100511,11011,5},
 {274,114,109,1255254,179368,11011,6},
 {275,113,111,1244243,205637,11011,7},
 {276,114,103,1255254,163932,11011,6},
 {277,113,104,1244243,454659,11011,5},
 {278,114,104,1255254,83799,11011,6},
 {279,113,112,1244243,300355,11011,5},
 {280,114,103,1255254,199522,11011,7},
 {281,113,87,1244243,69233,11011,7},
 {282,114,106,1255254,143525,11011,6},
 {283,113,109,1244243,345092,11011,5},
 {284,114,105,1255254,119795,11011,10},
 {285,113,105,1244243,168768,11011,6},
 {286,114,106,1255254,197724,11011,6},
 {287,113,113,1244243,253680,11011,6},
 {288,114,100,1255254,205217,11011,11},
 {289,113,107,1244243,138712,11011,4},
 {290,114,102,1255254,152119,11011,5},
 {291,112,103,1233232,232687,11011,9},
 {292,114,104,1255254,157946,11011,6},
 {293,113,104,1244243,104099,11011,4},
 {294,114,109,1255254,156416,11011,6},
 {295,113,105,1244243,196121,11011,5},
 {296,114,113,1255254,343148,11011,9},
 {297,113,105,1244243,236983,11011,7},
 {298,114,112,1255254,294763,11011,8},
 {299,113,108,1244243,388781,11011,6},
 {300,114,107,1255254,150489,11011,8},
 {301,113,104,1244243,226182,11011,11},
 {302,114,112,1255254,195274,11011,7},
 {303,113,105,1244243,252787,11011,11},
 {304,114,109,1255254,188124,11011,13},
 {305,113,108,1244243,108328,4224,5},
 {306,114,107,1255254,123577,11011,5},
 {307,113,101,1244243,182208,11011,4},
 {308,114,112,1255254,211160,11011,5},
 {309,113,112,1244243,283616,11011,5},
 {310,114,111,1255254,152629,11011,4},
 {311,113,108,1244243,237432,11011,5},
 {312,114,103,1255254,129153,11011,5},
 {313,113,108,1244243,209437,11011,6},
 {314,114,108,1255254,109379,11011,7},
 {315,113,109,1244243,201352,11011,5},
 {316,114,105,1255254,98608,11011,6},
 {317,113,112,1244243,140688,11011,6},
 {318,114,109,1255254,106987,11011,5},
 {319,113,108,1244243,172017,11011,7},
 {320,113,108,1244243,45676,4224,7},
 {321,114,109,1255254,159570,11011,6},
 {322,113,101,1244243,121725,11011,4},
 {323,114,112,1255254,109574,11011,5},
 {324,113,107,1244243,215390,11011,6},
 {325,114,110,1255254,185100,11011,6},
 {326,113,105,1244243,136720,11011,5},
 {327,114,103,1255254,64838,11011,6},
 {328,113,109,1244243,172639,11011,8},
 {329,114,101,1255254,83140,11011,5},
 {330,113,110,1244243,212190,11011,7},
 {331,114,110,1255254,223985,11011,5},
 {332,112,105,1233232,161094,11011,9},
 {333,114,112,1255254,271744,11011,6},
 {334,112,108,1233232,170454,11011,8},
 {335,114,114,1255254,389820,11011,6},
 {336,113,105,1244243,154238,11011,7},
 {337,114,99,1255254,134552,11011,6},
 {338,113,104,1244243,209213,11011,7},
 {339,114,108,1255254,283136,11011,6},
 {340,113,110,1244243,150025,11011,9},
 {341,114,108,1255254,255727,11011,10},
 {342,113,107,1244243,101914,11011,12},
 {343,114,113,1255254,319600,11011,11},
 {344,113,105,1244243,214151,11011,12},
 {345,114,109,1255254,209234,11011,17},
 {346,113,109,1244243,167561,11011,4},
 {347,114,105,1255254,268017,11011,5},
 {348,113,111,1244243,248327,11011,5},
 {349,114,114,1255254,139259,11011,4},
 {350,113,102,1244243,44943,3354,5},
 {351,114,109,1255254,95627,11011,4},
 {352,113,110,1244243,278731,11011,5},
 {353,114,105,1255254,111814,11011,4},
 {354,113,106,1244243,168326,11011,5},
 {355,114,113,1255254,205197,11011,4},
 {356,113,107,1244243,96459,11011,5},
 {357,114,110,1255254,121684,11011,8},
 {358,113,109,1244243,148482,11011,9},
 {359,113,105,1244243,99007,11011,7},
 {360,113,93,1244243,65947,11011,5},
 {361,114,102,1255254,137061,11011,5},
 {362,113,109,1244243,283530,11011,8},
 {363,114,113,1255254,106017,11011,6},
 {364,113,107,1244243,98562,11011,6},
 {365,114,108,1255254,95064,11011,8},
 {366,113,106,1244243,121598,11011,5},
 {367,114,102,1255254,165895,11011,5},
 {368,113,112,1244243,341051,11011,5},
 {369,114,111,1255254,131048,11011,6},
 {370,113,105,1244243,64819,11011,7},
 {371,114,101,1255254,106276,11011,11},
 {372,113,103,1244243,59601,11011,6},
 {373,114,98,1255254,101215,11011,5},
 {374,113,109,1244243,257239,11011,5},
 {375,114,110,1255254,197882,11011,9},
 {376,113,113,1244243,292741,11011,7},
 {377,114,110,1255254,318283,11011,5},
 {378,113,104,1244243,191346,11011,5},
 {379,114,114,1255254,367943,11011,8},
 {380,113,111,1244243,94863,11011,6},
 {381,114,111,1255254,276849,11011,5},
 {382,113,107,1244243,159922,11011,5},
 {383,114,108,1255254,104742,11011,6},
 {384,113,103,1244243,171962,11011,6},
 {385,113,109,1244243,364490,11011,7},
 {386,114,114,1255254,250015,11011,6},
 {387,113,111,1244243,307912,11011,9},
 {388,114,110,1255254,165549,11011,7},
 {389,113,111,1244243,177222,11011,7},
 {390,114,106,1255254,195119,11011,14},
 {391,113,110,1244243,189819,11011,15},
 {392,114,110,1255254,155315,11011,7},
 {393,113,112,1244243,114477,11011,4},
 {394,114,114,1255254,207839,11011,4},
 {395,113,112,1244243,362873,11011,5},
 {396,114,111,1255254,241198,11011,5},
 {397,113,112,1244243,397540,11011,4},
 {398,114,113,1255254,209133,11011,4},
 {399,113,111,1244243,191927,11011,5},
 {400,114,113,1255254,242311,11011,6},
 {401,113,113,1244243,323602,11011,4},
 {402,114,113,1255254,266583,11011,5},
 {403,113,111,1244243,313079,11011,6},
 {404,114,113,1255254,161410,11011,5},
 {405,113,107,1244243,135976,11011,4},
 {406,114,111,1255254,102041,11011,6},
 {407,113,111,1244243,122887,11011,6},
 {408,114,110,1255254,198303,11011,6},
 {409,113,105,1244243,97105,11011,5},
 {410,114,110,1255254,114534,11011,7},
 {411,113,110,1244243,146976,11011,8},
 {412,114,108,1255254,177475,11011,6},
 {413,113,107,1244243,320280,11011,6},
 {414,114,106,1255254,208268,11011,6},
 {415,113,109,1244243,173389,11011,5},
 {416,114,111,1255254,228855,11011,5},
 {417,113,110,1244243,283912,11011,7},
 {418,114,110,1255254,231984,11011,6},
 {419,113,106,1244243,187532,11011,12},
 {420,114,108,1255254,232525,11011,8},
 {421,113,99,1244243,129644,11011,9},
 {422,114,111,1255254,297014,11011,12},
 {423,113,104,1244243,179646,11011,9},
 {424,114,105,1255254,107325,11011,4},
 {425,113,104,1244243,197649,11011,5},
 {426,114,112,1255254,164372,11011,5},
 {427,113,110,1244243,396464,11011,6},
 {428,114,108,1255254,205234,11011,5},
 {429,113,95,1244243,271234,11011,5},
 {430,113,104,1244243,72235,4014,4},
 {431,113,111,1244243,144178,11011,5},
 {432,114,112,1255254,348508,11011,5},
 {433,113,111,1244243,277670,11011,7},
 {434,114,112,1255254,231121,11011,6},
 {435,113,111,1244243,265032,11011,6},
 {436,114,108,1255254,262659,11011,5},
 {437,113,106,1244243,205876,11011,7},
 {438,114,102,1255254,235290,11011,5},
 {439,113,102,1244243,91396,11011,4},
 {440,114,101,1255254,64261,11011,5},
 {441,113,101,1244243,234434,11011,5},
 {442,114,113,1255254,220843,11011,5},
 {443,113,112,1244243,121014,11011,4},
 {444,114,85,1255254,22976,2128,5},
 {445,113,85,1244243,46346,11011,4},
 {446,114,101,1255254,52837,2128,7},
 {447,113,109,1244243,81458,11011,5},
 {448,113,111,1244243,238889,11011,5},
 {449,114,111,1255254,113406,11011,5},
 {450,113,108,1244243,164711,11011,7},
 {451,114,111,1255254,291685,11011,6},
 {452,111,96,1222221,202540,11011,6},
 {453,114,113,1255254,320910,11011,5},
 {454,113,108,1244243,217522,11011,4},
 {455,114,112,1255254,496219,11011,6},
 {456,113,98,1244243,87744,11011,5},
 {457,114,106,1255254,271337,11011,6},
 {458,113,113,1244243,323948,11011,4},
 {459,114,113,1255254,237624,11011,8},
 {460,113,111,1244243,261777,11011,11},
 {461,114,110,1255254,269542,11011,8},
 {462,113,107,1244243,249112,11011,10},
 {463,114,103,1255254,125880,11011,8},
 {464,113,107,1244243,101241,11011,7},
 {465,114,109,1255254,111824,11011,5},
 {466,112,102,1233232,95520,11011,5},
 {467,114,112,1255254,126703,11011,4},
 {468,113,112,1244243,126281,11011,5},
 {469,114,110,1255254,78317,11011,5},
 {470,113,107,1244243,68171,11011,5},
 {471,113,111,1244243,106388,11011,4},
 {472,112,103,1233232,109551,11011,4},
 {473,113,108,1244243,159061,11011,5},
 {474,113,105,1244243,170351,11011,5},
 {475,114,108,1255254,171280,11011,5},
 {476,113,109,1244243,178909,11011,5},
 {477,114,100,1255254,125472,11011,10},
 {478,113,104,1244243,160392,11011,6},
 {479,114,111,1255254,94968,11011,8},
 {480,113,110,1244243,100085,11011,6},
 {481,114,112,1255254,137856,11011,5},
 {482,113,112,1244243,268088,11011,4},
 {483,114,114,1255254,323274,11011,7},
 {484,113,113,1244243,207100,11011,4},
 {485,114,114,1255254,166237,11011,5},
 {486,113,106,1244243,154755,11011,5},
 {487,114,110,1255254,156268,11011,4},
 {488,113,103,1244243,76528,11011,5},
 {489,114,112,1255254,96018,11011,5},
 {490,113,110,1244243,395937,11011,5},
 {491,114,106,1255254,96428,11011,5},
 {492,113,111,1244243,107817,11011,5},
 {493,114,110,1255254,142303,11011,6},
 {494,113,104,1244243,113527,11011,4},
 {495,114,110,1255254,229262,11011,4},
 {496,113,109,1244243,145170,11011,4},
 {497,113,107,1244243,187596,11011,6},
 {498,113,109,1244243,194118,11011,5},
 {499,114,108,1255254,309696,11011,6},
 {500,113,111,1244243,117486,11011,6},
 {501,114,110,1255254,44904,4224,6},
 {502,113,113,1244243,401777,11011,7},
 {503,114,111,1255254,305922,11011,5},
 {504,113,102,1244243,73990,11011,5},
 {505,114,107,1255254,220925,11011,5},
 {506,113,111,1244243,230138,11011,5},
 {507,114,106,1255254,313623,11011,4},
 {508,113,111,1244243,193925,11011,6},
 {509,114,104,1255254,128567,11011,5},
 {510,113,105,1244243,74292,3354,5},
 {511,114,97,1255254,233350,11011,6}
}};
struct Pack{int j,start,stop,rows,active,square,post,one,cores;};
constexpr array<Pack,38> packs{{
 {25,200,208,907,859,9986977,1454771,11011,47},
 {26,208,216,908,877,9997988,1750335,11011,60},
 {27,216,224,908,886,9997988,1745456,11011,61},
 {28,224,232,908,843,9997988,1088908,11011,35},
 {29,232,240,908,870,9997988,1099632,11011,38},
 {30,240,248,908,814,9997988,1092069,11011,43},
 {31,248,256,908,848,9997988,2062263,11011,51},
 {33,264,272,908,886,9997988,1858208,11011,40},
 {34,272,280,908,857,9997988,1770570,11011,38},
 {35,280,288,908,834,9997988,1497339,11011,47},
 {36,288,296,907,834,9986977,1343317,11011,43},
 {37,296,304,908,866,9997988,2088407,11011,60},
 {38,304,312,908,868,9997988,1487074,11011,39},
 {39,312,320,908,862,9997988,1167621,11011,40},
 {40,320,328,908,855,9997988,1038593,11011,38},
 {41,328,336,906,869,9975966,1685066,11011,47},
 {42,336,344,908,854,9997988,1608405,11011,61},
 {43,344,352,908,864,9997988,1387119,11011,49},
 {44,352,360,907,865,9986977,1229700,11011,40},
 {45,360,368,908,840,9997988,1073674,11011,41},
 {46,368,376,908,849,9997988,1259131,11011,48},
 {47,376,384,908,878,9997988,1806689,11011,40},
 {48,384,392,907,874,9986977,1822088,11011,64},
 {49,392,400,908,895,9997988,1880302,11011,33},
 {50,400,408,908,892,9997988,1667889,11011,35},
 {51,408,416,908,865,9997988,1436330,11011,43},
 {52,416,424,908,859,9997988,1771112,11011,61},
 {53,424,432,907,849,9986977,1558691,11011,32},
 {54,432,440,908,864,9997988,1917552,11011,39},
 {55,440,448,908,807,9997988,844169,11011,34},
 {56,448,456,906,870,9975966,2045882,11011,37},
 {57,456,464,908,861,9997988,1826964,11011,53},
 {58,464,472,906,870,9975966,814445,11011,34},
 {59,472,480,906,848,9975966,1169984,11011,41},
 {60,480,488,908,891,9997988,1513663,11011,33},
 {61,488,496,908,866,9997988,1257820,11011,33},
 {62,496,504,907,878,9986977,1706669,11011,38},
 {63,504,512,908,843,9997988,1468810,11011,34}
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
 assert(pack.start==8*j&&pack.stop==pack.start+8&&pack.rows<=908&&pack.active<=895&&pack.post<=2088407&&pack.one<=11011&&pack.cores<=64);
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
  assert(block.j==pack.start+k&&block.rows<=114&&block.active<=114&&block.post<=496219&&block.one<=11011&&block.cores<=17);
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
    last=r.gid;cached.emplace(es);
    assert(trianglesOf<n>(cached->A).empty()&&cutClass<n>(es)==4);
    perms=automorphisms(cached->A);++layouts;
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
      assert(popcount(mark)==6&&!(mark&~allowed));
      for(B t=mark;t;)assert(!(conflict[take(t)]&mark));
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
