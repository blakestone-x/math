#ifdef NDEBUG
#error "the heavy eight-side profile proof requires assertions"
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
struct Seed{int id,source,edge,a,b;array<E,11> internal;};
struct Graph{int n;vector<E> edges;};
using Profile=array<array<int,8>,4>;
constexpr int SUBSETS=1<<21;
constexpr uint64_t FNV=0xcbf29ce484222325ULL;
const auto started=chrono::steady_clock::now();
void guard(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(38)){
  cerr<<"deadline hit; coverage incomplete\n";exit(2);
 }
}
void fold(uint64_t& out,uint64_t v){for(int t=0;t<8;t++){out^=v&255;out*=0x100000001b3ULL;v>>=8;}}
Profile emptyProfile(){Profile P;for(auto& row:P)row.fill(-1);return P;}
array<B,21> adjacency(const Graph& g){
 assert(2<=g.n&&g.n<=21);
 array<B,21> adj{};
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
 array<B,21> adj;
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
 array<B,21> adj;
 Profile P=emptyProfile();
 explicit Audit(const Graph& G):g(G),adj(adjacency(G)){assert(++serial);}
 void audit(B used){
  const unsigned loc=used&3u;
  for(unsigned ext=0;ext<4;ext++)if(!(ext&loc)){
   const B S=used|ext;
   array<int,21> parent{};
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
Graph decorate(const Seed& s,B mask,int w){
 assert((w==10||w==11)&&popcount(mask)==w&&mask<bit(11)&&s.a!=s.b);
 Graph g{10,{{0,s.a+2},{1,s.b+2}}};
 for(int j=0;j<11;j++){
  auto [a,b]=s.internal[j];a+=2;b+=2;
  if(mask&bit(j)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 assert(g.n==10+w&&g.edges.size()==size_t(13+w));
 const auto A=adjacency(g);B todo=bit(s.a+2),seen=todo;
 while(todo){auto a=take(todo);B z=A[a]&~seen;seen|=z;todo|=z;}
 assert(seen==bit(g.n)-1);
 for(int j=0;j<g.n;j++)assert(popcount(A[j])==(j<2?1:j<10?3:2));
 return g;
}
Seed readSeed(const string& line){
 istringstream in(line);
 string label,extra;
 Seed s{};
 assert(in>>label>>s.id>>s.source>>s.edge>>s.a>>s.b);
 assert(label=="root"&&0<=s.id&&s.id<68);
 assert(0<=s.source&&s.source<16&&0<=s.edge&&s.edge<12&&0<=s.a&&s.a<s.b&&s.b<8);
 array<int,8> deg{};
 deg[s.a]++;deg[s.b]++;
 for(auto& [u,v]:s.internal){
  char sep;
  assert(in>>u>>sep>>v);assert(sep=='-'&&0<=u&&u<v&&v<8);
  deg[u]++;deg[v]++;
 }
 assert(!(in>>extra));
 assert(all_of(deg.begin(),deg.end(),[](int d){return d==3;}));
 return s;
}
int main(int argc,char**argv){
 assert(argc==2);
 const string arg=argv[1];
 size_t end=0;const int block=stoi(arg,&end);
 assert(end==arg.size()&&0<=block&&block<17);
 array<Profile,2> bases;
 for(int w=10;w<=11;w++){
  const auto g=path(w+2);
  auto& P=bases[w-10];
  P=Fast(g).run();
  assert(P==Audit(g).runDFS()&&P==Audit(g).runPerfect());
  for(int e=0;e<4;e++){
   cout<<"path "<<w+2<<" exterior "<<e;
   for(auto a:P[e])cout<<' '<<a;
   cout<<'\n';
  }
 }
 uint64_t H=FNV;
 int total=0,full=0,audited=0;
 array<int,2> stats{},passed{},fails{};
 string line;
 for(int root=4*block;root<4*(block+1);root++){
  assert(getline(cin,line));
  const auto s=readSeed(line);assert(s.id==root);
  for(int w=10;w<=11;w++){
   const auto& P=bases[w-10];
   const int expected=w==10?11:1;
   int t=0,bad=0,sample=0,lo=99;
   uint64_t h=FNV;
   fold(h,s.id);fold(h,s.source);fold(h,s.edge);fold(h,s.a);fold(h,s.b);fold(h,w);
   for(auto [u,v]:s.internal){fold(h,u);fold(h,v);}
   for(B mask=bit(w)-1;mask<bit(11);){
    if((t&7)==0)guard();
    const auto g=decorate(s,mask,w);
    const auto T=Fast(g).run(),A=Audit(g).runDFS();
    assert(T==A);++full;
    if(t==0||t==expected/2||t==expected-1){assert(T==Audit(g).runPerfect());++sample;}
    const auto d=delta(P,T);
    assert(d.d==independentDelta(P,A));
    if(d.d<1){
     ++bad;
     if(fails[w-10]==0&&bad==1){
      cout<<"first local failure root "<<s.id<<" seed "<<s.source<<" deletion "<<s.edge<<" marks "<<w<<" mask "<<mask<<" links";
      for(B a=mask;a;){auto [u,v]=s.internal[take(a)];cout<<' '<<u<<'-'<<v;}
      cout<<" q "<<w+2<<" external "<<d.ext<<" state "<<d.state<<" threshold "<<d.qvalue+1<<" best "<<d.candidate<<'\n';
      cout<<"edges";
      for(auto [u,v]:g.edges)cout<<' '<<u<<'-'<<v;
      cout<<'\n';
      for(int e=0;e<4;e++){
       cout<<"target "<<e;
       for(auto a:T[e])cout<<' '<<a;
       cout<<'\n';
      }
     }
    }
    lo=min(lo,d.d);fold(h,mask);fold(h,d.d+16);
    for(auto row:T)for(auto v:row)fold(h,uint64_t(v+1));
    assert(++t<=expected&&++total<=48);
    const B small=mask&-mask,next=mask+small;
    mask=next|(((mask^next)>>2)/small);
   }
   assert(t==expected&&sample==(w==10?3:1)&&((lo>=1)==(bad==0)));
   audited+=sample;stats[w-10]+=t;passed[w-10]+=t-bad;fails[w-10]+=bad;fold(H,h);
   cout<<"root "<<s.id<<" seed "<<s.source<<" deletion "<<s.edge<<" marks "<<w<<" masks "<<t
       <<" pass "<<t-bad<<" fail "<<bad<<" min "<<lo<<" full-DSU "<<t<<" sample-perfect "<<sample
       <<" fold "<<hex<<setw(16)<<setfill('0')<<h<<dec<<'\n';
  }
 }
 assert(!getline(cin,line));
 assert(total==48&&full==48&&audited==16&&stats[0]==44&&stats[1]==4);
 cout<<"block "<<block<<" roots 4 masks "<<total<<" s10 pass "<<passed[0]<<" fail "<<fails[0]<<" s11 pass "<<passed[1]<<" fail "<<fails[1]
     <<" full-DSU "<<full<<" sample-perfect "<<audited<<" fold "<<hex<<setw(16)<<setfill('0')<<H<<dec<<'\n';
}
