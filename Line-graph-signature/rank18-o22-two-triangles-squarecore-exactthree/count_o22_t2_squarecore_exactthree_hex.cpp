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
constexpr uint64_t n0=57'448, nPilot=24, callsCap=4'000'000, localCap=100'000, memoCap=100'000;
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
constexpr uint64_t POST=3'018'216,ACTIVE=44'096,ONE=462;
constexpr uint64_t NONE=0xcbf29ce484222325ULL;
uint64_t visits=0,globalVerdict=NONE,manifestDigest=NONE;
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
struct Pre{
 uint64_t idx,ord,gid,T,sides,sq,pe;
 bool operator==(const Pre&)const=default;
};
vector<Pre> inputPre(const string& path){
 ifstream file(path);assert(file);
 vector<Pre> rows;
 uint64_t digest=NONE,post=0,active=0,square=0;
 for(string line;getline(file,line);)if(line.rfind("pre ",0)==0){
  string w;Pre r{};
  istringstream row(line);
  row>>w>>r.idx>>r.ord>>r.gid>>r.T>>r.sides>>r.sq>>r.pe;
  assert(row&&w=="pre"&&r.idx==rows.size()&&rows.size()<n0&&r.gid<5646&&popcount(r.T)==2);
  assert(r.ord<622497&&r.sides==3&&r.pe<=r.sq&&r.sq<=ONE);
  post+=r.pe;square+=r.sq;active+=r.pe!=0;
  for(auto a:{r.idx,r.ord,r.gid,r.T,r.sides,r.sq,r.pe})fold(digest,a);
  rows.push_back(r);
 }
 assert(rows.size()==n0&&post==POST&&square==6460054&&active==ACTIVE&&digest==0xf1c12becdf9637e8ULL);
 return rows;
}
struct Pilot{uint64_t sq=0,pe=0,old=0,pure=0,admit=0;};
map<int,Pilot> inputPilot(const string& path){
 ifstream in(path);assert(in);
 map<int,Pilot> rows;
 for(string line;getline(in,line);)if(line.rfind("pilot type ",0)==0){
  Pilot r;string w;int idx=-1;istringstream row(line);
  row>>w;assert(w=="pilot");row>>w>>idx;assert(w=="type");
  row>>w>>r.sq;assert(w=="square");row>>w>>r.pe;assert(w=="penta");
  row>>w>>r.old;assert(w=="old-hex");row>>w>>r.pure;assert(w=="pure-hex");row>>w>>r.admit;assert(w=="admitted");
  assert(row&&idx==int(rows.size()*n0/nPilot)&&rows.emplace(idx,r).second);
 }
 assert(rows.size()==nPilot);return rows;
}

int main(int argc,char**argv){
 assert(argc==4);
 init();initHex();
 ifstream file(argv[1]);assert(file);
 const auto expected=inputPre(argv[2]);
 const auto pilot=inputPilot(argv[3]);
 uint64_t stratum=0,active=0,matched=0,zero=0,oldSum=0,pureSum=0,admitSum=0,admitActive=0,maxAdmit=0,withCleanHex=0,hexIncidences=0;
 uint64_t qFold=NONE;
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
   const uint64_t ord=pairOrbits++,T=bit(i)|bit(j);
   const int q=count_if(C.q.begin(),C.q.end(),[&](const Cycle& a){return !(a.vertices&T);});
   if(q!=3)continue;
   if(stratum>=n0){cerr<<"exact-three row cap; incomplete\n";exit(2);}
   const auto idx=stratum++;
   B allowed=0;
   for(int k=0;k<27;k++){const auto[u,v]=es[k];if(!(T&(bit(u)|bit(v))))allowed|=bit(k);}
   assert(popcount(allowed)==21);
   conflict.fill(0);
   auto pairRule=[&](int x,int y){
    assert(x!=y);
    if((allowed&bit(x))&&(allowed&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
   };
   for(const auto& c:C.q)if(!(c.vertices&T)){
    assert(!c.duplicate);
    for(int a:c.inside)allowed&=~bit(a);
    for(int a:{0,1})pairRule(c.spokes[a],c.spokes[a+2]);
   }
   localCalls=0;cache.clear();
   const auto sq=solve(allowed,6);
   maxMemo=max<uint64_t>(maxMemo,cache.size());
   for(const auto& p:C.p)if(!(p.vertices&T)&&!(p.duplicate&~T)){
    for(int a=0;a<5;a++){
     for(int b=a+1;b<5;b++)pairRule(p.inside[a],p.inside[b]);
     for(int off:{0,1,3})pairRule(p.inside[a],p.spokes[(a+off)%5]);
    }
   }
   cache.clear();
   const auto pe=solve(allowed,6);
   maxCalls=max(maxCalls,localCalls);maxMemo=max<uint64_t>(maxMemo,cache.size());
   assert((expected.at(idx)==Pre{idx,ord,uint64_t(gid),T,3,sq,pe}));
   assert(pe<=sq&&sq<=ONE);
   uint64_t old=0,pure=0,admit=0,local=0,digest=NONE;
   if(pe){
    if(active>=ACTIVE){cerr<<"active type cap; incomplete\n";exit(2);}
    ++active;
    vector<const Cycle*> clean;
    for(const auto& h:C.h)if(!(h.vertices&T)&&!(h.duplicate&~T))clean.push_back(&h);
    withCleanHex+=!clean.empty();hexIncidences+=clean.size();
    const auto visit=[&](auto&&self,B avail,B chosen,int need)->void{
     if(!need){
      if(visits>=POST||local>=pe){cerr<<"post-pentagon cap; incomplete\n";exit(2);}
      ++visits;++local;
      if(visits%65536==1)deadline();
      const int by=verdict(chosen,clean);
      old+=by==1;pure+=by==2;admit+=by==0;
      fold(digest,chosen);fold(digest,by);
      fold(globalVerdict,idx);fold(globalVerdict,chosen);fold(globalVerdict,by);
      return;
     }
     while(popcount(avail)>=need){
      const int u=take(avail);self(self,avail&~conflict[u],chosen|bit(u),need-1);
     }
    };
    visit(visit,allowed,0,6);
   }else ++zero;
   assert(local==pe&&old+pure+admit==local);
   if(auto i=pilot.find(idx);i!=pilot.end()){
    const auto p=i->second;
    assert(p.sq==sq&&p.pe==pe&&p.old==old&&p.pure==pure&&p.admit==admit);
    ++matched;
   }
   oldSum+=old;pureSum+=pure;admitSum+=admit;admitActive+=admit!=0;maxAdmit=max(maxAdmit,admit);
   for(auto a:{idx,ord,uint64_t(gid),T,uint64_t(3),sq,pe})fold(qFold,a);
   for(auto a:{idx,ord,uint64_t(gid),T,uint64_t(3),sq,pe,old,pure,admit,digest})fold(manifestDigest,a);
   cout<<"row "<<idx<<' '<<ord<<' '<<gid<<' '<<T<<" 3 "<<sq<<' '<<pe<<' '<<old<<' '<<pure<<' '<<admit<<' '<<hex<<digest<<dec<<'\n';
  }
 }
 assert(gid+1==cores&&raw==pairCap&&pairOrbits==622497&&stratum==n0&&matched==nPilot);
 assert(active==ACTIVE&&visits==POST&&oldSum+pureSum+admitSum==POST&&active+zero==n0);
 assert(qFold==0xf1c12becdf9637e8ULL&&calls==814468&&maxCalls==62&&maxMemo==15&&cacheHits==2559);
 assert(oldSum==1608724&&pureSum==307970&&admitSum==1101522&&admitActive==32779&&maxAdmit==462);
 assert(withCleanHex==24247&&hexIncidences==31714&&zero==13352);
 assert(manifestDigest==0x6737d3ec20b816abULL&&globalVerdict==0xfb67574a8a003e0bULL);
 cout<<"types "<<stratum<<" pre-hex rows reconciled "<<stratum<<" zero post-pentagon rows "<<zero
     <<" post-pentagon active "<<active<<" pilot rows reconciled "<<matched<<'\n';
 cout<<"post-pentagon "<<visits<<" old-hex "<<oldSum<<" pure-hex "<<pureSum<<" direct obligations "<<admitSum
     <<" types with obligations "<<admitActive<<" max obligations/type "<<maxAdmit<<'\n';
 cout<<"types with clean hex among post-pentagon active "<<withCleanHex<<" clean hex incidences "<<hexIncidences<<'\n';
 cout<<"DP calls "<<calls<<" pre-hex fold "<<hex<<qFold<<" manifest fold "<<manifestDigest<<" verdict fold "<<globalVerdict<<dec<<'\n';
}
