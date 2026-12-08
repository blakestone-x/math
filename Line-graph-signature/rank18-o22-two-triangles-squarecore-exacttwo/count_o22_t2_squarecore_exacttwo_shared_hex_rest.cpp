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
 if(chrono::steady_clock::now()-started>=chrono::seconds(30)){cerr<<"time cap; incomplete\n";exit(2);}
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
constexpr uint64_t n0=192'209, nPilot=16, callsCap=30'000'000, localCap=100'000, memoCap=100'000;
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
struct Scope{int j,start,stop,active,square,post;};
constexpr array<Scope,60> allowedShards{{
 {1,634,1269,559,1906905,482857},
 {2,1269,1904,570,1906905,465320},
 {3,1904,2539,576,1906905,568707},
 {4,2539,3174,603,1906905,440255},
 {5,3174,3809,576,1906905,507602},
 {6,3809,4444,575,1906905,461368},
 {7,4444,5078,586,1903902,477596},
 {8,5078,5713,582,1906905,664920},
 {9,5713,6348,579,1906905,603021},
 {10,6348,6983,602,1906905,514202},
 {11,6983,7618,585,1906905,531323},
 {12,7618,8253,563,1906905,498501},
 {13,8253,8888,570,1906905,559452},
 {14,8888,9522,579,1903902,505363},
 {15,9522,10157,555,1906905,379416},
 {17,10792,11427,549,1906905,449080},
 {18,11427,12062,591,1906905,493734},
 {19,12062,12697,559,1906905,490316},
 {20,12697,13332,565,1906905,462354},
 {21,13332,13966,561,1903902,390967},
 {22,13966,14601,595,1906905,533190},
 {23,14601,15236,591,1906905,553943},
 {24,15236,15871,584,1906905,546087},
 {25,15871,16506,535,1906905,435646},
 {26,16506,17141,579,1906905,547841},
 {27,17141,17776,586,1906905,539143},
 {28,17776,18410,581,1903902,512046},
 {29,18410,19045,591,1906905,626292},
 {30,19045,19680,540,1906905,502783},
 {31,19680,20315,499,1906905,258489},
 {33,20950,21585,524,1906905,346077},
 {34,21585,22220,590,1906905,531286},
 {35,22220,22854,568,1903902,427810},
 {36,22854,23489,582,1906905,492130},
 {37,23489,24124,577,1906905,484981},
 {38,24124,24759,585,1906905,505634},
 {39,24759,25394,587,1906905,580171},
 {40,25394,26029,558,1906905,399878},
 {41,26029,26664,578,1906905,628685},
 {42,26664,27298,600,1903902,702169},
 {43,27298,27933,596,1906905,562220},
 {44,27933,28568,599,1906905,599752},
 {45,28568,29203,594,1906905,586526},
 {46,29203,29838,580,1906905,553653},
 {47,29838,30473,553,1906905,483835},
 {49,31108,31742,539,1903902,426878},
 {50,31742,32377,591,1906905,674740},
 {51,32377,33012,589,1906905,513087},
 {52,33012,33647,574,1906905,466780},
 {53,33647,34282,503,1906905,328647},
 {54,34282,34917,570,1906905,443168},
 {55,34917,35552,564,1906905,457183},
 {56,35552,36186,611,1903902,567590},
 {57,36186,36821,567,1906905,599187},
 {58,36821,37456,565,1906905,407971},
 {59,37456,38091,601,1906905,573412},
 {60,38091,38726,574,1906905,520817},
 {61,38726,39361,569,1906905,564073},
 {62,39361,39996,558,1906905,272976},
 {63,39996,40631,579,1906905,541503}
}};
constexpr uint64_t HARD_SHARD=702169,ONE=3003;
struct Pre{uint64_t idx,ord,gid,T,q,overlap,square,post;};
vector<Pre> readPre(const string& file,const Scope&s){
 ifstream f(file);assert(f);
 vector<Pre> rows;
 uint64_t active=0,sq=0,pe=0;
 for(string line;getline(f,line);){
  string w;Pre p{};istringstream r(line);
  r>>w>>p.idx>>p.ord>>p.gid>>p.T>>p.q>>p.overlap>>p.square>>p.post;
  assert(r&&w=="row"&&p.idx<192209&&p.ord<622497&&p.gid<5646&&p.q==2&&p.overlap==2&&popcount(p.T)==2&&p.T<bit(18));
  assert(p.post<=p.square&&p.square==ONE);
  if(!rows.empty())assert(rows.back().idx<p.idx&&rows.back().ord<p.ord&&rows.back().gid<=p.gid);
  if(rows.size()>=uint64_t(s.stop-s.start)){cerr<<"row cap; incomplete\n";exit(2);}
  for(auto z:{p.idx,p.ord,p.gid,p.T,p.q,p.overlap,p.square,p.post})fold(preDigest,z);
  rows.push_back(p);active+=p.post!=0;sq+=p.square;pe+=p.post;
 }
 assert(rows.size()==uint64_t(s.stop-s.start)&&active==uint64_t(s.active)&&sq==uint64_t(s.square)&&pe==uint64_t(s.post));
 return rows;
}
vector<vector<E>> readCores(const string& p){
 ifstream f(p);assert(f);
 vector<vector<E>> out;
 for(string line;getline(f,line);)if(line.rfind("g4 core ",0)==0){
  string w;int gid=-1;istringstream r(line);
  r>>w;assert(w=="g4");r>>w;assert(w=="core");r>>gid;assert(gid==int(out.size()));r>>w;assert(w==":");
  vector<E> es;
  for(string a;r>>a;){
   const auto k=a.find('-');assert(k!=string::npos);
   es.emplace_back(stoi(a.substr(0,k)),stoi(a.substr(k+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));
  out.push_back(es);
 }
 assert(out.size()==cores);
 return out;
}
int main(int argc,char** argv){
 assert(argc==4);const int j=stoi(argv[1]);
 const auto it=find_if(allowedShards.begin(),allowedShards.end(),[&](Scope s){return s.j==j;});
 assert(it!=allowedShards.end());
 const auto s=*it;
 assert(s.start==j*40631/64&&s.stop==(j+1)*40631/64&&s.post<=int(HARD_SHARD));
 init();initHex();
 const auto rows=readPre(argv[3],s);
 const auto cores=readCores(argv[2]);
 int last=-1;
 vector<Perm> perms;
 array<uint64_t,5> eligibleSpokes{};
 array<array<uint64_t,3>,5> markedSpokes{};
 uint64_t peActive=0,directActive=0,sqTotal=0,oldTotal=0,pureTotal=0,directTotal=0,maxDirect=0,hexTypes=0,hexInc=0;
 for(const auto& r:rows){
  deadline();
  const auto& es=cores.at(r.gid);
  const Core C(es);
  if(last!=int(r.gid)){last=r.gid;perms=automorphisms(C.A);}
  const auto [u,v]=[&](){B T=r.T;const int a=take(T),b=take(T);assert(!T);return pair{a,b};}();
  assert(!(C.A[u]&bit(v)));
  for(const auto& p:perms)assert((pair{min(p[u],p[v]),max(p[u],p[v])}>=pair{u,v}));
  vector<const Cycle*> Q,P,H;
  for(const auto& q:C.q)if(!(q.vertices&r.T))Q.push_back(&q);
  assert(Q.size()==2&&popcount(Q[0]->vertices&Q[1]->vertices)==2);
  const B U=Q[0]->vertices|Q[1]->vertices;
  assert(popcount(U)==6&&!(U&r.T));
  B thetaInner=0,thetaSpokes=0,extNeigh=0;
  for(int k=0;k<27;k++){
   const auto [x,y]=es[k];const bool m=U&bit(x),n=U&bit(y);
   if(m&&n)thetaInner|=bit(k);
   if(m!=n){
    thetaSpokes|=bit(k);
    const B outside=bit(m?y:x);
    assert(!(outside&extNeigh));extNeigh|=outside;
   }
  }
  B cycleInner=0;
  for(const auto q:Q)for(int k:q->inside)cycleInner|=bit(k);
  assert(thetaInner==cycleInner&&popcount(thetaInner)==7&&popcount(thetaSpokes)==4&&popcount(extNeigh)==4);
  const B exterior=(bit(n)-1)^U;
  B reach=exterior&(-exterior),todo=reach;
  while(todo){const B more=C.A[take(todo)]&exterior&~reach;reach|=more;todo|=more;}
  assert(reach==exterior);
  for(const auto& p:C.p)if(!(p.vertices&r.T)&&!(p.duplicate&~r.T))P.push_back(&p);
  if(r.post){
   for(const auto& h:C.h)if(!(h.vertices&r.T)&&!(h.duplicate&~r.T))H.push_back(&h);
   hexTypes+=!H.empty();hexInc+=H.size();
  }
  B a=0;
  for(int k=0;k<27;k++){const auto [x,y]=es[k];if(!(r.T&(bit(x)|bit(y))))a|=bit(k);}
  assert(popcount(a)==21);
  conflict.fill(0);
  const auto add=[&](int x,int y){
   assert(x!=y);
   if((a&bit(x))&&(a&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
  };
  for(const auto q:Q){
   assert(!q->duplicate);
   for(int k:q->inside)a&=~bit(k);
   for(int k:{0,1})add(q->spokes[k],q->spokes[k+2]);
  }
  assert(!(a&thetaInner)&&popcount(a)==14);
  const B usable=a&thetaSpokes;
  assert(popcount(usable)==4-popcount(extNeigh&r.T)&&popcount(usable)>=2);
  ++eligibleSpokes[popcount(usable)];
  for(B left=a;left;)assert(!(conflict[take(left)]&a));
  localCalls=0;cache.clear();
  const auto sq=solve(a,6);
  maxMemo=max<uint64_t>(maxMemo,cache.size());
  for(const auto p:P)for(int k=0;k<5;k++){
   for(int b=k+1;b<5;b++)add(p->inside[k],p->inside[b]);
   for(int d:{0,1,3})add(p->inside[k],p->spokes[(k+d)%5]);
  }
  cache.clear();
  const auto pe=solve(a,6);
  assert(sq==r.square&&pe==r.post);
  maxCalls=max(maxCalls,localCalls);maxMemo=max<uint64_t>(maxMemo,cache.size());
  uint64_t local=0,old=0,pure=0,direct=0,foldLocal=NONE;
  if(pe){
   if(peActive>=uint64_t(s.active)){cerr<<"active-row cap; incomplete\n";exit(2);}
   ++peActive;
   const auto visit=[&](auto&&self,B left,B chosen,int k)->void{
    if(!k){
     if(visits>=uint64_t(s.post)||visits>=HARD_SHARD||local>=r.post){
      cerr<<"post-pentagon budget; incomplete\n";exit(2);
     }
     ++visits;++local;
     if(visits%65536==1)deadline();
     const int code=verdict(chosen,H);
     old+=code==1;pure+=code==2;direct+=code==0;
     ++markedSpokes[popcount(chosen&thetaSpokes)][code];
     fold(foldLocal,chosen);fold(foldLocal,code);
     for(auto d:{r.idx,chosen,uint64_t(code)})fold(globalVerdict,d);
     return;
    }
    while(popcount(left)>=k){const int e=take(left);self(self,left&~conflict[e],chosen|bit(e),k-1);}
   };
   visit(visit,a,0,6);
  }
  assert(local==pe&&old+pure+direct==pe);
  sqTotal+=sq;oldTotal+=old;pureTotal+=pure;directTotal+=direct;directActive+=direct!=0;maxDirect=max(maxDirect,direct);
  for(auto n:{r.idx,r.ord,r.gid,r.T,sq,pe,old,pure,direct,foldLocal})fold(manifestDigest,n);
  cout<<"row "<<r.idx<<' '<<r.ord<<' '<<r.gid<<' '<<r.T<<' '<<sq<<' '<<pe<<' '
      <<old<<' '<<pure<<' '<<direct<<' '<<hex<<foldLocal<<dec<<'\n';
 }
 assert(peActive==uint64_t(s.active)&&sqTotal==uint64_t(s.square)&&visits==uint64_t(s.post));
 assert(oldTotal+pureTotal+directTotal==visits);
 for(int k=2;k<=4;k++)cout<<"eligible theta spokes "<<k<<" types "<<eligibleSpokes[k]<<'\n';
 for(int k=0;k<=4;k++)cout<<"marked theta spokes "<<k<<" direct "<<markedSpokes[k][0]
      <<" old "<<markedSpokes[k][1]<<" pure "<<markedSpokes[k][2]<<'\n';
 cout<<"block "<<j<<" shared ordinals "<<s.start<<' '<<s.stop<<" rows "<<rows.size()<<" active "<<peActive
     <<" zero "<<rows.size()-peActive<<" geometry expansions 0 witnesses 0\n";
 cout<<"post-square "<<sqTotal<<" post-pentagon "<<visits<<" old-hex "<<oldTotal<<" pure-hex "<<pureTotal
     <<" direct obligations "<<directTotal<<" active direct "<<directActive<<" max direct "<<maxDirect<<'\n';
 cout<<"clean hex active "<<hexTypes<<" clean incidence "<<hexInc<<" symbolic calls "<<calls
     <<" max calls/type "<<maxCalls<<" pre-fold "<<hex<<preDigest<<" manifest-fold "<<manifestDigest
     <<" verdict-fold "<<globalVerdict<<dec<<'\n';
}
