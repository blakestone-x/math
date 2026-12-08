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
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& b){int v=countr_zero(b);b&=b-1;return v;}
constexpr int n=18,N=22,cores=5646,perCore=126,pilot=32;
constexpr uint64_t pairCap=uint64_t(cores)*perCore,autoNodeCap=10'000'000,autOneCap=20'000;
const auto started=chrono::steady_clock::now();
uint64_t autNodes=0,autTotal=0,raw=0,pairOrbits=0,maxAuto=0,maxNodes=0;
void deadline(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(85)){cerr<<"time cap; incomplete\n";exit(2);}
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

constexpr int chartOrbits[]={3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577};
array<bool,4096> chart{};
array<array<uint64_t,7>,28> choose{};
constexpr uint64_t n0=94'149, n64=64, symbolNodeCap=35'000'000, symbolOneCap=500'000;
constexpr uint64_t choices6=54'264;
uint64_t symNodes=0,clauseVisits=0,highestLocal=0,localBase=0;
constexpr uint64_t clauseCap=220'000'000;
void init(){
 for(int p:chartOrbits)for(int i=0;i<6;i++)for(int d:{-1,1}){
  int key=0;
  for(int j=0;j<6;j++){
   const int v=(i+d*j+6)%6,e=d==1?v:(v+5)%6;
   if(p&1<<j)key|=1<<e;
   if(p&1<<(j+6))key|=1<<(v+6);
  }
  chart[key]=true;
 }
 assert(count(chart.begin(),chart.end(),true)==171);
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

struct Cube { B yes,no; bool operator==(const Cube&)const=default; };
using Clauses=vector<Cube>;
void forbid(Clauses& dst,B available,B yes,B no=0){
 assert(!(yes&no));
 if(yes&~available)return;
 if(popcount(yes)>6)return;
 dst.push_back({yes,no&available});
}
void squash(Clauses& f){
 sort(f.begin(),f.end(),[](const Cube&a,const Cube&b){
  const int na=popcount(a.yes|a.no),nb=popcount(b.yes|b.no);
  if(na!=nb)return na<nb;
  return pair{a.yes,a.no}<pair{b.yes,b.no};
 });
 f.erase(unique(f.begin(),f.end()),f.end());
 size_t j=0;
 for(auto c:f){
  bool useless=false;
  for(size_t i=0;i<j;i++)if((f[i].yes&c.yes)==f[i].yes&&(f[i].no&c.no)==f[i].no){
   useless=true;break;
  }
  if(!useless)f[j++]=c;
 }
 f.resize(j);
}
void chargeClause(){
 if(++clauseVisits>clauseCap){cerr<<"symbolic clause cap; incomplete\n";exit(2);}
}
uint64_t solve(B vars,int need,const Clauses& f){
 if(++symNodes>symbolNodeCap||symNodes-localBase>symbolOneCap){
  cerr<<"symbolic cap; incomplete\n";exit(2);
 }
 if(symNodes%16384==1)deadline();
 if(popcount(vars)<need)return 0;
 if(!need||int(popcount(vars))==need){
  const B selected=need?vars:0;
  for(auto c:f){chargeClause();if(!(c.yes&~selected)&&!(c.no&selected))return 0;}
  return 1;
 }
 if(f.empty())return choose[popcount(vars)][need];
 array<int,27> scores{};
 int most=-1,best=-1;
 for(auto c:f){
  chargeClause();
  const B both=c.yes|c.no;
  if(!both)return 0;
  const int len=popcount(both);
  if(popcount(c.yes)>need||popcount(c.no)>popcount(vars)-need)continue;
  assert(!(both&~vars));
  for(B q=both;q;){
   const int k=take(q);
   scores[k]+=1+(9-min(len,9))*(9-min(len,9));
   if(scores[k]>best){best=scores[k];most=k;}
  }
 }
 if(most<0)return choose[popcount(vars)][need];
 const B b=bit(most),left=vars^b;
 uint64_t counter=0;
 // Reject on a fully realized forbidden partial assignment.
 // Branch terminates without materializing any complete mark list.
 for(int selected=0;selected<=1;selected++){
  Clauses child;child.reserve(f.size());
  const int nn=need-selected;
  bool invalid=false;
  for(auto c:f){
   chargeClause();
   if((selected?c.no:c.yes)&b)continue;
   c.yes&=~b;c.no&=~b;
   if(popcount(c.yes)>nn||popcount(c.no)>popcount(left)-nn)continue;
   if(!(c.yes|c.no)){invalid=true;break;}
   child.push_back(c);
  }
  if(!invalid)counter+=solve(left,nn,child);
 }
 return counter;
}
struct Count{
 uint64_t square=0,penta=0,old=0,pure=0,direct=0;
 bool operator==(const Count&)const=default;
 void join(const Count& c){square+=c.square;penta+=c.penta;old+=c.old;pure+=c.pure;direct+=c.direct;}
};
struct MarkConfig{
 B available;
 Clauses q,p,old,pure;
 int qsize=0,psize=0,hsize=0;
};
MarkConfig configure(const Core&C,B T){
 B a=0;
 for(int i=0;i<int(C.edges.size());i++){const auto[u,v]=C.edges[i];if(!(T&(bit(u)|bit(v))))a|=bit(i);}
 assert(popcount(a)==21);
 MarkConfig out{};out.available=a;
 auto clean=[&](const Cycle& c){return !(c.vertices&T)&&!(c.duplicate&~T);};
 for(const auto& q:C.q)if(clean(q)){
  ++out.qsize;
  for(int e:q.inside)forbid(out.q,a,bit(e));
  for(int j:{0,1})forbid(out.q,a,bit(q.spokes[j])|bit(q.spokes[j+2]));
 }
 for(const auto&p:C.p)if(clean(p)){
  ++out.psize;
  for(int i=0;i<5;i++){
   for(int j=i+1;j<5;j++)forbid(out.p,a,bit(p.inside[i])|bit(p.inside[j]));
   for(int off:{0,1,3})forbid(out.p,a,bit(p.inside[i])|bit(p.spokes[(i+off)%5]));
  }
 }
 for(const auto&h:C.h)if(clean(h)){
  ++out.hsize;
  B all=0;for(int e:h.inside)all|=bit(e);
  for(int p=0;p<4096;p++)if(chart[p]){
   B inner=0,spokes=0;
   for(int j=0;j<6;j++){
    if(p&1<<j)inner|=bit(h.inside[j]);
    if(p&1<<(j+6))spokes|=bit(h.spokes[j]);
   }
   forbid(out.old,a,inner|spokes,all&~inner);
  }
  for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++)for(int l=k+1;l<6;l++)
   forbid(out.pure,a,bit(h.inside[i])|bit(h.inside[j])|bit(h.inside[k])|bit(h.inside[l]));
 }
 return out;
}
Count countType(MarkConfig config){
 const B a=config.available;
 Clauses f;
 auto stage=[&](const Clauses& more){
  f.insert(f.end(),more.begin(),more.end());squash(f);
  return solve(a,6,f);
 };
 localBase=symNodes;
 const uint64_t sq=stage(config.q),pe=stage(config.p),old=stage(config.old),last=stage(config.pure);
 highestLocal=max(highestLocal,symNodes-localBase);
 assert(choices6>=sq&&sq>=pe&&pe>=old&&old>=last);
 return {sq,pe,pe-old,old-last,last};
}
void print(const Count& c){
 cout<<" square "<<c.square<<" penta "<<c.penta<<" old-hex "<<c.old<<" pure-hex "<<c.pure<<" admitted "<<c.direct;
}
void fold(uint64_t& d,uint64_t x){for(int i=0;i<8;i++){d^=x&255;d*=0x100000001b3ULL;x>>=8;}}

map<int,pair<int,B>> pilotRows(const string& filename){
 ifstream in(filename);assert(in);
 map<int,pair<int,B>> p;
 for(string line;getline(in,line);)if(line.rfind("type ",0)==0){
  istringstream row(line);string w;int ord=-1,gid=-1;B T=0;
  row>>w>>ord;assert(w=="type");row>>w>>gid;assert(w=="core");row>>w>>T;assert(w=="centers"&&popcount(T)==2);
  assert(ord==int(p.size())*622497/32);
  assert(p.emplace(ord,pair{gid,T}).second);
 }
 assert(p.size()==32);return p;
}
map<int,Count> expectedRows(const string& filename){
 ifstream in(filename);assert(in);
 map<int,Count> p;
 for(string line;getline(in,line);)if(line.rfind("pilot type ",0)==0){
  istringstream row(line);string w;int ord=-1;Count c{};
  row>>w;assert(w=="pilot");row>>w>>ord;assert(w=="type");
  row>>w>>c.square;assert(w=="square");row>>w>>c.penta;assert(w=="penta");
  row>>w>>c.old;assert(w=="old-hex");row>>w>>c.pure;assert(w=="pure-hex");row>>w>>c.direct;assert(w=="admitted");
  assert(p.emplace(ord,c).second);
 }
 assert(p.size()==32);return p;
}
int main(int argc,char**argv){
 assert(argc==5);
 const string mode=argv[1];
 assert(mode=="--pilot-no-square");
 init();
 ifstream file(argv[2]);assert(file);
 const auto oldRows=pilotRows(argv[3]);
 const auto oldExpected=expectedRows(argv[4]);
 uint64_t nored=0,checked=0,tested=0,active=0,withP=0,withH=0,minDirect=UINT64_MAX,maxDirect=0;
 uint64_t digest=0xcbf29ce484222325ULL,nq=0,np=0,nh=0;
 int gid=-1;
 Count sum,oldSum;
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
  const auto P=automorphisms(C.A);
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(C.A[i]&bit(j))){
   if(++raw>pairCap){cerr<<"orbits cap; incomplete\n";exit(2);}
   bool rep=true;
   for(const auto& p:P)if(pair{min(p[i],p[j]),max(p[i],p[j])}<pair{i,j}){rep=false;break;}
   if(!rep)continue;
   const int ord=int(pairOrbits++);
   const B T=bit(i)|bit(j);
   const bool noSquare=none_of(C.q.begin(),C.q.end(),[&](const Cycle& c){return !(c.vertices&T);});
   const auto k0=nored;
   if(noSquare)++nored;
   const bool chosen=noSquare&&checked<n64&&k0==checked*n0/n64;
   const auto fixture=oldRows.find(ord);
   if(!chosen&&fixture==oldRows.end())continue;
   const auto mc=configure(C,T);
   assert(noSquare==(mc.qsize==0));
   const auto c=countType(mc);
   if(fixture!=oldRows.end()){
    assert((fixture->second==pair{gid,T}));
    assert(c==oldExpected.at(ord));
    oldSum.join(c);++tested;
   }
   if(chosen){
    if(++checked>n64){cerr<<"stratum cap; incomplete\n";exit(2);}
    fold(digest,k0);fold(digest,ord);fold(digest,gid);fold(digest,T);
    for(auto val:{c.square,c.penta,c.old,c.pure,c.direct})fold(digest,val);
    active+=c.direct!=0;withP+=mc.psize>0;withH+=mc.hsize>0;
    nq+=mc.qsize;np+=mc.psize;nh+=mc.hsize;
    minDirect=min(minDirect,c.direct);maxDirect=max(maxDirect,c.direct);
    sum.join(c);
    {
     cout<<"stratum index "<<k0<<" global ordinal "<<ord<<" core "<<gid<<" centers "<<T;
     print(c);cout<<'\n';
    }
   }
  }
 }
 assert(gid+1==cores&&raw==pairCap&&pairOrbits==622497&&nored==n0&&checked==n64&&tested==32);
 assert((oldSum==Count{487109,91478,87276,1512,2690}));
 assert(sum.square==checked*choices6&&nq==0&&sum.penta==sum.old+sum.pure+sum.direct);
 assert((sum==Count{3472896,378396,362267,3039,13090}));
 assert(active==64&&minDirect==1&&maxDirect==1654);
 assert(withP==61&&withH==63&&np==165&&nh==176);
 assert(symNodes==245909&&clauseVisits==7080228&&highestLocal==13953);
 assert(digest==0xcf6ae137cf3be4a4ULL);
 cout<<"mode "<<mode<<" cores "<<cores<<" pairs "<<raw<<" expansions "<<pairOrbits<<" no-square types "<<nored
     <<" symbolic fixture cross-checks "<<tested<<" scope "<<checked<<" raw cardinality "<<checked*choices6<<'\n';
 cout<<"totals";print(sum);
 cout<<" active "<<active<<" min direct "<<minDirect<<" max direct "<<maxDirect<<'\n';
 cout<<"with clean pentagon "<<withP<<" with clean hexagon "<<withH<<" clean pentagons "<<np<<" clean hexagons "<<nh
     <<" symbolic nodes "<<symNodes<<" clause visits "<<clauseVisits<<" max nodes per type "<<highestLocal
     <<" digest "<<hex<<digest<<dec<<'\n';
}
