#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <utility>
#include <vector>

using namespace std;
using B=uint32_t;
using W=uint64_t;
using Edge=pair<int,int>;
using P6=array<int,6>;
using P8=array<int,8>;
using Graph=array<B,22>;
using Rows=array<B,8>;
using Cycle=array<int,4>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr B all=bit(22)-1;
const auto startTime=chrono::steady_clock::now();
constexpr array<const char*,10> names{"EE","ES","EM","ET","SS","SM","ST","MM","MT","TT"};
constexpr array<int,10> orbitTotals{1352,9805,3658,3360,12178,5879,5529,567,946,473};
constexpr array<int,10> columnTotals{128800,139035,94011,42255,94011,43025,19398,13377,6090,2783};
constexpr int n6=6,n8=8;
const vector<Edge> baseBlock[4]={{},{{0,4}},{{0,4},{1,5}},{{0,4},{0,5}}};

struct Extra {
 B m;
 vector<Edge> e;
 P6 demand;
 vector<P6> group;
 vector<array<B,64>> maps;
};
struct Arm {
 vector<Edge> e;
 P8 demand;
 vector<P8> group;
};
vector<Edge> extrasEdges;
array<vector<Extra>,6> extra;
vector<Arm> arms;
array<vector<B>,3> rowChoices;
array<int,64> decPacked{};
struct Tallies {
 uint64_t nodes=0,extensions=0,column=0,rooted=0,triangle=0,notIsolated=0,cut=0,survive=0,oracles=0;
} totals,local;
bool pilot=false,limit=false;
int air=0;
W fingerprint=0xcbf29ce484222325ULL;
void fold(W x){for(int i=0;i<8;i++){fingerprint^=x&255;fingerprint*=0x100000001b3ULL;x>>=8;}}
void fail(const char* what){cerr<<what<<" cap reached, no exhaustive claim"<<endl;exit(2);}

void init(){
 for(int j=0;j<64;j++){
  if(popcount(B(j))<=2)rowChoices[popcount(B(j))].push_back(j);
  for(int x=0;x<n6;x++)if(j&bit(x))decPacked[j]|=1<<(2*x);
 }
 array<array<int,n6>,n6> idx{};
 for(int u=0;u<n6;u++)for(int v=u+1;v<n6;v++){
  idx[u][v]=idx[v][u]=extrasEdges.size();
  extrasEdges.emplace_back(u,v);
 }
 P6 xx{0,1,2,3,4,5};
 vector<P6> p6;
 do{p6.push_back(xx);}while(next_permutation(xx.begin(),xx.end()));
 vector<bool> seen(bit(15));
 for(B mask=1;mask<bit(15);mask++){
  const int n=popcount(mask);
  if(n>5||seen[mask])continue;
  Extra h{mask,{},{},{},{}};
  array<B,n6> adj{};
  for(B q=mask;q;){auto[u,v]=extrasEdges[take(q)];h.e.emplace_back(u,v);adj[u]|=bit(v);adj[v]|=bit(u);}
  bool legal=true;
  for(int i=0;i<n6;i++){h.demand[i]=3-popcount(adj[i]);legal&=h.demand[i]>=0;}
  for(auto[u,v]:h.e)legal&=!(adj[u]&adj[v]);
  if(!legal)continue;
  for(auto p:p6){
   B next=0;
   for(auto[u,v]:h.e)next|=bit(idx[p[u]][p[v]]);
   seen[next]=true;
   if(next==mask){
    h.group.push_back(p);
    array<B,64> map{};
    for(B j=1;j<64;j++){B r=j;int u=take(r);map[j]=map[r]|bit(p[u]);}
    h.maps.push_back(map);
   }
  }
  assert(!h.group.empty()&&h.group.size()<=63);
  extra[n].push_back(h);
 }
 const array<int,6> en{0,1,2,4,6,7};
 for(int i=1;i<=5;i++)assert(extra[i].size()==size_t(en[i]));
 vector<P8> p8;
 for(int a=0;a<4;a++)for(int d:{1,-1})for(int flip=0;flip<16;flip++){
  P8 p{};
  for(int i=0;i<4;i++)for(int j=0;j<2;j++)p[2*i+j]=2*((a+d*i+4)%4)+(j^((flip>>i)&1));
  p8.push_back(p);
 }
 assert(set<P8>(p8.begin(),p8.end()).size()==128);
 set<vector<Edge>> allPatterns;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++){
  Arm s{baseBlock[i],{},{}};
  for(auto[u,v]:baseBlock[j])s.e.emplace_back(u+2,v+2);
  sort(s.e.begin(),s.e.end());
  s.demand.fill(2);
  for(auto[u,v]:s.e){s.demand[u]--;s.demand[v]--;}
  set<vector<Edge>> orbit;
  for(const auto& p:p8){
   vector<Edge> z;
   for(auto[u,v]:s.e)z.emplace_back(min(p[u],p[v]),max(p[u],p[v]));
   sort(z.begin(),z.end());orbit.insert(z);
   if(z==s.e)s.group.push_back(p);
  }
  assert(orbit.size()*s.group.size()==128);
  for(const auto& e:orbit)assert(allPatterns.insert(e).second);
  arms.push_back(s);
 }
 assert(allPatterns.size()==121&&arms.size()==10);
}
Graph graph(const Arm& a,const Extra& h,const Rows& row){
 Graph g{};
 const auto add=[&](int u,int v){assert(u!=v&&!(g[u]&bit(v)));g[u]|=bit(v);g[v]|=bit(u);};
 for(int i=0;i<4;i++){add(i,(i+1)%4);add(i,4+i);add(4+i,8+2*i);add(4+i,9+2*i);}
 for(auto[u,v]:a.e)add(8+u,8+v);
 for(auto[u,v]:h.e)add(16+u,16+v);
 for(int i=0;i<8;i++)for(B z=row[i];z;)add(8+i,16+take(z));
 for(auto n:g)assert(popcount(n)==3);
 return g;
}
bool triangle(const Graph& g){
 for(int u=0;u<22;u++)for(B x=g[u]&~(bit(u+1)-1);x;)if(g[u]&g[take(x)])return true;
 return false;
}
vector<Cycle> squares(const Graph& g){
 vector<Cycle> vv;
 for(int r=0;r<22;r++)for(int o=r+1;o<22;o++){
  B q=g[r]&g[o]&~(bit(r+1)-1);
  while(q){int x=take(q);for(B z=q;z;){int y=take(z);vv.push_back({r,x,o,y});}}
 }
 return vv;
}
bool isolated(const Graph& g,const Cycle& q){
 B cyc=0,pnodes=0,arms0=0;
 for(int v:q)cyc|=bit(v);
 array<int,4> p{};
 for(int i=0;i<4;i++){
  B z=g[q[i]]&~cyc;
  assert(popcount(z)==1);
  if(z&pnodes)return false;
  pnodes|=z;p[i]=take(z);
 }
 array<B,4> a{};
 for(int i=0;i<4;i++){
  if(g[p[i]]&pnodes)return false;
  a[i]=g[p[i]]&~cyc;
  assert(popcount(a[i])==2);
  if(a[i]&arms0)return false;
  arms0|=a[i];
 }
 for(int i=0;i<4;i++)for(B z=a[i];z;)if(g[take(z)]&a[(i+1)%4])return false;
 return true;
}
vector<B> literalCycles(const Graph& g,int length){
 vector<B> allCycles;
 auto go=[&](auto&& self,int r,int first,int u,int d,B used)->void{
  if(d==length){
   if(first<u&&(g[u]&bit(r)))allCycles.push_back(used);
   return;
  }
  for(B z=g[u]&~(used|(bit(r)-1));z;){
   int v=take(z);self(self,r,d==1?v:first,v,d+1,used|bit(v));
  }
 };
 for(int i=0;i<22;i++)go(go,i,-1,i,1,bit(i));
 return allCycles;
}
bool literalConflicts(const Graph& g){
 const auto sq=literalCycles(g,4),p=literalCycles(g,5),h=literalCycles(g,6);
 for(size_t i=0;i<sq.size();i++){
  for(size_t j=i+1;j<sq.size();j++)if(sq[i]&sq[j])return true;
  for(B x:p)if(x&sq[i])return true;
  for(B x:h)if(x&sq[i])return true;
 }
 return false;
}
void validateLabels(const Graph&g,const Arm& a,const Extra& h,const Rows& row){
 assert(!triangle(g));
 const auto ss=squares(g);
 assert(!ss.empty()&&(ss.front()==Cycle{0,1,2,3}));
 // Recover all rooted layers from ordinary seed adjacency, not incidence parameters.
 B q=15,vp=0,va=0;
 for(int v=0;v<4;v++){B z=g[v]&~q;assert(z==bit(4+v));vp|=z;}
 for(int u=0;u<4;u++){B z=g[4+u]&~q;assert(z==(bit(8+2*u)|bit(9+2*u)));va|=z;}
 assert((all&~(q|vp|va))==B(63)<<16);
 vector<Edge> ra,re;
 for(int i=0;i<8;i++){
  assert((g[8+i]>>16)==row[i]);
  for(int j=i+1;j<8;j++)if(g[8+i]&bit(8+j))ra.emplace_back(i,j);
 }
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(g[16+i]&bit(16+j))re.emplace_back(i,j);
 assert(ra==a.e&&re==h.e);
}
bool badCut(Graph g){
 vector<Edge> edges;
 for(int i=0;i<22;i++)for(B q=g[i]&~(bit(i+1)-1);q;)edges.emplace_back(i,take(q));
 assert(edges.size()==33);
 auto toggle=[&](int i){auto[u,v]=edges[i];g[u]^=bit(v);g[v]^=bit(u);};
 const auto reach=[&](){
  B seen=1,stack=1;
  while(stack){B n=g[take(stack)]&~seen;seen|=n;stack|=n;}
  return seen;
 };
 assert(reach()==all);
 for(int i=0;i<33;i++){
  toggle(i);
  if(reach()!=all)return true;
  for(int j=i+1;j<33;j++){
   toggle(j);
   if(reach()!=all)return true;
   for(int k=j+1;k<33;k++){
    toggle(k);const int n=popcount(reach());toggle(k);
    if(n>1&&n<21)return true;
   }
   toggle(j);
  }
  toggle(i);
 }
 return false;
}
bool canon(const Arm& a,const Extra& h,const Rows& M){
 const W full=W(1)<<h.maps.size();
 for(const auto& p:a.group){
  P8 inverse{};
  for(int i=0;i<8;i++)inverse[p[i]]=i;
  W restrict0=full-1;
  for(int i=0;i<8;i++){
   B small=64;W match=0;
   for(W qq=restrict0;qq;qq&=qq-1){
    const int z=countr_zero(qq);
    B value=h.maps[z][M[inverse[i]]];
    if(value<small){small=value;match=0;}
    if(value==small)match|=W(1)<<z;
   }
   if(small<M[i])return false;
   if(small>M[i])break;
   restrict0=match;
  }
 }
 return true;
}
bool bruteCanon(const Arm& a,const Extra& h,const Rows& M){
 for(const auto& p:a.group)for(const auto& q:h.group){
  Rows V{};
  for(int i=0;i<8;i++)for(B z=M[i];z;)V[p[i]]|=bit(q[take(z)]);
  if(V<M)return false;
 }
 return true;
}
void complete(const Arm& a,const Extra& h,const Rows& M){
 ++local.column;++totals.column;
 if(totals.column>(pilot?2000:582785))fail("complete column representative");
 const bool good=canon(a,h,M);
 const bool auditCanonical=pilot||totals.column%6017==1;
 if(auditCanonical)assert(good==bruteCanon(a,h,M));
 if(!good)return;
 ++local.rooted;++totals.rooted;
 if(totals.rooted>(pilot?128:43747))fail("rooted representative");
 const Graph g=graph(a,h,M);
 const auto ss=squares(g);
 const bool triangular=triangle(g);
 assert(triangular==!literalCycles(g,3).empty());
 if(triangular)++local.triangle;
 else {
  const bool iso=all_of(ss.begin(),ss.end(),[&](const Cycle& q){return isolated(g,q);});
  validateLabels(g,a,h,M);
  assert(iso==!literalConflicts(g));
  ++local.oracles;
  if(!iso)++local.notIsolated;
  else if(badCut(g))++local.cut;
  else {
   ++local.survive;++totals.survive;
   fold(air);fold(h.m);for(B x:M)fold(x);
   cout<<"seed "<<totals.survive-1<<" blocks "<<names[air]<<" extra "<<h.m
       <<" squares "<<ss.size()<<" :";
   for(int i=0;i<22;i++)for(B q=g[i]&~(bit(i+1)-1);q;)cout<<" "<<i<<"-"<<take(q);
   cout<<'\n';
  }
 }
 if(pilot&&totals.rooted==128)limit=true;
}
struct Generator{
 const Arm& a;
 const Extra& h;
 array<array<int8_t,4096>,9> memo{};
 Rows row{};
 Generator(const Arm&A,const Extra&H):a(A),h(H){for(auto& z:memo)z.fill(-1);}
 B positive(int x)const{
  B R=0;for(int j=0;j<6;j++)if((x>>(2*j))&3)R|=bit(j);
  return R;
 }
 bool can(int i,int left){
  auto& m=memo[i][left];
  if(m>=0)return m;
  if(i==8){m=!left;return m;}
  const B P=positive(left);
  for(B s:rowChoices[a.demand[i]])if(!(s&~P)&&can(i+1,left-decPacked[s])){m=1;return true;}
  m=0;return false;
 }
 void visit(int i,int left,W subgroup){
  if(limit)return;
  if(++totals.nodes>(pilot?20000:5'245'065))fail("prefix node");
  ++local.nodes;
  if(totals.nodes%4096==1&&chrono::steady_clock::now()-startTime>=chrono::seconds(pilot?6:30))
   fail("wall time");
  if(i==8){assert(!left);complete(a,h,row);return;}
  const B P=positive(left);
  for(B s:rowChoices[a.demand[i]]){
   if(limit)return;
   if(++totals.extensions>(pilot?160000:78'675'975))fail("raw row option");
   ++local.extensions;
   if((s&~P)||!can(i+1,left-decPacked[s]))continue;
   bool small=true;W next=0;
   for(W q=subgroup;q;q&=q-1){
    const int z=countr_zero(q);const B val=h.maps[z][s];
    if(val<s){small=false;break;}
    if(val==s)next|=W(1)<<z;
   }
   if(!small)continue;
   assert(next);
   row[i]=s;visit(i+1,left-decPacked[s],next);
  }
 }
 void run(){
  int packed=0;
  for(int j=0;j<6;j++)packed|=h.demand[j]<<(2*j);
  if(can(0,packed))visit(0,packed,(W(1)<<h.maps.size())-1);
 }
};
int main(int argc,char**argv){
 assert(argc==2);
 const string mode=argv[1];
 assert(mode=="--tt-pilot"||mode=="--complete");
 pilot=mode=="--tt-pilot";
 init();
 for(air=pilot?9:0;air<10;air++){
  local={};
  const auto& a=arms[air];
  for(const auto& h:extra[a.e.size()+1]){
   if(limit)break;
   Generator(a,h).run();
  }
  assert(local.rooted==local.triangle+local.notIsolated+local.cut+local.survive);
  if(!pilot){
   constexpr array<int,10> tr{379,4294,1820,1498,6043,2829,2481,186,331,160};
   constexpr array<int,10> cf{923,4968,1631,1815,5000,2450,2996,279,609,312};
   constexpr array<int,10> cu{0,0,0,0,0,0,0,1,0,0};
   constexpr array<int,10> su{50,543,207,47,1135,600,52,101,6,1};
   assert(local.column==uint64_t(columnTotals[air])&&local.rooted==uint64_t(orbitTotals[air]));
   assert(local.triangle==uint64_t(tr[air])&&local.notIsolated==uint64_t(cf[air]));
   assert(local.cut==uint64_t(cu[air])&&local.survive==uint64_t(su[air]));
   assert(local.oracles==local.rooted-local.triangle);
  }
  cout<<"class "<<names[air]<<" prefix nodes "<<local.nodes<<" row options "<<local.extensions
      <<" col "<<local.column<<" root "<<local.rooted<<" triangle "<<local.triangle
      <<" square-conflict "<<local.notIsolated<<" cut "<<local.cut
      <<" surviving "<<local.survive<<" literal audits "<<local.oracles<<'\n';
 }
 if(pilot){
  assert(limit&&totals.rooted==128&&totals.column==553&&totals.nodes==1664&&totals.extensions==6716);
  assert(local.triangle==30&&local.notIsolated==97&&local.cut==0&&local.survive==1&&local.oracles==98);
  assert(fingerprint==0x0ef60a4cc2f30ecf5ULL);
 }
 else {
  assert(!limit&&totals.column==582785&&totals.rooted==43747&&totals.survive==2742);
  assert(totals.nodes==1537567&&totals.extensions==10054031&&fingerprint==0xaf3437cab2ca59f6ULL);
 }
 cout<<"scope "<<(pilot?"TT prefix only, cap hit":"complete rooted structural template")
     <<" prefix nodes "<<totals.nodes<<" row options "<<totals.extensions<<" col "<<totals.column
     <<" root "<<totals.rooted<<" surviving rooted "<<totals.survive<<" digest "<<hex<<fingerprint<<dec<<'\n';
}
