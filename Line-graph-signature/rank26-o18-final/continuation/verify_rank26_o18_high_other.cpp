#ifdef NDEBUG
#error "keep assertions enabled"
#endif
#include <fstream>
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <cstdlib>
#include <sstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { assert(0<=i&&i<64); return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=18,marks=16,NN=34,NE=27,goal=12;
int PILOT=0;
uint64_t exactNodes=0;
B activeMask=0;
const auto started=chrono::steady_clock::now();
[[noreturn]] void fail(const char* why,B mask) {
 cerr<<why<<" "<<mask<<" (incomplete, not counterexample)\n";
 exit(2);
}
void guard(B mask) {
 if(chrono::steady_clock::now()-started>=chrono::seconds(37))fail("internal deadline",mask);
}
struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,goal> part{};int k=0; };
struct Cube { B p=0,n=0; };
struct Dsu {
 array<int,NN> p;
 Dsu(){iota(p.begin(),p.end(),0);}
 int root(int a){while(p[a]!=a)a=p[a];return a;}
 bool join(int a,int b){
  a=root(a);b=root(b);
  if(a==b)return false;
  p[a]=b;return true;
 }
};
vector<Link> L;
B adj[NN];
bool extend(const Forest& before,Forest& after,const Link& e) {
 if(before.used&e.nodes)return false;
 const B a=adj[e.a]&before.used,b=adj[e.b]&before.used;
 after.used=before.used|e.nodes;
 after.k=0;
 B merged=e.nodes;
 for(int k=0;k<before.k;k++) {
  B p=before.part[k],v=p&a,w=p&b;
  if(v&&w)return false;
  B z=v|w;
  if(z&(z-1))return false;
  if(z)merged|=p;
  else after.part[after.k++]=p;
 }
 after.part[after.k++]=merged;
 return true;
}
using W=uint64_t;
uint64_t fallback=0,attempted=0;
int choose[28][28]{};
struct Cert { W edges=0; Cube cube; int size=0; };
int capacity(Cube c) {
 int w=marks-popcount(c.p),f=NE-popcount(c.p|c.n);
 if(w<0||w>f)return 0;
 return choose[f][w];
}
Cert makeCert(const vector<E>& K,B mask,W chosen,B used) {
 Cube cube;
 for(W z=chosen;z;z&=z-1){
  auto l=L[countr_zero(z)];
  if(l.a>=n||l.b>=n)cube.p|=bit(l.seed);
  else cube.n|=bit(l.seed);
 }
 Dsu uf;
 for(auto l:L)if((used&l.nodes)==l.nodes){
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 // Protect only marked direct edges that would create cycles in the union.
 for(B z=mask&~cube.p;z;){
  int j=take(z);
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))&&!uf.join(a,b))cube.p|=bit(j);
 }
 assert((cube.p&mask)==cube.p&&!(cube.n&mask));
 return {chosen,cube,capacity(cube)};
}
void auditCert(const vector<E>& K,B mask,Cert c) {
 assert(popcount(c.edges)==goal);
 assert(!(c.cube.p&c.cube.n));
 assert((c.cube.p&mask)==c.cube.p&&!(c.cube.n&mask));
 B used=0;
 for(W z=c.edges;z;z&=z-1){
  auto l=L[countr_zero(z)];
  assert(!(used&l.nodes));
  used|=l.nodes;
  if(l.a>=n||l.b>=n)assert(c.cube.p&bit(l.seed));
  else assert(c.cube.n&bit(l.seed));
 }
 assert(popcount(used)==2*goal);
 Dsu uf;
 for(const Link& l:L)if((l.a>=n||l.b>=n)&&(used&l.nodes)==l.nodes){
  assert(c.cube.p&bit(l.seed));
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 for(int j=0;j<int(K.size());j++)if(!(c.cube.p&bit(j))){
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))){
   bool ok=uf.join(a,b);assert(ok);
  }
 }
}
bool exact(const vector<E>& K,B mask,int start,int need,const Forest& F,W e,Cert& answer) {
 ++exactNodes;
 if(exactNodes>2000000)fail("exact node cap; first outstanding mask",mask);
 if((exactNodes&8191)==0)guard(mask);
 if(!need){answer=makeCert(K,mask,e,F.used);return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(K,mask,j+1,need-1,G,e|(W(1)<<j),answer))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
Cert witness(const vector<E>& K,B mark,int greedtries) {
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=n;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==NN&&L.size()==43);
 int perm[48];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t state=0xf81af2b7^uint32_t(mark);
 Cert best;
 for(int r=0;r<greedtries;r++){
  attempted++;
  W used=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;used|=W(1)<<z;
   if(++h==goal){
    Cert C=makeCert(K,mark,used,F.used);
    if(C.size>best.size)best=C;
    break;
   }
  }
  if(best.size>=10000)break;
  for(int j=int(L.size())-1;j>0;j--)swap(perm[j],perm[rnd(state)%(j+1)]);
  if(r%4<=1)directFirst();
 }
 if(!best.size){
  fallback++;
  if(!exact(K,mark,0,goal,Forest{},0,best))return {};
 }
 auditCert(K,mark,best);
 return best;
}
constexpr int lo=6,hi=21;
constexpr B LOW=bit(lo)-1,HIGH=bit(hi)-1;
W lowCube[64][64][7];
vector<W> uncovered(bit(hi));
vector<W> nonempty(bit(hi-6));
uint64_t raw=0,cubes=0,removed=0,wordTouches=0;
void seedMask(B m){
 W z=W(1)<<(m&LOW);
 W& u=uncovered[m>>lo];
 assert(!(u&z));
 if(!u){B h=m>>lo; nonempty[h>>6]|=W(1)<<(h&63);}
 u|=z;raw++; assert(raw<=13037895);
 if((raw&65535)==0)guard(m);
}
void colors(B a,B c,int need){
 if(!need){seedMask(c);return;}
 while(popcount(a)>=need){
  int j=take(a);
  colors(a,c|bit(j),need-1);
 }
}
uint64_t removeCube(Cube c){
 const B p=c.p>>lo,no=c.n>>lo;
 const W* pat=lowCube[c.p&LOW][c.n&LOW];
 uint64_t cnt=0;
 int need=marks-popcount(p);
 auto descend=[&](auto&& self,B a,B m,int k,W pattern)->void {
  if(!k){
   wordTouches++;
   if(wordTouches>350000000ULL)fail("projection word-touch cap; first outstanding mask",activeMask);
   if((wordTouches&65535)==0)guard(activeMask);
   W& w=uncovered[m];
   if(w){
    cnt+=popcount(w&pattern);
    w&=~pattern;
    if(!w)nonempty[m>>6]&=~(W(1)<<(m&63));
   }
   return;
  }
  for(;popcount(a)>=k;){
   int h=take(a);
   self(self,a,m|bit(h),k-1,pattern);
  }
 };
 B avail=HIGH&~(p|no);
 int exactCapacity=0;
 for(int k=0;k<=6;k++)if(pat[k]&&need>=k&&need-k<=popcount(avail)){
  exactCapacity+=popcount(pat[k])*choose[popcount(avail)][need-k];
  descend(descend,avail,p,need-k,pat[k]);
 }
 assert(exactCapacity==capacity(c));
 return cnt;
}
vector<E> seed(const char *path){
 ifstream in(path);assert(in);
 string key,ln;
 int id,g;
 assert(getline(in,ln)&&!getline(in,key));
 istringstream line(ln);
 assert(line>>key>>id>>g&&key=="SEED"&&id==PILOT&&g==6);
 vector<E> K;
 array<int,n> deg{};
 int girth=99;
 for(int j=0;j<NE;j++){
  string s;assert(line>>s);size_t point=s.find('-');
  assert(point>0&&point+1<s.size());
  auto a=stoi(s.substr(0,point)),b=stoi(s.substr(point+1));
  assert(0<=a&&a<b&&b<n);
  assert(j==0||K.back()<(E{a,b}));
  K.emplace_back(a,b);deg[a]++;deg[b]++;
 }
 assert(!(line>>key)&&all_of(deg.begin(),deg.end(),[](int a){return a==3;}));
 for(int i=0;i<NE;i++){
  array<int,n> dist;dist.fill(-1);
  auto [u,v]=K[i];
  array<int,n> queue{};
  queue[0]=u;dist[u]=0;
  int h=0,t=1;
  while(h<t){
   int a=queue[h++];
   for(int j=0;j<NE;j++)if(j!=i){
    auto [x,y]=K[j];
    if(y==a)swap(x,y);
    if(x==a&&dist[y]<0){dist[y]=dist[a]+1;queue[t++]=y;}
   }
  }
  assert(t==n&&dist[v]>=0);
  girth=min(girth,dist[v]+1);
 }
 assert(girth==6);
 return K;
}
int main(int argc,char** argv){
 assert(argc==4);
 PILOT=stoi(argv[3]);assert(451<=PILOT&&PILOT<=454);
 const auto K=seed(argv[1]);
 ofstream certs(argv[2]);assert(certs);
 for(int i=0;i<=NE;i++){
  choose[i][0]=choose[i][i]=1;
  for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 assert(choose[NE][marks]==13037895);
 for(B p=0;p<=LOW;p++)for(B no=0;no<=LOW;no++)if(!(p&no))
  for(B m=0;m<=LOW;m++)if((m&p)==p&&!(m&no))
   lowCube[p][no][popcount(m)]|=W(1)<<m;
 certs<<"seed "<<PILOT;
 for(auto [a,b]:K)certs<<" "<<a<<"-"<<b;
 certs<<'\n';
 colors(bit(NE)-1,0,marks);
 assert(raw==13037895);
 B prev=0;
 for(B w=0;w<bit(hi-6);w++)while(nonempty[w]){
   B h=(w<<6)|countr_zero(nonempty[w]);
   assert(uncovered[h]);
   B cand=(h<<lo)|countr_zero(uncovered[h]);
   assert(cand>prev);
   prev=activeMask=cand;
   if(cubes>=260000)fail("cube cap; first outstanding mask",cand);
   if((cubes&127)==0)guard(cand);
   Cert x=witness(K,cand,12);
   if(!x.size) fail("witness unavailable at mask",cand);
   uint64_t ct=removeCube(x.cube);
   assert(ct>0&&!(uncovered[h]&(W(1)<<(cand&LOW))));
   certs<<"cube "<<cand<<" "<<x.cube.p<<" "<<x.cube.n<<" "<<ct;
   for(W z=x.edges;z;z&=z-1){
    const Link l=L[countr_zero(z)];
    certs<<" "<<l.a<<"-"<<l.b;
   }
   certs<<'\n';
   assert(certs);
   removed+=ct;cubes++;assert(removed<=raw);
 }
 assert(raw==removed&&all_of(uncovered.begin(),uncovered.end(),[](W w){return !w;}));
 cout<<"O18 girth6 pilot id="<<PILOT<<" marks="<<marks<<" target="<<goal
     <<" raw="<<raw<<" covered="<<removed<<" cubes="<<cubes<<" word-touches="<<wordTouches
     <<" greedy-attempts="<<attempted<<" fallbacks="<<fallback<<" exact-nodes="<<exactNodes<<'\n';
}
