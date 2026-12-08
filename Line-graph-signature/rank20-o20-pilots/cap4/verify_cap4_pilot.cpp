#ifdef NDEBUG
#error "the cap-four profile proof requires assertions"
#endif
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int u){return B(1)<<u;}
int take(B& b){assert(b);int z=countr_zero(b);b&=b-1;return z;}
struct Seed{int id,source,edge,a,b;array<E,14> internal;};
#include "pilot-seeds.hpp"
struct Graph{int n;vector<E> edges;};
using Profile=array<array<int,8>,4>;
constexpr int SUBSETS=1<<16;
constexpr uint64_t FNV=0xcbf29ce484222325ULL;
const auto started=chrono::steady_clock::now();
void guard(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(38)){
  cerr<<"deadline hit; coverage incomplete\n";exit(2);
 }
}
void fold(uint64_t& out,uint64_t v){for(int t=0;t<8;t++){out^=v&255;out*=0x100000001b3ULL;v>>=8;}}
Profile emptyProfile(){Profile P;for(auto& row:P)row.fill(-1);return P;}
array<B,16> adjacency(const Graph& g){
 assert(2<=g.n&&g.n<=16);
 array<B,16> adj{};
 for(auto [a,b]:g.edges){
  assert(a!=b&&0<=a&&a<g.n&&0<=b&&b<g.n&&!(adj[a]&bit(b)));
  adj[a]|=bit(b);adj[b]|=bit(a);
 }
 assert(popcount(adj[0])==1&&popcount(adj[1])==1&&!(adj[0]&bit(1)));
 return adj;
}
struct Fast {
 static inline array<unsigned,SUBSETS> stamp{};
 static inline unsigned serial=0;
 array<B,16> adj;
 int n;
 Profile P=emptyProfile();
 explicit Fast(const Graph& g):adj(adjacency(g)),n(g.n){assert(++serial);}
 void inspect(B Y) {
  if(stamp[Y]==serial)return;
  stamp[Y]=serial;
  B left=Y;
  const int size=popcount(Y)/2,loc=Y&3u;
  int components=0,edges2=0;
  int portComponent[2]={-1,-2};
  while(left){
   B next=bit(take(left)),comp=next;
   while(next){
    int a=take(next);
    edges2+=popcount(adj[a]&Y);
    B hit=adj[a]&left;
    next|=hit;comp|=hit;left^=hit;
   }
   for(int p=0;p<2;p++)if(comp&adj[p])portComponent[p]=components;
   components++;
  }
  if(edges2!=2*(popcount(Y)-components))return;
  for(int X=0;X<4;X++)if(!(loc&X)){
   bool conn=(loc|X)==3&&portComponent[0]>=0&&portComponent[0]==portComponent[1];
   P[X][2*loc+conn]=max(P[X][2*loc+conn],size);
  }
 }
 void dfs(B free,B used){
  if(!free){inspect(used);return;}
  const int a=take(free);
  dfs(free,used);
  for(B z=free&adj[a];z;){auto b=bit(take(z));dfs(free^b,used|bit(a)|b);}
 }
 Profile run(){dfs(bit(n)-1,0);return P;}
};
struct Audit {
 static inline array<unsigned,SUBSETS> stamp{};
 static inline unsigned serial=0;
 const Graph& g;
 array<B,16> adj;
 Profile P=emptyProfile();
 explicit Audit(const Graph& G):g(G),adj(adjacency(G)){assert(++serial);}
 void audit(B used){
  const unsigned loc=used&3u;
  for(unsigned ext=0;ext<4;ext++)if(!(ext&loc)){
   const B S=used|ext;
   array<int,16> parent{};
   iota(parent.begin(),parent.end(),0);
   auto find=[&](int x){while(x!=parent[x])x=parent[x];return x;};
   bool ok=true;
   for(auto [a,b]:g.edges)if((S&bit(a))&&(S&bit(b))){
    a=find(a);b=find(b);
    if(a==b){ok=false;break;}
    parent[a]=b;
   }
   if(ok){
    const bool conn=(S&3u)==3u&&find(0)==find(1);
    auto& val=P[ext][2*loc+conn];
    val=max(val,popcount(used)/2);
   }
  }
 }
 void matchingDfs(B free,B used){
  if(free){
   int u=bit_width(free)-1;free^=bit(u);
   matchingDfs(free,used);
   for(int v=g.n-1;v>=0;v--)if((free&adj[u])&bit(v))
    matchingDfs(free^bit(v),used|bit(u)|bit(v));
  }else if(stamp[used]!=serial){stamp[used]=serial;audit(used);}
 }
 Profile runDFS(){matchingDfs(bit(g.n)-1,0);return P;}
 Profile runPerfect(){
  // Independent endpoint-catalogue path: exact perfect-matching recurrence
  // on each subset; then literal-edge DSU with ports reinserted individually.
  array<int8_t,SUBSETS> has{};
  has.fill(-1);has[0]=1;
  auto perfect=[&](auto&&self,B S)->bool{
   auto& out=has[S];if(out!=-1)return out!=0;
   if(popcount(S)%2){out=0;return false;}
   const int a=bit_width(S)-1;B rest=S^bit(a);
   for(B b=adj[a]&rest;b;){const int v=take(b);if(self(self,rest^bit(v))){out=1;return true;}}
   out=0;return false;
  };
  for(B s=0;s<bit(g.n);s++)if(perfect(perfect,s))audit(s);
  return P;
 }
};
struct Difference{int d,ext,state,qvalue,candidate;};
Difference delta(const Profile& base,const Profile& target){
 Difference z{99,-1,-1,-1,-1};
 for(int ext=0;ext<4;ext++)for(int k=0;k<8;k++)if(base[ext][k]>=0){
  int val=-1;
  for(int t=0;t<8;t++)if(!(t&~k))val=max(val,target[ext][t]);
  assert(val>=0); // empty local matching is always available for these ports
  if(val-base[ext][k]<z.d)z={val-base[ext][k],ext,k,base[ext][k],val};
 }
 assert(z.ext>=0);return z;
}
int independentDelta(const Profile& p,const Profile& t){
 auto d=99;
 for(int ext=0;ext<4;ext++)for(int L=0;L<4;L++)for(int C=0;C<2;C++){
  int old=p[ext][2*L+C];if(old<0)continue;
  int hi=-1;
  for(int A=0;A<4;A++)for(int B0=0;B0<=C;B0++){
   bool covers=true;
   for(int port=0;port<2;port++)if((A>>port&1)&&!(L>>port&1))covers=false;
   if(covers)hi=max(hi,t[ext][2*A+B0]);
  }
  d=min(d,hi-old);
 }
 return d;
}
Graph path(int q){
 Graph g{q+2,{}};int u=0;
 for(int j=0;j<q;j++){g.edges.emplace_back(u,j+2);u=j+2;}
 g.edges.emplace_back(u,1);return g;
}
Graph decorate(const Seed& s,B mask){
 assert(popcount(mask)==4&&mask<bit(14)&&s.a!=s.b);
 Graph g{12,{{0,s.a+2},{1,s.b+2}}};
 for(int j=0;j<14;j++){
  auto [a,b]=s.internal[j];a+=2;b+=2;
  if(mask&bit(j)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 assert(g.n==16&&g.edges.size()==20);
 const auto A=adjacency(g);B todo=bit(s.a+2),seen=todo;
 while(todo){auto a=take(todo);B z=A[a]&~seen;seen|=z;todo|=z;}
 assert(seen==bit(16)-1);
 for(int j=0;j<g.n;j++)assert(popcount(A[j])==(j<2?1:j<12?3:2));
 return g;
}
int main(int argc,char**){
 assert(argc==1);
 const auto G7=path(7),G8=path(8);
 const auto P7=Fast(G7).run(),P8=Fast(G8).run();
 assert(P7==Audit(G7).runDFS()&&P7==Audit(G7).runPerfect());
 assert(P8==Audit(G8).runDFS()&&P8==Audit(G8).runPerfect());
 assert(delta(P7,P8).d>=0);
 uint64_t checksum=FNV;
 int total=0,d7=0,d8=0,fail=0,audited=0;bool printed=false;
 int lower7=99,lower8=99;
 auto exportP=[](int q,const Profile&P){
  for(int e=0;e<4;e++){cout<<"path "<<q<<" external "<<e;for(auto a:P[e])cout<<' '<<a;cout<<'\n';}
 };
 exportP(7,P7);exportP(8,P8);
 constexpr array<uint64_t,8> expectedFolds{
  0x5ce809e87cbad1c5ULL,0xb1b34bc0b9577ef9ULL,0xe24aa2100693e028ULL,0x3dbd14473aedb57aULL,
  0x4b044c1abe0931d4ULL,0xb410a8bbbf37ad55ULL,0x8d82ba77b5d6065dULL,0x112274c31a59cdf1ULL};
 int pick=0;
 for(const auto& s:pinnedSeeds){
  assert(s.id==306*pick/8);pick++;
  int t=0,n7=0,n8=0,nf=0,nIndependent=0,m7=99,m8=99;
  uint64_t h=FNV;
  fold(h,s.id);fold(h,s.source);fold(h,s.edge);fold(h,s.a);fold(h,s.b);
  for(B mask=bit(4)-1;mask<bit(14);){
   if((t&31)==0)guard();
   const auto g=decorate(s,mask);
   const auto tP=Fast(g).run(),aP=Audit(g).runDFS();
   assert(tP==aP);
   if(t==0||t==500||t==1000){
    assert(tP==Audit(g).runPerfect());nIndependent++;
   }
   auto z7=delta(P7,tP),z8=delta(P8,tP);
   assert(z7.d==independentDelta(P7,aP)&&z8.d==independentDelta(P8,aP));
   assert(z8.d<=z7.d);
   for(auto row:tP)for(auto v:row)fold(h,uint64_t(v+1));
   fold(h,mask);fold(h,z7.d+16);fold(h,z8.d+16);
   m7=min(m7,z7.d);m8=min(m8,z8.d);
   n7+=z7.d>=1;n8+=z8.d>=1;
   if(z7.d<1){
    ++nf;
    if(!printed){
     printed=true;
     cout<<"first-unsuccessful-profile root "<<s.id<<" seed "<<s.source<<" completion-link "<<s.edge<<" mask "<<mask
         <<" marked-edges";
     for(B a=mask;a;){const auto[u,v]=s.internal[take(a)];cout<<' '<<u<<'-'<<v;}
     cout<<" q7-pair "<<z7.ext<<','<<z7.state<<" needed "<<z7.qvalue+1<<" best "<<z7.candidate
         <<" q8-pair "<<z8.ext<<','<<z8.state<<" needed "<<z8.qvalue+1<<" best "<<z8.candidate<<'\n';
    }
   }
   assert(++t<=1001&&++total<=8008);
   const B small=mask&-mask, next=mask+small;mask=next|(((mask^next)>>2)/small);
  }
  assert(t==1001&&nIndependent==3&&n7+nf==t);
  assert(n7==1001&&n8==(s.id==0?994:1001)&&nf==0&&m7==(s.id==38?2:1)&&m8==(s.id==0?0:1));
  assert(h==expectedFolds.at(pick-1));
  cout<<"root "<<s.id<<" seed "<<s.source<<" completion-link "<<s.edge<<" masks "<<t<<" q7 "<<n7<<" q8 "<<n8
      <<" fail "<<nf<<" min-gain "<<m7<<' '<<m8<<" full-DSU "<<t<<" perfect-endpoint "<<nIndependent<<" fold "<<hex<<h<<dec<<'\n';
  lower7=min(lower7,m7);lower8=min(lower8,m8);fold(checksum,h);d7+=n7;d8+=n8;fail+=nf;audited+=nIndependent;
 }
 assert(total==8008&&d7==8008&&d8==8001&&fail==0&&audited==24&&pick==8);
 assert(lower7==1&&lower8==0&&checksum==0x95017a8e06461171ULL);
 cout<<"cap-four pilot 8 rooted occurrences 8008 masks q7 "<<d7<<" q8 "<<d8<<" fail "<<fail
     <<" min-gain "<<lower7<<' '<<lower8<<" full-DSU 8008 perfect-endpoint 24 fold "<<hex<<checksum<<dec<<'\n';
 cout<<"negative means profile non-dominance only; no full seed checked\n";
}
