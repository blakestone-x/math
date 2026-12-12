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
uint64_t autNodes=0,autTotal=0,raw=0,pairOrbits=0,expanded=0,maxAuto=0,maxNodes=0;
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

struct Rep { int core,u,v,squares; };
int hitAvoiding(B T,const vector<B>& squares){
 return count_if(squares.begin(),squares.end(),[&](B s){return !(s&T);});
}
int main(int argc,char**argv){
 assert(argc==2);
 ifstream in(argv[1]);assert(in);
 vector<vector<E>> core;
 vector<Rep> reps;reps.reserve(pairCap);
 map<int,pair<uint64_t,uint64_t>> hist;
 int seen=0;uint64_t minCore=126,maxCore=0,minSquares=99,maxSquares=0,projectedSquares=0;
 for(string line;getline(in,line);)if(line.rfind("g4 core ",0)==0){
  if(seen%128==0)deadline();
  const int gid=seen++;assert(gid<cores);
  string w;
  istringstream row(line);int i=-1;
  row>>w;assert(w=="g4");row>>w;assert(w=="core");
  row>>i;assert(i==gid);row>>w;assert(w==":");
  vector<E> es;
  for(string e;row>>e;){
   const auto dash=e.find('-');assert(dash!=string::npos);
   es.emplace_back(stoi(e.substr(0,dash)),stoi(e.substr(dash+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));core.push_back(es);
  const auto G=adjacency<n>(es);
  assert(trianglesOf<n>(G).empty());
  const auto S=squareSets<n>(G);
  assert(!S.empty());
  projectedSquares+=S.size();minSquares=min<uint64_t>(minSquares,S.size());maxSquares=max<uint64_t>(maxSquares,S.size());
  const auto perms=automorphisms(G);
  array<array<int,n>,n> index{};for(auto& a:index)a.fill(-1);
  vector<E> pairs;
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(G[u]&bit(v))){
   index[u][v]=index[v][u]=pairs.size();pairs.emplace_back(u,v);
  }
  assert(pairs.size()==perCore);
  array<int,perCore> fixed{};
  map<int,uint64_t> partOrbits;
  uint64_t fixedTotal=0,localOrbits=0;
  for(int a=0;a<perCore;a++){
   if(++raw>pairCap){cerr<<"independent-pair cap; incomplete\n";exit(2);}
   const auto[u,v]=pairs[a];
   int minimum=a;
   for(const auto& p:perms){
    const int j=index[p[u]][p[v]];assert(0<=j&&j<perCore);
    minimum=min(minimum,j);
    fixed[a]+=j==a;
   }
   assert(fixed[a]>=1);
   fixedTotal+=fixed[a];
   const int s=hitAvoiding(bit(u)|bit(v),S);
   ++hist[s].first;
   if(minimum==a){++localOrbits;++pairOrbits;++partOrbits[s];++hist[s].second;reps.push_back({gid,u,v,s});}
  }
  // Independently stratified Burnside's lemma, summing the fixed counts.
  map<int,uint64_t> fixBySurvivingSquares;
  for(int a=0;a<perCore;a++){
   const auto[u,v]=pairs[a];
   fixBySurvivingSquares[hitAvoiding(bit(u)|bit(v),S)]+=fixed[a];
  }
  for(auto [s,num]:fixBySurvivingSquares)assert(num==partOrbits[s]*perms.size());
  assert(fixedTotal==localOrbits*perms.size());
  assert(localOrbits>=1);
  minCore=min(minCore,localOrbits);maxCore=max(maxCore,localOrbits);
 }
 assert(seen==cores&&raw==pairCap&&reps.size()==pairOrbits);
 assert(projectedSquares==13925&&minSquares==1&&maxSquares==9);
 assert(autTotal==8207&&maxAuto==48&&autNodes==149719&&maxNodes==757);
 assert(raw==711396&&pairOrbits==622497&&minCore==7&&maxCore==126);
 assert(pairOrbits*54264==33779177208ULL);
 assert((hist==map<int,pair<uint64_t,uint64_t>>{
  {0,{105160,94149}}, {1,{304099,270896}}, {2,{220649,192209}},
  {3,{69711,57448}}, {4,{10853,7420}}, {5,{886,372}}, {6,{38,3}}
 }));
 cout<<"square cores "<<seen<<" core squares "<<projectedSquares<<" min squares "<<minSquares
     <<" max squares "<<maxSquares<<" automorphisms "<<autTotal<<" max automorphisms "<<maxAuto
     <<" search nodes "<<autNodes<<" max nodes "<<maxNodes<<'\n';
 cout<<"labeled pairs "<<raw<<" expansion types "<<pairOrbits<<" min orbits/core "<<minCore
     <<" max orbits/core "<<maxCore<<" Burnside cores "<<seen<<" raw six-mark scope "<<pairOrbits*54264<<'\n';
 uint64_t countRaw=0,countOrbits=0;
 for(auto [surviving,h]:hist){
  countRaw+=h.first;countOrbits+=h.second;
  cout<<"surviving squares "<<surviving<<" labeled pairs "<<h.first<<" expansion types "<<h.second<<'\n';
 }
 assert(countRaw==raw&&countOrbits==pairOrbits);
 for(int seq=0;seq<pilot;seq++){
  deadline();
  if(++expanded>pilot){cerr<<"expansion cap; incomplete\n";exit(2);}
  const auto id=seq*pairOrbits/pilot;
  const auto [gid,u,v,s]=reps.at(id);
  const B T=bit(u)|bit(v);
  const auto& E0=core.at(gid);
  const auto coreSquares=squareSets<n>(adjacency<n>(E0));
  const auto x=expand(E0,T,true);
  const auto expSquares=squareSets<N>(adjacency<N>(x.edges));
  vector<B> predicted;
  for(B q:coreSquares)if(!(q&T))predicted.push_back(q);
  assert(predicted==expSquares&&int(predicted.size())==s);
  cout<<"type "<<id<<" core "<<gid<<" centers "<<T<<" eligible "<<x.eligible<<" :";
  for(auto[a,b]:x.edges)cout<<' '<<a<<'-'<<b;
  cout<<'\n';
 }
 assert(expanded==pilot);
}
