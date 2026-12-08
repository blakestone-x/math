#include <fstream>
#include <chrono>
#include <sstream>
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=ORDER, marks=21-n/2, want=10, M=3*n/2, prefixBits=3;
static_assert(ORDER==20||ORDER==22);
int prefix=0, activeMarks=0;
constexpr int varBits=M-prefixBits;
constexpr B VAR=bit(varBits)-1;
const auto start=chrono::steady_clock::now();
void timeCap(){
 if(chrono::steady_clock::now()-start>chrono::seconds(70))
  {cerr<<"Internal wall cap; no proof"<<endl; exit(2);}
}
struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,want> part{};int k=0; };
struct Cube { B p=0,n=0; };
struct Dsu {
 array<int,n+marks> p;
 Dsu(){iota(p.begin(),p.end(),0);}
 int root(int a){while(p[a]!=a)a=p[a];return a;}
 bool join(int a,int b){
  a=root(a);b=root(b);
  if(a==b)return false;
  p[a]=b;return true;
 }
};
vector<Link> L;
B adj[n+marks];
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
int choose[34][34]{};
struct Cert { W edges=0; Cube cube; int size=0; };
int capacity(Cube c) {
 int w=activeMarks-popcount(c.p&VAR),f=varBits-popcount((c.p|c.n)&VAR);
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
 assert(popcount(c.edges)==want);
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
 assert(popcount(used)==2*want);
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
uint64_t exactNodes=0;
bool exact(const vector<E>& K,B mask,int start,int need,const Forest& F,W e,Cert& answer) {
 if(++exactNodes>2000000){cerr<<"Exact node cap; no proof"<<endl; exit(2);}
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
 assert(u==n+marks&&L.size()==3*n/2+marks);
 int perm[48];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t state=0xf81af2b7u^uint32_t(mark)^uint32_t(mark>>32)*0x9e3779b9u;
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
   if(++h==want){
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
  if(!exact(K,mark,0,want,Forest{},0,best))return {};
 }
 auditCert(K,mark,best);
 return best;
}

// Each word represents the 64 possible assignments to the six low links.
// Only high assignments of weight <= marks are possible.  Group by weight and
// use colex/combinadic rank within a group; the LUT only accelerates that rank.
constexpr int lo=6,hi=varBits-lo,lutLo=11,lutHi=hi-lutLo;
constexpr B LOW=bit(lo)-1,HIGH=bit(hi)-1;
W lowCube[64][64][7];
array<int,marks+1> offset{};
array<int,1<<lutLo> lowRank{};
array<array<int,1<<lutHi>,marks+1> highRank{};
vector<B> highAssignments;
vector<W> uncovered;
uint64_t raw=0,cubes=0,removed=0,wordTouches=0,directAudits=0;
int rankPage(B m,int w){
 const B l=m&(bit(lutLo)-1),h=m>>lutLo;
 return offset[w]+lowRank[l]+highRank[popcount(l)][h];
}
int rankDirect(B m){
 int w=popcount(m),r=offset[w],i=0;
 for(B a=m;a;)r+=choose[take(a)][++i];
 return r;
}
void initialize(){
 for(int i=0;i<=3*n/2;i++){
  choose[i][0]=choose[i][i]=1;
  for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 for(int k=1;k<=activeMarks;k++)offset[k]=offset[k-1]+choose[hi][k-1];
 for(B l=0;l<bit(lutLo);l++)if(popcount(l)<=activeMarks){
  int i=0;
  for(B a=l;a;)lowRank[l]+=choose[take(a)][++i];
 }
 for(B h=0;h<bit(lutHi);h++)for(int k=0;k+popcount(h)<=activeMarks;k++){
  int i=k;
  for(B a=h;a;)highRank[k][h]+=choose[lutLo+take(a)][++i];
 }
 for(B p=0;p<=LOW;p++)for(B no=0;no<=LOW;no++)if(!(p&no))
  for(B m=0;m<=LOW;m++)if((m&p)==p&&!(m&no))
   lowCube[p][no][popcount(m)]|=W(1)<<m;
 const size_t pages=offset[activeMarks]+choose[hi][activeMarks];
 highAssignments.reserve(pages);uncovered.reserve(pages);
 uint64_t masks=0;
 auto add=[&](B h,int k){
  assert(rankPage(h,k)==int(highAssignments.size()));
  assert(rankDirect(h)==int(highAssignments.size()));
  assert(k==popcount(h));
  highAssignments.push_back(h);
  W bits=(activeMarks-k<=lo ? lowCube[0][0][activeMarks-k] : 0);
  uncovered.push_back(bits);
  masks+=popcount(bits);
 };
 add(0,0);
 for(int w=1;w<=activeMarks;w++)for(B h=bit(w)-1;h<=HIGH;){
  add(h,w);
  B lowest=h&-h,ripple=h+lowest;
  h=ripple|(((ripple^h)>>2)/lowest);
 }
 assert(highAssignments.size()==size_t(offset[activeMarks]+choose[hi][activeMarks]));
 assert(masks==uint64_t(choose[varBits][activeMarks]));
}
uint64_t removeCube(Cube c){
 const B p=(c.p&VAR)>>lo,no=(c.n&VAR)>>lo;
 const W* pat=lowCube[c.p&LOW][c.n&LOW];
 uint64_t cnt=0;
 int need=activeMarks-popcount(p);
 auto descend=[&](auto&& self,B a,B m,int k,int fullWeight,W pattern)->void{
  if(!k){
   wordTouches++;
   W& w=uncovered[rankPage(m,fullWeight)];
   cnt+=popcount(w&pattern);
   w&=~pattern;
   return;
  }
  while(popcount(a)>=k){
   int h=take(a);
   self(self,a,m|bit(h),k-1,fullWeight,pattern);
  }
 };
 B avail=HIGH&~(p|no);
 int exactCapacity=0;
 for(int k=0;k<=lo;k++)if(pat[k]&&need>=k&&need-k<=popcount(avail)){
  exactCapacity+=popcount(pat[k])*choose[popcount(avail)][need-k];
  descend(descend,avail,p,need-k,activeMarks-k,pat[k]);
 }
 assert(exactCapacity==capacity(c));
 return cnt;
}
vector<vector<E>> load(const string& path){
 ifstream in(path);assert(in);vector<vector<E>> all;
 for(string line;getline(in,line);)if(line.rfind("seed ",0)==0){
  istringstream f(line);string word,col;int id;
  assert(f>>word>>id>>col);
  assert(id==int(all.size())&&col==":");
  vector<E> K;
  for(int i=0;i<M;i++){
   string e;assert(f>>e);size_t split=e.find('-');assert(split>0&&split+1<e.size());
   int a=stoi(e.substr(0,split)),b=stoi(e.substr(split+1));assert(a>=0&&a<b&&b<n);
   K.emplace_back(a,b);
  }
  assert(!(f>>word)&&is_sorted(K.begin(),K.end())&&adjacent_find(K.begin(),K.end())==K.end());
  array<int,n>d{};for(auto[a,b]:K){d[a]++;d[b]++;}for(int x:d)assert(x==3);
  all.push_back(K);
 }
 assert(all.size()==size_t(n==20?1:4));return all;
}
int main(int argc,char**argv){
 assert(argc==5);auto list=load(argv[1]);int s=stoi(argv[2]);assert(0<=s&&s<int(list.size()));
 const auto& K=list[s]; prefix=stoi(argv[3]); assert(0<=prefix&&prefix<(1<<prefixBits)); activeMarks=marks-popcount(unsigned(prefix));
 ofstream cert(argv[4]);assert(cert);
 cert<<"seed "<<n<<" "<<s<<" "<<prefix;for(auto[a,b]:K)cert<<" "<<a<<"-"<<b;cert<<'\n';
 initialize();
 raw=choose[varBits][activeMarks];
 for(int i=0;i<int(uncovered.size());i++)while(uncovered[i]){
  const B h=highAssignments[i];
  const B cand=(B(prefix)<<varBits)|(h<<lo)|countr_zero(uncovered[i]);
  if(cubes%1024==0)timeCap();
  assert(popcount(cand)==marks);
  Cert z=witness(K,cand,12);
  if(!z.size){cout<<"FAIL "<<s<<" "<<cand<<endl;return 1;}
  uint64_t cleared=removeCube(z.cube);
  assert(cleared&&!(uncovered[i]&(W(1)<<(cand&LOW))));
  cert<<"cube "<<cand<<" "<<z.cube.p<<" "<<z.cube.n<<" "<<cleared;
  for(W q=z.edges;q;q&=q-1){auto l=L[countr_zero(q)];cert<<" "<<l.a<<"-"<<l.b;}
  cert<<'\n';assert(cert);
  removed+=cleared;cubes++;
 }
 assert(removed==raw);
 cout<<"seed "<<n<<" "<<s<<" "<<prefix<<" raw="<<raw<<" covered="<<removed<<" cubes="<<cubes<<" words="<<wordTouches<<" fallback="<<fallback<<"\n";
}
