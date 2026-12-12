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
constexpr uint64_t nodeBudget=1000000,codeBudget=250000,seedBudget=512,proposalBudget=1200000;
constexpr int timerBudget=10;
const auto startClock=chrono::steady_clock::now();
uint64_t byteTests=0,keyAudits=0,relabellings=0;
uint64_t nodes=0,proposals=0,rejects=0,fullAudits=0,trueAudits=0;
int stop=0; // 0 complete, 1 node, 2 code, 3 seed, 4 timer, 5 proposal
uint64_t overlapRejects=0,overlapAudits=0,terminalAudits=0,terminalCycles=0;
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

struct Pent{B touched=0;bool overlap=false;int cycles=0;};
// Independent oracle: enumerate 5-cycles globally by their smallest root
// and orient by their two neighbors at that root. No previously touched set.
Pent auditPentagons(){
 Pent p{};
 auto visit=[&](auto&&self,int root,int last,int first,int len,B path)->void{
  if(len==5){
   if(first<last&&(g[last]&bit(root))){
    p.overlap|=bool(p.touched&path);
    p.touched|=path;
    ++p.cycles;
   }
   return;
  }
  for(B q=g[last]&~(path|(bit(root)-1));q;){
   int v=take(q);
   self(self,root,v,len==1?v:first,len+1,path|bit(v));
  }
 };
 for(int u=0;u<n;u++)visit(visit,u,u,-1,1,bit(u));
 return p;
}
// Every newly closed pentagon contains the added link uv, so it corresponds
// to one simple length-four return path u-a-b-c-v. Only record new cycles.
Pent newlyClosed(int u,int v,B touched){
 Pent out{touched,false,0};
 const B ends=bit(u)|bit(v);
 for(B aa=g[u]&~ends;aa;){
  int a=take(aa);
  for(B bb=g[a]&~ends;bb;){
   int b=take(bb);
   for(B cc=g[b]&g[v]&~(ends|bit(a));cc;){
    int c=take(cc);
    B q=ends|bit(a)|bit(b)|bit(c);
    assert(popcount(q)==5);
    out.overlap|=bool(out.touched&q);
    out.touched|=q;
    ++out.cycles;
   }
  }
 }
 return out;
}
void generate(int u,int v0,int seenN,B pentagonVertices){
 if(stop)return;
 if(nodes==nodeBudget){stop=1;return;}
 if((nodes&8191)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(timerBudget)){stop=4;return;}
 ++nodes;++topNodes[activeTop];
 if(u==n){
  assert(seenN==n&&!directTheta());
  const auto p=auditPentagons();
  assert(!p.overlap&&p.touched==pentagonVertices&&p.cycles>=1&&p.cycles<=4);
  ++terminalAudits;terminalCycles+=p.cycles;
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
  bool bad=thetaNear(u,v);
  const auto p=newlyClosed(u,v,pentagonVertices);
  if(proposals<=64||proposals%4093==1||(bad&&trueAudits<16)||(!bad&&p.overlap&&overlapAudits<16)){
   assert(directTheta()==bad);
   const auto full=auditPentagons();
   assert(full.overlap==p.overlap&&full.touched==p.touched);
   ++fullAudits;trueAudits+=bad;overlapAudits+=(!bad&&p.overlap);
  }
  if(bad){assert(p.overlap);++rejects;}
  else if(p.overlap)++overlapRejects;
  else{
   int old=activeTop;
   if(activeTop==0){assert(u==4&&8<=v&&v<=10);activeTop=v;}
   generate(u,v+1,seenN+(v==seenN),p.touched);
   activeTop=old;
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
 const auto initial=auditPentagons();
 assert(!directTheta()&&!initial.overlap&&initial.cycles==1);
 assert(initial.touched==(bit(0)|bit(1)|bit(2)|bit(4)|bit(6)));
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



int main(int argc,char**argv){
 const bool dump=(argc==2&&string(argv[1])=="--dump");
 assert(argc==1||dump);
 seen.init(19);
 byteCheck();
 generateSeeds();
 assert(nodes<=nodeBudget&&proposals<=proposalBudget&&seen.size()<=codeBudget&&seeds.size()<=seedBudget);
 assert(byteTests==94208);
 assert(stop==3&&nodes==501138&&proposals==313138);
 assert(rejects==18240&&overlapRejects==19448);
 assert(fullAudits==157&&trueAudits==22&&overlapAudits==26);
 assert(terminalAudits==1618&&terminalCycles==4012);
 assert(topNodes[8]==0&&topNodes[9]==0&&topNodes[10]==501137);
 assert(seeds.size()==512&&seen.size()==159272&&keyAudits==533&&relabellings==168480);
 cout<<"stop "<<stop<<" nodes "<<nodes<<" proposals "<<proposals<<" theta-reject "<<rejects
     <<" overlap-only-reject "<<overlapRejects<<endl;
 cout<<"proposal-audits "<<fullAudits<<" theta-positive-audits "<<trueAudits
     <<" overlap-only-positive-audits "<<overlapAudits<<" complete-label-audits "<<terminalAudits
     <<" complete-label-pentagons "<<terminalCycles<<endl;
 cout<<"top branch nodes";
 for(int v=8;v<=10;v++)cout<<" "<<topNodes[v];
 cout<<endl;
 cout<<"vertex-disjoint-pentagon theta-free exact-girth-five seeds "<<seeds.size()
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
 assert((cut==array<int,5>{0,0,0,0,512}));
 assert((numPent==array<int,5>{0,37,245,202,28}));
 assert(eligibleAtPent==numPent&&eligibleMasks==127058956);
 assert((masksAtPent==array<uint64_t,5>{0,23768430,78002467,24589387,698672}));
 cout<<"cut bins";for(int i=1;i<=4;i++)cout<<" "<<cut[i];cout<<endl;
 cout<<"marks after pentagons "<<eligibleMasks<<endl;
 for(int i=1;i<=4;i++)cout<<"pentagons "<<i<<" seeds "<<numPent[i]<<" cut-survivors "<<eligibleAtPent[i]
  <<" post-pentagon-masks "<<masksAtPent[i]<<endl;
}
