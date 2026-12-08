#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr int N=22,M=33,K=6,SEEDS=2504,PILOT=48;
constexpr B vertices=bit(N)-1,links=bit(M)-1;
constexpr int fixedWeightMasks=1107568;
constexpr uint64_t dpCap=2'000'000,pilotMaskCap=4'000'000;
const auto start=chrono::steady_clock::now();
uint64_t calls=0,pilotCalls=0;
array<array<int,K+1>,M+1> choose{};
array<B,M> conflict{};
array<bool,4096> hexRule{},hexExtend{};
unordered_map<B,uint64_t> memo;
using Graph=array<B,N>;
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(20)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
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
 assert(choose[M][K]==fixedWeightMasks);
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
  if(popcount(B(inside))>=4){hexExtend[i]=true;continue;}
  for(int ss=spoke;;ss=(ss-1)&spoke){
   if(hexRule[inside|(ss<<6)]){hexExtend[i]=true;break;}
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
bool hexCovered(B mask,const vector<Ring>& H){
 for(const auto& h:H)if(h.clean){
  int q=0;
  for(int i=0;i<6;i++){
   if(mask&bit(h.in[i]))q|=1<<i;
   if(mask&bit(h.out[i]))q|=1<<(i+6);
  }
  if(hexExtend[q])return true;
 }
 return false;
}
pair<uint64_t,uint64_t> hexPilot(B allowed,const vector<Ring>& H){
 uint64_t visited=0,eligible=0;
 auto rec=[&](auto&&self,B q,B mask,int needs)->void{
  if(!needs){
   ++visited;
   if(++pilotCalls>pilotMaskCap){cerr<<"hex pilot mask cap; incomplete"<<endl;exit(2);}
   if(pilotCalls%65536==1)deadline();
   eligible+=!hexCovered(mask,H);return;
  }
  while(popcount(q)>=needs){
   int v=take(q);self(self,q&~conflict[v],mask|bit(v),needs-1);
  }
 };
 rec(rec,allowed,0,K);
 return {visited,eligible};
}
pair<uint64_t,uint64_t> directAudit(B allowed,const vector<Ring>& H){
 uint64_t both=0,a=0;
 B q=63;
 while(q<bit(M)){
  bool OK=!(q&~allowed);
  for(B z=q;OK&&z;){const int i=take(z);if(conflict[i]&z)OK=false;}
  if(OK){++a;both+=!hexCovered(q,H);}
  B l=q&(-q),r=q+l;q=r|(((q^r)>>2)/l);
 }
 return {a,both};
}
int main(int argc,char**argv){
 assert(argc==2);
 init();
 ifstream in(argv[1]);assert(in);
 int read=0,nSq=0,nP=0,nPc=0,nH=0,nHc=0,pilot=0;
 int activeSq=0,activeP=0,pilotActiveP=0,pilotActiveH=0;
 uint64_t totalSq=0,totalP=0,ps=0,pp=0,ph=0,maxP=0,paudit=0;
 for(string line;getline(in,line);){
  if(line.rfind("type ",0)!=0)continue;
  const auto colon=line.find(':');
  assert(colon!=string::npos);
  const int id=stoi(line.substr(5));
  assert(id==read++&&id<SEEDS);
  istringstream row(line.substr(colon+1));
  Graph G{};
  array<array<int,N>,N> edge{};
  int n=0;
  for(string e;row>>e;){
   const auto q=e.find('-');assert(q!=string::npos);
   int u=stoi(e.substr(0,q)),v=stoi(e.substr(q+1));
   assert(0<=u&&u<v&&v<N&&!(G[u]&bit(v)));
   G[u]|=bit(v);G[v]|=bit(u);edge[u][v]=edge[v][u]=n++;
  }
  assert(n==M);
  for(B x:G)assert(popcount(x)==3);
  const auto S=rings(G,edge,4),P=rings(G,edge,5),H=rings(G,edge,6);
  B allowed=links;
  conflict.fill(0);
  assert(!S.empty());
  nSq+=S.size();nP+=P.size();nH+=H.size();
  for(const auto& s:S){
   assert(s.clean&&s.chordless);
   for(auto e:s.in)allowed&=~bit(e);
   for(int i:{0,1})addConflict(s.out[i],s.out[i+2]);
  }
  memo.clear();auto A=count(allowed,K);
  activeSq+=A!=0;totalSq+=A;
  for(const auto& p:P)if(p.clean){
   assert(p.chordless);
   ++nPc;
   for(int i=0;i<5;i++){
    for(int j=i+1;j<5;j++)addConflict(p.in[i],p.in[j]);
    for(int off:{0,1,3})addConflict(p.in[i],p.out[(i+off)%5]);
   }
  }
  for(const auto& h:H)nHc+=h.clean;
  memo.clear();auto Bp=count(allowed,K);
  activeP+=Bp!=0;totalP+=Bp;maxP=max(maxP,Bp);
  if(pilot<PILOT&&id==pilot*SEEDS/PILOT){
   ++pilot;ps+=A;pp+=Bp;pilotActiveP+=Bp!=0;
   const auto [visited,C]=hexPilot(allowed,H);
   assert(visited==Bp);
   ph+=C;pilotActiveH+=C!=0;
   if(pilot==1||pilot==PILOT){
    assert((directAudit(allowed,H)==pair<uint64_t,uint64_t>(Bp,C)));
    paudit+=fixedWeightMasks;
   }
   cout<<"pilot type "<<id<<" square "<<A<<" pentagon "<<Bp<<" clean-hex "<<C<<'\n';
  }
 }
 assert(read==SEEDS&&pilot==PILOT);
 assert(nSq==2853&&nP==7389&&nPc==7389&&nH==11096&&nHc==9879);
 assert(totalSq==1011920865ULL&&totalP==153500894&&maxP==440220&&calls==1482561);
 assert(activeSq==2504&&activeP==2504&&pilotActiveP==48&&pilotActiveH==48);
 assert(ps==19505152&&pp==2897121&&ph==188688&&paudit==2215136&&pilotCalls==pp);
 cout<<"global unrooted "<<read<<" raw "<<uint64_t(read)*fixedWeightMasks
     <<" squares "<<nSq<<" pentagons "<<nP<<" clean pentagons "<<nPc<<" hexagons "<<nH<<" clean hexagons "<<nHc<<'\n';
 cout<<"square masks "<<totalSq<<" active "<<activeSq<<" pentagon masks "<<totalP
     <<" active "<<activeP<<" max admitted per seed "<<maxP<<" DP states "<<calls<<'\n';
 cout<<"fixed stride-distributed hex pilot seeds "<<pilot<<" square "<<ps<<" pentagon "<<pp
     <<" admitted "<<ph<<" active at pentagon "<<pilotActiveP<<" active at hex "<<pilotActiveH
     <<" direct raw mask audits "<<paudit<<'\n';
}
