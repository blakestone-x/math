#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=22,marks=6,m=3*n/2;
constexpr uint64_t nodeBudget=1200000,codeBudget=250000,seedBudget=256,proposalBudget=900000;
constexpr int timerBudget=10;
const auto startClock=chrono::steady_clock::now();
uint64_t byteTests=0,keyAudits=0,relabellings=0;
uint64_t nodes=0,proposals=0,rejects=0,fullAudits=0,trueAudits=0;
int stop=0; // 0 complete, 1 node, 2 code, 3 seed, 4 timer, 5 proposal
uint64_t overlapRejects=0,overlapAudits=0,terminalAudits=0,terminalCycles=0;
uint64_t theta234Rejects=0,theta234Audits=0,terminalHex=0,testedPairs=0;
uint64_t theta145Rejects=0,theta145Audits=0,theta145Tests=0;
uint64_t direct145Audits=0,pentagonShapeAudits=0,joinedExtra=0;
vector<B> active5,active6;
array<uint64_t,11> topNodes{};
int activeTop=0;
B g[n]{};
int degs[n]{};


struct Code{array<uint64_t,2> w{};bool operator==(const Code&)const=default;};
static_assert(sizeof(Code)==16);
constexpr Code zero{};
struct Table{
 vector<Code> cell;
 size_t count=0;
 void init(int bits){assert(cell.empty());cell.resize(bit(bits));}
 size_t place(Code x)const{
  assert(x!=zero);
  uint64_t h=x.w[0]^(x.w[1]+0x9e3779b97f4a7c15ULL);
  h=(h^(h>>30))*0xbf58476d1ce4e5b9ULL;
  h=(h^(h>>27))*0x94d049bb133111ebULL;
  h^=h>>31;
  size_t i=h&(cell.size()-1);
  while(cell[i]!=zero&&cell[i]!=x)i=(i+1)&(cell.size()-1);
  return i;
 }
 bool contains(Code x)const{return cell[place(x)]==x;}
 void insert(Code x){
  auto i=place(x);
  if(cell[i]==zero){
   assert(count<codeBudget);cell[i]=x;++count;
  }
 }
 size_t size()const{return count;}
 void clear(){vector<Code>().swap(cell);count=0;}
};
Table seen;
array<B,n> fixedAdj{};
int order[n],pos[n];
vector<vector<E>> seeds;
void put(Code& c,int i,unsigned v){
 assert(0<=i&&i<23&&v<32);
 int j=5*i;
 if(j<64){
  c.w[0]|=uint64_t(v)<<j;
  if(j>59)c.w[1]|=uint64_t(v)>>(64-j);
 }else c.w[1]|=uint64_t(v)<<(j-64);
}
unsigned get(Code c,int i){
 assert(0<=i&&i<23);
 int j=5*i;
 uint64_t v=0;
 if(j<64){
  v=c.w[0]>>j;
  if(j>59)v|=c.w[1]<<(64-j);
 }else v=c.w[1]>>(j-64);
 return unsigned(v&31);
}
void byteCheck(){
 array<unsigned,23> v{};
 uint64_t rng=0x7b7bb9a47dadd057ULL;
 for(int trial=0;trial<4096;trial++){
  Code c;
  for(int i=0;i<23;i++){
   rng^=rng>>12;rng^=rng<<25;rng^=rng>>27;
   v[i]=(trial==0?31:trial==1?0:rng&31);put(c,i,v[i]);
  }
  for(int i=0;i<23;i++){assert(get(c,i)==v[i]);++byteTests;}
  assert(!(c.w[1]>>51));
  if(trial==0)assert(c.w[0]==UINT64_MAX&&c.w[1]==bit(51)-1);
  if(trial==1)assert(c==zero);
 }
}
Code pack(const array<B,n>& A){
 Code c;int k=0;
 for(int u=0;u<n;u++){
  assert((A[u]&fixedAdj[u])==fixedAdj[u]);
  for(B q=A[u]&~(fixedAdj[u]|(bit(u+1)-1));q;)put(c,k++,take(q));
 }
 assert(k==23&&!(c.w[1]>>51)&&c!=zero);
 return c;
}
array<B,n> unpack(Code c){
 auto a=fixedAdj;
 int k=0;
 for(int u=0;u<n;u++){
  int prev=u;
  while(popcount(a[u])<3){
   int v=int(get(c,k++));
   assert(v>prev&&v<n&&!(a[u]&bit(v))&&popcount(a[v])<3);
   a[u]|=bit(v);a[v]|=bit(u);prev=v;
  }
  assert(popcount(a[u])==3);
 }
 assert(k==23);return a;
}
void addBfsRelabellings(int i,int next,B known) {
 if(stop)return;
 if(i==n) {
  array<B,n> A{};
  for(int u=0;u<n;u++)for(B q=g[u];q;)A[pos[u]]|=bit(pos[take(q)]);
  const Code c=pack(A);
  ++relabellings;
  if(relabellings%8191==1){assert(unpack(c)==A&&pack(unpack(c))==c);++keyAudits;}
  if(seen.size()==codeBudget&&!seen.contains(c)){stop=2;return;}
  seen.insert(c);
  return;
 }
 assert(i<next);
 array<int,3> fresh{};
 int k=0;
 for(B z=g[order[i]]&~known;z;) fresh[k++]=take(z);
 B nk=known|g[order[i]];
 do {
  for(int j=0;j<k;j++) pos[fresh[j]]=next+j,order[next+j]=fresh[j];
  addBfsRelabellings(i+1,next+k,nk);
 } while(next_permutation(fresh.begin(),fresh.begin()+k));
}
void record() {
 array<B,n>A{};
 copy(g,g+n,A.begin());
 const Code c=pack(A);
 if(seen.contains(c))return;
 assert(unpack(c)==A&&pack(unpack(c))==c);++keyAudits;
 vector<E> es;
 for(int i=0;i<n;i++)for(B q=A[i]&~(bit(i+1)-1);q;)es.emplace_back(i,take(q));
 assert(es.size()==size_t(3*n/2));
 seeds.push_back(es);
 // Each ordered pentagon r-x-a-b-y-r fixes positions 0,1,4,6,2.
 for(int r=0;r<n;r++)for(B nx=g[r];nx;){
  int x=take(nx);
  for(B na=g[x]&~bit(r);na;){
   int a=take(na);
   for(B nb=g[a]&~(bit(r)|bit(x));nb;){
    int b=take(nb);
    for(B ny=g[b]&g[r]&~(bit(x)|bit(a));ny;){
     int y=take(ny);
     if(y==b)continue;
     int z=countr_zero(g[r]&~(bit(x)|bit(y)));
     int a2=countr_zero(g[x]&~(bit(r)|bit(a)));
     int b2=countr_zero(g[y]&~(bit(r)|bit(b)));
     B zs=g[z]&~bit(r);
     int z0=take(zs),z1=take(zs);
     for(int d=0;d<2;d++){
      const int p[10]={r,x,y,z,a,a2,b,b2,z0,z1};
      B known=0;
      for(int j=0;j<10;j++){order[j]=p[j];pos[p[j]]=j;known|=bit(p[j]);}
      assert(popcount(known)==10);
      addBfsRelabellings(4,10,known);
      swap(z0,z1);
     }
    }
   }
  }
 }

 if(!stop)assert(seen.contains(c));
 if(!stop&&seeds.size()==seedBudget)stop=3;
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}

// Exact complete direct audit: enumerate pairs of branch endpoints linked by
// two-edge path through x, then explicitly search the two disjoint long paths.
bool directTheta(){
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
  for(B mid=g[u]&g[v];mid;){
   int x=take(mid);
   B left=g[u]&~(bit(v)|bit(x)),right=g[v]&~(bit(u)|bit(x));
   for(B al=left;al;){
    int a=take(al);
    for(B bl=g[a]&right&~bit(a);bl;){
     int b=take(bl);
     for(B cl=left&~(bit(a)|bit(b));cl;){
      int c=take(cl);
      if(g[c]&right&~(bit(a)|bit(b)|bit(c)))return true;
     }
    }
   }
  }
 }
 return false;
}
// A new theta must contain the newly added edge. Its short-path center is
// within distance 2 of either endpoint. A two-by-two matching between the
// remaining neighbor sets of its two branch ends is precisely two long paths.
bool thetaNear(int u,int v){
 B centers=bit(u)|bit(v)|g[u]|g[v];
 for(B p=g[u]|g[v];p;)centers|=g[take(p)];
 for(B z=centers;z;){
  int x=take(z);
  for(B left=g[x];left;){
   int a=take(left);
   if(degs[a]!=3)continue;
   B aEnds=g[a]&~bit(x);
   int u0=take(aEnds),u1=take(aEnds);
   assert(!aEnds);
   for(B more=left;more;){
    int b=take(more);
    if(degs[b]!=3)continue;
    B bEnds=g[b]&~bit(x);
    assert(popcount(bEnds)==2);
    assert(!(bEnds&(bit(u0)|bit(u1)|bit(a)))&&u0!=b&&u1!=b);
    for(B s=g[u0]&bEnds;s;){int y=take(s);if(g[u1]&(bEnds^bit(y)))return true;}
   }
  }
 }
 return false;
}


struct Batch{array<B,16> hit{};size_t count=0;};
// No cycle can be newly present without the newly added edge.  Enumerate
// exactly the short return paths, excluding both boundary endpoints inside.
Batch newCycles(int u,int v,int length){
 Batch out;
 auto extend=[&](auto&&self,int current,int remaining,B visited)->void{
  if(remaining==1){
   if(g[current]&bit(v)){
    assert(out.count<out.hit.size()&&popcount(visited)==length);
    out.hit[out.count++]=visited;
   }
   return;
  }
  for(B q=g[current]&~visited;q;){
   int w=take(q);self(self,w,remaining-1,visited|bit(w));
  }
 };
 extend(extend,u,length-1,bit(u)|bit(v));
 return out;
}
// In girth >=5, both a pentagon and a hexagon are induced. Thus both
// cycles share exactly the graph edges inside their intersection. A shared
// three-vertex 2-edge path yields Theta(2,3,4), and is necessary for it.
bool pairMakesTheta(B p,B h){
 ++testedPairs;
 B common=p&h;
 if(popcount(common)!=3)return false;
 int degreeSum=0;
 for(B a=common;a;)degreeSum+=popcount(g[take(a)]&common);
 return degreeSum==4;
}
bool theta234Near(const Batch& p,const Batch& h){
 for(size_t i=0;i<p.count;i++){
  for(B old:active6)if(pairMakesTheta(p.hit[i],old))return true;
  for(size_t j=0;j<h.count;j++)if(pairMakesTheta(p.hit[i],h.hit[j]))return true;
 }
 for(size_t i=0;i<h.count;i++)
  for(B old:active5)if(pairMakesTheta(old,h.hit[i]))return true;
 return false;
}
// A pentagon and a hexagon with just two common adjacent vertices
// have a single common edge; their remainders are internally disjoint
// length-four and length-five paths. Conversely every Theta(1,4,5)
// supplies exactly such a pair.
bool pairMakes145(B p,B h){
 ++theta145Tests;
 B common=p&h;
 if(popcount(common)!=2)return false;
 const int pnt=take(common);
 return bool(g[pnt]&common);
}
bool theta145Near(const Batch& p,const Batch& h){
 for(size_t i=0;i<p.count;i++){
  for(B old:active6)if(pairMakes145(p.hit[i],old))return true;
  for(size_t j=0;j<h.count;j++)if(pairMakes145(p.hit[i],h.hit[j]))return true;
 }
 for(size_t i=0;i<h.count;i++)
  for(B old:active5)if(pairMakes145(old,h.hit[i]))return true;
 return false;
}

// An independent branch-path oracle: for each prospective shared edge
// explicitly find a simple four-edge path, then look for a five-edge
// path avoiding all of its interior vertices. It does not use cycle masks.
bool direct145(){
 for(int u=0;u<n;u++)for(B next=g[u]&~(bit(u+1)-1);next;){
  int v=take(next);
  auto five=[&](auto&&self,int w,int left,B used)->bool{
   if(left==1)return bool(g[w]&bit(v));
   for(B q=g[w]&~used;q;){
    int a=take(q);
    if(self(self,a,left-1,used|bit(a)))return true;
   }
   return false;
  };
  auto four=[&](auto&&self,int w,int left,B used)->bool{
   if(left==1)return bool(g[w]&bit(v))&&five(five,u,5,used);
   for(B q=g[w]&~used;q;){
    int a=take(q);
    if(self(self,a,left-1,used|bit(a)))return true;
   }
   return false;
  };
  if(four(four,u,4,bit(u)|bit(v)))return true;
 }
 return false;
}

struct OracleCycle{B mask;array<int,6> links;};
// Independent whole-graph oracle. Enumerate complete cyclic walks of length
// five and six at their minimum vertices, and compare *explicit edge lists*,
// not adjacency counts on common vertex sets.
vector<OracleCycle> oracleCycles(int length){
 vector<OracleCycle> out;
 array<int,6> path{};
 auto visit=[&](auto&&self,int root,int v,int depth,B seen)->void{
  if(depth==length){
   if(path[1]>=v||!(g[v]&bit(root)))return;
   OracleCycle C{seen,{}};
   for(int i=0;i<length;i++){
    int a=path[i],b=path[(i+1)%length];
    C.links[i]=min(a,b)*n+max(a,b);
   }
   out.push_back(C);return;
  }
  for(B q=g[v]&~(seen|(bit(root)-1));q;){
   int w=take(q);path[depth]=w;self(self,root,w,depth+1,seen|bit(w));
  }
 };
 for(int r=0;r<n;r++){path[0]=r;visit(visit,r,r,1,bit(r));}
 return out;
}
struct WholeAudit{B touched=0;bool overlap=false,theta234=false,theta145=false,phexIntersects=false;int np=0,nh=0;};
void comparePools(const vector<OracleCycle>& expected,const vector<B>& active,const Batch& added){
 vector<B> a,b=active;
 for(const auto& C:expected)a.push_back(C.mask);
 b.insert(b.end(),added.hit.begin(),added.hit.begin()+added.count);
 sort(a.begin(),a.end());sort(b.begin(),b.end());
 assert(a==b);
}
WholeAudit wholeAudit(const Batch& new5={},const Batch& new6={},bool compare=true){
 const auto pent=oracleCycles(5),hex=oracleCycles(6);
 if(compare){comparePools(pent,active5,new5);comparePools(hex,active6,new6);}
 WholeAudit answer;
 answer.np=pent.size();answer.nh=hex.size();
 for(const auto&P:pent){
  answer.overlap|=bool(answer.touched&P.mask);answer.touched|=P.mask;
  for(const auto&H:hex){
   const int shared=popcount(P.mask&H.mask);
   answer.phexIntersects|=shared!=0;
   if(shared!=2&&shared!=3)continue;
   int ni=0;
   for(int i=0;i<5;i++)for(int j=0;j<6;j++)ni+=P.links[i]==H.links[j];
   answer.theta234|=shared==3&&ni==2;
   answer.theta145|=shared==2&&ni==1;
  }
 }
 return answer;
}
void generate(int u,int v0,int seenN,B pentagonVertices){
 if(stop)return;
 if(nodes==nodeBudget){stop=1;return;}
 if((nodes&8191)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(timerBudget)){stop=4;return;}
 ++nodes;++topNodes[activeTop];
 if(u==n){
  assert(seenN==n&&!directTheta());
  const auto full=wholeAudit();
  assert(!full.overlap&&!full.theta234&&!full.theta145&&!full.phexIntersects&&full.touched==pentagonVertices&&full.np>=1&&full.np<=4);
  ++terminalAudits;terminalCycles+=full.np;terminalHex+=full.nh;
  record();return;
 }
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN,pentagonVertices);return;}
 B prohibited=bit(u),front=prohibited;
 for(int d=0;d<3;d++){
  B next=0;
  for(B q=front;q;)next|=g[take(q)];
  front=next&~prohibited;
  prohibited|=front;
 }
 for(int v=v0;v<=seenN&&v<n&&!stop;v++)if(degs[v]<3&&!(prohibited&bit(v))){
  if(proposals==proposalBudget){stop=5;break;}
  link(u,v);
  ++proposals;
  const bool bad=thetaNear(u,v);
  const auto p=newCycles(u,v,5),h=newCycles(u,v,6);
  B touched=pentagonVertices;
  bool overlap=false;
  for(size_t j=0;j<p.count;j++){
   overlap|=bool(touched&p.hit[j]);touched|=p.hit[j];
  }
  const bool t=theta234Near(p,h),l=theta145Near(p,h);
  if(proposals<=64||proposals%4093==1||(bad&&trueAudits<16)
   ||(!bad&&overlap&&overlapAudits<16)||(!bad&&!overlap&&t&&theta234Audits<16)
   ||(!bad&&!overlap&&!t&&l&&theta145Audits<16)){
   assert(directTheta()==bad);
   const auto full=wholeAudit(p,h);
   assert(full.overlap==overlap&&full.touched==touched&&full.theta234==t&&full.theta145==l);
   assert(direct145()==l);++direct145Audits;
   ++fullAudits;trueAudits+=bad;overlapAudits+=!bad&&overlap;theta234Audits+=!bad&&!overlap&&t;theta145Audits+=!bad&&!overlap&&!t&&l;
  }
  if(bad){assert(overlap);++rejects;}
  else if(overlap)++overlapRejects;
  else if(t)++theta234Rejects;
  else if(l)++theta145Rejects;
  else{
   const size_t old5=active5.size(),old6=active6.size();
   active5.insert(active5.end(),p.hit.begin(),p.hit.begin()+p.count);
   active6.insert(active6.end(),h.hit.begin(),h.hit.begin()+h.count);
   int old=activeTop;
   if(activeTop==0){assert(u==4&&8<=v&&v<=10);activeTop=v;}
   generate(u,v+1,seenN+(v==seenN),touched);
   activeTop=old;
   active5.resize(old5);active6.resize(old6);
  }
  unlink(u,v);
 }
}
void generateSeeds() {
 for(int u=1;u<=3;u++) {
  link(0,u);link(u,2*u+2);link(u,2*u+3);
 }
 link(4,6);
 copy(g,g+n,fixedAdj.begin());
 const auto initial=wholeAudit({}, {},false);
 assert(!directTheta()&&!initial.overlap&&!initial.theta234&&!initial.theta145&&!initial.phexIntersects&&initial.np==1&&initial.nh==0);
 assert(initial.touched==(bit(0)|bit(1)|bit(2)|bit(4)|bit(6)));
 active5.push_back(initial.touched);
 generate(4,5,10,initial.touched);
}

B conflicts[m];
uint64_t memoHits=0,calls=0;
unordered_map<uint64_t,uint64_t> memo;
int choose[m+1][marks+1];
uint64_t countMarks(B a,int needed){
 if(!needed)return 1;
 int s=popcount(a);
 if(s<needed)return 0;
 ++calls;
 uint64_t key=(uint64_t(a)<<3)|needed;
 if(auto it=memo.find(key);it!=memo.end()){++memoHits;return it->second;}
 int pivot=-1,degree=0;
 for(B q=a;q;){
  int p=take(q),d=popcount(conflicts[p]&a);
  if(d>degree){degree=d;pivot=p;}
 }
 if(!degree)return choose[s][needed];
 a^=bit(pivot);
 uint64_t v=countMarks(a,needed)+countMarks(a&~conflicts[pivot],needed-1);
 memo.emplace(key,v);
 return v;
}
void pairConflict(int a,int b){
 assert(a!=b);
 conflicts[a]|=bit(b);
 conflicts[b]|=bit(a);
}
int pentagons(const vector<E>& K,int rule){
 int ix[n][n]{};
 B A[n]{};
 for(int i=0;i<m;i++){
  auto [a,b]=K[i];
  A[a]|=bit(b);A[b]|=bit(a);ix[a][b]=ix[b][a]=i;
 }
 fill(begin(conflicts),end(conflicts),0);
 int penta=0;
 for(int r=0;r<n;r++){
  B above=~(bit(r+1)-1);
  for(B X=A[r]&above;X;){
   int x=take(X);
   for(B A1=A[x]&above;A1;){
    int a=take(A1);
    for(B B1=A[a]&above&~bit(x);B1;){
     int b=take(B1);
     for(B Y=A[b]&A[r]&~(bit(x+1)-1);Y;){
      int y=take(Y);
      assert(y!=a&&y!=b);
      const int v[5]={r,x,a,b,y};
      int in[5],spoke[5];
      B outside=0;
      for(int j=0;j<5;j++){
       const int w=v[j],next=v[(j+1)%5],prev=v[(j+4)%5];
       in[j]=ix[w][next];
       B z=A[w]&~(bit(next)|bit(prev));
       assert(popcount(z)==1);
       int u=take(z);
       assert(!(outside&bit(u)));
       outside|=bit(u);
       spoke[j]=ix[w][u];
      }
      for(int j=0;j<5;j++){
       for(int k=j+1;k<5;k++)pairConflict(in[j],in[k]);
       if(rule==2)for(int off:{0,1,3})pairConflict(in[j],spoke[(j+off)%5]);
      }
      penta++;
     }
    }
   }
  }
 }
 return penta;
}
struct CutInfo{ int girth,minCut; };
CutInfo classify(const vector<E>& edges){
 B adj[n]{};
 for(auto [a,b]:edges){adj[a]|=bit(b);adj[b]|=bit(a);}
 auto toggle=[&](int i){auto [a,b]=edges[i];adj[a]^=bit(b);adj[b]^=bit(a);};
 auto reach=[&](int v)->B{
  B seen=bit(v),todo=seen;
  while(todo){B t=adj[take(todo)]&~seen;seen|=t;todo|=t;}
  return seen;
 };
 int girth=n+1,minCut=4;
 constexpr int m=3*n/2;
 for(int i=0;i<m;i++){
  auto[a,b]=edges[i];
  toggle(i);
  B done=bit(a),todo=done;
  int dist=0;
  for(;todo&&!(done&bit(b));dist++){
   B next=0;
   for(B q=todo;q;)next|=adj[take(q)];
   todo=next&~done;
   done|=todo;
  }
  if(done&bit(b))girth=min(girth,dist+1);else minCut=1;
  toggle(i);
 }
 if(minCut==1)return {girth,minCut};
 for(int i=0;i<m;i++){
  toggle(i);
  for(int j=i+1;j<m;j++){
   toggle(j);
   if(reach(0)!=bit(n)-1){minCut=2;return {girth,minCut};}
   toggle(j);
  }
  toggle(i);
 }
 for(int i=0;i<m;i++){
  toggle(i);
  for(int j=i+1;j<m;j++){
   toggle(j);
   for(int k=j+1;k<m;k++){
    toggle(k);
    B part=reach(0);
    if(part!=bit(n)-1&&popcount(part)>1&&popcount(part)<n-1){
     minCut=3;return {girth,minCut};
    }
    toggle(k);
   }
   toggle(j);
  }
  toggle(i);
 }
 return {girth,minCut};
}



// Audit the rooted pentagon/port/arms description independently on
// every retained representative, using literal cycle edges to order P.
void auditRootedFrontier(const vector<E>& es){
 fill(begin(g),end(g),0);
 for(auto [u,v]:es){g[u]|=bit(v);g[v]|=bit(u);}
 assert(!direct145());++direct145Audits;
 for(const auto& p:oracleCycles(5)){
  array<int,5> order{};
  order[0]=p.links[0]/n;order[1]=p.links[0]%n;
  for(int i=1;i<4;i++){
   int u=p.links[i]/n,v=p.links[i]%n;
   assert(u==order[i]||v==order[i]);
   order[i+1]=u^v^order[i];
  }
  B ports=0,arms=0;
  array<B,5> arm{};
  for(const int v:order){
   B q=g[v]&~p.mask;
   assert(popcount(q)==1&&!(q&ports));ports|=q;
  }
  for(int i=0;i<5;i++){
   B q=g[order[i]]&ports;
   assert(popcount(q)==1);
   int u=take(q);
   arm[i]=g[u]&~p.mask;
   assert(popcount(arm[i])==2&&!(arm[i]&(ports|arms)));
   arms|=arm[i];
  }
  assert(popcount(arms)==10);
  const B xs=(bit(n)-1)&~(p.mask|ports|arms);
  assert(popcount(xs)==2);
  B q=xs;const int x=take(q),y=take(q);
  assert(!(g[x]&(p.mask|ports))&&!(g[y]&(p.mask|ports)));
  const int t=bool(g[x]&bit(y));
  int ma=0;
  for(int i=0;i<5;i++){
   for(B z=arm[i];z;){
    int u=take(z);
    B ok=arm[(i+2)%5]|arm[(i+3)%5];
    assert(!(g[u]&arms&~ok));
    ma+=popcount(g[u]&arms);
   }
   for(int j:{(i+2)%5,(i+3)%5})for(B z=arm[i];z;){
    int u=take(z);
    assert(popcount(g[u]&arm[j])<=1);
   }
  }
  assert(ma==2*(7+t));
  ++pentagonShapeAudits;joinedExtra+=t;
 }
 fill(begin(g),end(g),0);
}

int main(int argc,char**argv){
 const bool dump=(argc==2&&string(argv[1])=="--dump");
 assert(argc==1||dump);
 seen.init(19);
 byteCheck();
 generateSeeds();
 assert(nodes<=nodeBudget&&proposals<=proposalBudget&&seen.size()<=codeBudget&&seeds.size()<=seedBudget);
 assert(byteTests==94208);
 assert(stop==0&&nodes==86654&&proposals==82967);
 assert(rejects==6112&&overlapRejects==5774&&theta234Rejects==12953&&theta145Rejects==16614);
 assert(testedPairs==136039&&theta145Tests==110219);
 assert(fullAudits==108&&trueAudits==18&&overlapAudits==18&&theta234Audits==19&&theta145Audits==19);
 assert(terminalAudits==640&&terminalCycles==640&&terminalHex==4320);
 assert(topNodes[8]==0&&topNodes[9]==0&&topNodes[10]==86653);
 assert(seeds.size()==4&&seen.size()==640&&keyAudits==5&&relabellings==1280);
 cout<<"stop "<<stop<<" nodes "<<nodes<<" proposals "<<proposals<<" theta-reject "<<rejects
     <<" overlap-only-reject "<<overlapRejects<<" theta234-only-reject "<<theta234Rejects<<" theta145-only-reject "<<theta145Rejects
     <<" pair comparisons "<<testedPairs<<" "<<theta145Tests<<endl;
 cout<<"proposal-audits "<<fullAudits<<" theta-positive-audits "<<trueAudits
     <<" overlap-only-positive-audits "<<overlapAudits<<" theta234-only-positive-audits "<<theta234Audits<<" theta145-only-positive-audits "<<theta145Audits<<" complete-label-audits "<<terminalAudits
     <<" complete-label-pentagons "<<terminalCycles<<" complete-label-hexagons "<<terminalHex<<endl;
 cout<<"top branch nodes";
 for(int v=8;v<=10;v++)cout<<" "<<topNodes[v];
 cout<<endl;
 cout<<"vertex-disjoint-pentagon theta233-theta234-theta145-free exact-girth-five seeds "<<seeds.size()
     <<" BFS codes "<<seen.size()<<" key audits "<<keyAudits<<" relabelings "<<relabellings
     <<" table MiB "<<(seen.cell.size()*sizeof(Code)>>20)<<endl;
 seen.clear();
 choose[0][0]=1;
 for(int i=1;i<=m;i++){
  choose[i][0]=1;
  for(int k=1;k<=marks;k++)choose[i][k]=choose[i-1][k-1]+choose[i-1][k];
 }
 array<int,5> cut{},numPent{},eligibleAtPent{};
 array<uint64_t,5> masksAtPent{};
 uint64_t eligibleMasks=0;
 for(int i=0;i<int(seeds.size());i++){
  const auto& K=seeds[i];
  auditRootedFrontier(K);
  auto [g,c]=classify(K);
  assert(g==5&&1<=c&&c<=4);
  ++cut[c];
  const int p=pentagons(K,2);
  assert(1<=p&&p<=4);
  ++numPent[p];
  if(c<4)continue;
  ++eligibleAtPent[p];
  memo.clear();
  const auto masks=countMarks(bit(m)-1,marks);
  eligibleMasks+=masks;masksAtPent[p]+=masks;
  if(dump){
   cout<<"seed "<<i<<" pentagons "<<p<<" masks "<<masks<<" :";
   for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;
   cout<<'\n';
  }
 }
 assert(direct145Audits==112&&pentagonShapeAudits==4&&joinedExtra==2);
 assert((cut==array<int,5>{0,0,0,0,4}));
 assert((numPent==array<int,5>{0,4,0,0,0}));
 assert(eligibleAtPent==numPent&&eligibleMasks==2569560);
 assert((masksAtPent==array<uint64_t,5>{0,2569560,0,0,0}));
 cout<<"direct-145-path-audits "<<direct145Audits<<" pentagon-frontier-shape-audits "<<pentagonShapeAudits<<" joined-extra-pairs "<<joinedExtra<<endl;
 cout<<"cut bins";for(int i=1;i<=4;i++)cout<<" "<<cut[i];cout<<endl;
 cout<<"marks after pentagons "<<eligibleMasks<<endl;
 for(int i=1;i<=4;i++)cout<<"pentagons "<<i<<" seeds "<<numPent[i]<<" cut-survivors "<<eligibleAtPent[i]
  <<" post-pentagon-masks "<<masksAtPent[i]<<endl;
}
