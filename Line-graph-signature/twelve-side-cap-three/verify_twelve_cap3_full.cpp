#ifdef NDEBUG
#error "the exact twelve-side cap-three continuation requires assertions"
#endif
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <sstream>
#include <string>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int u){return B(1)<<u;}
int take(B& b){assert(b);int z=countr_zero(b);b&=b-1;return z;}
struct Seed{int id,source,edge,a,b;array<E,17> internal;};
struct Graph{int n;vector<E> edges;};
using Profile=array<array<int,8>,4>;
constexpr int SUBSETS=1<<17;
constexpr uint64_t FNV=0xcbf29ce484222325ULL;
const auto started=chrono::steady_clock::now();
void guard(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(38)){
  cerr<<"deadline hit; coverage incomplete\n";exit(2);
 }
}
void fold(uint64_t& out,uint64_t v){for(int t=0;t<8;t++){out^=v&255;out*=0x100000001b3ULL;v>>=8;}}
Profile emptyProfile(){Profile P;for(auto& row:P)row.fill(-1);return P;}
array<B,17> adjacency(const Graph& g){
 assert(2<=g.n&&g.n<=17);
 array<B,17> adj{};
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
 array<B,17> adj;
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
 array<B,17> adj;
 Profile P=emptyProfile();
 explicit Audit(const Graph& G):g(G),adj(adjacency(G)){assert(++serial);}
 void audit(B used){
  const unsigned loc=used&3u;
  for(unsigned ext=0;ext<4;ext++)if(!(ext&loc)){
   const B S=used|ext;
   array<int,17> parent{};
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
 assert(popcount(mask)==3&&mask<bit(17)&&s.a!=s.b);
 Graph g{14,{{0,s.a+2},{1,s.b+2}}};
 for(int j=0;j<17;j++){
  auto [a,b]=s.internal[j];a+=2;b+=2;
  if(mask&bit(j)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 assert(g.n==17&&g.edges.size()==22);
 const auto A=adjacency(g);B todo=bit(s.a+2),seen=todo;
 while(todo){auto a=take(todo);B z=A[a]&~seen;seen|=z;todo|=z;}
 assert(seen==bit(17)-1);
 for(int j=0;j<g.n;j++)assert(popcount(A[j])==(j<2?1:j<14?3:2));
 return g;
}
Seed readSeed(const string& line){
 istringstream in(line);
 string label,extra;
 Seed s{};
 assert(in>>label>>s.id>>s.source>>s.edge>>s.a>>s.b);
 assert(label=="root"&&0<=s.id&&s.id<1668);
 assert(0<=s.source&&s.source<365&&0<=s.edge&&s.edge<18&&0<=s.a&&s.a<s.b&&s.b<12);
 array<int,12> deg{};
 deg[s.a]++;deg[s.b]++;
 for(auto& [u,v]:s.internal){
  char sep;
  assert(in>>u>>sep>>v);assert(sep=='-'&&0<=u&&u<v&&v<12);
  deg[u]++;deg[v]++;
 }
 assert(!(in>>extra));
 assert(all_of(deg.begin(),deg.end(),[](int d){return d==3;}));
 return s;
}
constexpr array<int,4> excluded{0,417,834,1251};
bool skip(int id){return find(excluded.begin(),excluded.end(),id)!=excluded.end();}
vector<int> retained(){
 vector<int> R;
 for(int i=0;i<1668;i++)if(!skip(i))R.push_back(i);
 assert(R.size()==1664);
 return R;
}
int main(int argc,char**argv){
 assert(argc==2);
 const string arg=argv[1];
 size_t end=0;
 const int b=stoi(arg,&end);
 assert(end==arg.size()&&0<=b&&b<416);
 const auto R=retained();
 const int lo=1664*b/416,hi=1664*(b+1)/416,len=hi-lo;
 assert(len==4&&680*len==2720);
 const auto G7=path(7);
 const auto Q=Fast(G7).run();
 assert(Q==Audit(G7).runDFS()&&Q==Audit(G7).runPerfect());
 cout<<"block "<<b<<" retained-slice "<<lo<<' '<<hi<<'\n';
 for(int e=0;e<4;e++){cout<<"q7 path external "<<e;for(auto a:Q[e])cout<<' '<<a;cout<<'\n';}
 string line;
 uint64_t H=FNV;
 int total=0,audits=0,lowest=99;
 for(int a=lo;a<hi;a++){
  assert(getline(cin,line));
  const auto s=readSeed(line);
  assert(!skip(s.id)&&s.id==R.at(a));
  uint64_t h=FNV;
  fold(h,s.id);fold(h,s.source);fold(h,s.edge);fold(h,s.a);fold(h,s.b);
  for(auto [u,v]:s.internal){fold(h,u);fold(h,v);}
  int t=0,pick=0,low=99;
  for(B mask=bit(3)-1;mask<bit(17);){
   if((t&31)==0)guard();
   const auto g=decorate(s,mask);
   const auto P=Fast(g).run(),A=Audit(g).runDFS();
   assert(P==A);
   if(t==0||t==340||t==679){assert(P==Audit(g).runPerfect());pick++;}
   const auto z=delta(Q,P);
   assert(z.d==independentDelta(Q,A));
   if(z.d<1){
    cout<<"first unsuccessful profile root "<<s.id<<" seed "<<s.source<<" completion-link "<<s.edge<<" mask "<<mask<<" marked-links";
    for(B x=mask;x;){auto [u,v]=s.internal[take(x)];cout<<' '<<u<<'-'<<v;}
    cout<<" q7 external "<<z.ext<<" state "<<z.state<<" threshold "<<z.qvalue+1<<" best "<<z.candidate<<'\n';
    cout<<"literal edges";for(auto [u,v]:g.edges)cout<<' '<<u<<'-'<<v;cout<<'\n';
    for(int e=0;e<4;e++){cout<<"target "<<e;for(auto v:P[e])cout<<' '<<v;cout<<'\n';}
    return 3;
   }
   fold(h,mask);fold(h,z.d+16);
   for(auto row:P)for(auto v:row)fold(h,uint64_t(v+1));
   low=min(low,z.d);assert(++t<=680&&++total<=680*len);
   const B small=mask&-mask,next=mask+small;
   mask=next|(((mask^next)>>2)/small);
  }
  assert(t==680&&pick==3&&low>=1);
  audits+=pick;lowest=min(lowest,low);fold(H,h);
  cout<<"root "<<s.id<<" seed "<<s.source<<" completion-link "<<s.edge<<" exact3 "<<t<<" pass "<<t<<" min-gain "<<low
      <<" full-DSU "<<t<<" endpoint-perfect "<<pick<<" fold "<<hex<<setw(16)<<setfill('0')<<h<<dec<<'\n';
 }
 assert(!getline(cin,line));
 assert(total==680*len&&audits==3*len&&lowest>=1);
 cout<<"q7-only block "<<b<<" roots "<<len<<" masks "<<total<<" pass "<<total<<" min-gain "<<lowest
     <<" full-DSU "<<total<<" endpoint-perfect "<<audits<<" fold "<<hex<<setw(16)<<setfill('0')<<H<<dec<<'\n';
}
