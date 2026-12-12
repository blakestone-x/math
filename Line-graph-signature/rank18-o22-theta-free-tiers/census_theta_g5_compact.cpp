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
uint64_t nodeBudget=16000000,codeBudget=7000000,seedBudget=8192;
constexpr int timerBudget=45;
const auto startClock=chrono::steady_clock::now();
uint64_t byteTests=0,keyAudits=0,relabellings=0;
uint64_t nodes=0,proposals=0,rejects=0,fullAudits=0,trueAudits=0;
int stop=0; // 0 complete, 1 node budget, 2 code budget, 3 seed budget, 4 timer budget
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
void generate(int u,int v0,int seenN) {
 if(stop)return;
 if(nodes==nodeBudget){stop=1;return;}
 if((nodes&8191)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(timerBudget)){stop=4;return;}
 ++nodes;++topNodes[activeTop];
 if(u==n){assert(seenN==n&&!directTheta());record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}
 B prohibited=bit(u),front=prohibited;
 for(int d=0;d<3;d++){
  B next=0;
  for(B q=front;q;)next|=g[take(q)];
  front=next&~prohibited;
  prohibited|=front;
 }
 for(int v=v0;v<=seenN&&v<n&&!stop;v++)if(degs[v]<3&&!(prohibited&bit(v))){
  link(u,v);
  ++proposals;
  bool bad=thetaNear(u,v);
  if(proposals%8191==1||fullAudits<16){
   assert(directTheta()==bad);++fullAudits;trueAudits+=bad;
  }
  if(bad)++rejects;
  else{
   int old=activeTop;
   if(nodes==1||activeTop==0){assert(u==4&&8<=v&&v<=10);activeTop=v;}
   generate(u,v+1,seenN+(v==seenN));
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
 assert(!directTheta());
 generate(4,5,10);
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


struct Hex{array<int,6> in,spokes;};
vector<Hex> hexagons(const vector<E>& K){
 array<B,n> adj{};
 array<array<int,n>,n> index{};
 for(int i=0;i<m;i++){
  auto[a,b]=K[i];adj[a]|=bit(b);adj[b]|=bit(a);
  index[a][b]=index[b][a]=i;
 }
 array<int,6> path{};
 vector<Hex> output;
 auto dfs=[&](auto&& self,int root,int tail,int d,B used)->void{
  if(d==6){
   if(!(adj[tail]&bit(root))||path[1]>tail)return;
   B outside=0;
   Hex h{};
   for(int i=0;i<6;i++){
    int u=path[i];
    B x=adj[u]&~used;
    assert(popcount(x)==1);
    assert(!(outside&x));
    outside|=x;
    h.in[i]=index[u][path[(i+1)%6]];
    h.spokes[i]=index.at(u).at(countr_zero(x));
   }
   output.push_back(h);return;
  }
  for(B q=adj[tail]&~(used|(bit(root)-1));q;){
   int v=take(q);path[d]=v;
   self(self,root,v,d+1,used|bit(v));
  }
 };
 for(int root=0;root<n;root++){path[0]=root;dfs(dfs,root,root,1,bit(root));}
 return output;
}
array<int,4096> rule,extended;
int readRules(const string& file){
 int rules=0;
 ifstream in(file);assert(in);
 for(string line;getline(in,line);)if(line.rfind("rule ",0)==0){
  istringstream row(line.substr(5));int mask=0,drop=0;row>>mask>>drop;
  assert(row&&0<mask&&mask<4096&&(drop==1||drop==2)&&!rule[mask]);
  rule[mask]=drop;++rules;
 }
 for(int q=0;q<4096;q++){
  int inner=q&63,spoke=q>>6;
  for(int sub=spoke;;sub=(sub-1)&spoke){
   extended[q]=max(extended[q],rule[inner|(sub<<6)]);
   if(!sub)break;
  }
 }
 return rules;
}

uint64_t countRemaining(const vector<Hex>& H,B available,B M,int need){
 if(need){
  uint64_t result=0;
  while(popcount(available)>=need){
   int i=take(available);
   result+=countRemaining(H,available&~conflicts[i],M|bit(i),need-1);
  }
  return result;
 }
 for(const auto&h:H){
  int index=0;
  for(int i=0;i<6;i++){
   if(M&bit(h.in[i]))index|=1<<i;
   if(M&bit(h.spokes[i]))index|=1<<(i+6);
  }
  if(extended[index])return 0;
 }
 return 1;
}
int main(int argc,char**argv){
 assert(1<=argc&&argc<=4);
 bool checkPrefix=false,dump=false,useRules=false;
 for(int i=1;i<argc;i++){
  const string arg=argv[i];
  if(arg=="--prefix-check"){assert(!checkPrefix);checkPrefix=true;}
  else if(arg=="--dump"){assert(!dump);dump=true;}
  else{assert(!useRules);assert(readRules(arg)==171);useRules=true;}
 }
 if(checkPrefix){nodeBudget=8000000;codeBudget=2000000;seedBudget=1024;}
 seen.init(checkPrefix?22:24);
 byteCheck();
 generateSeeds();
 assert(nodes<=nodeBudget&&seen.size()<=codeBudget&&seeds.size()<=seedBudget);
 assert(byteTests==94208);
 if(checkPrefix){
  assert(stop==3&&nodes==1601660&&proposals==941588&&rejects==63619);
  assert(fullAudits==130&&trueAudits==13&&seen.size()==554643&&seeds.size()==1024);
  assert(topNodes[8]==0&&topNodes[9]==0&&topNodes[10]==1601659);
  assert(keyAudits==1100&&relabellings==618766);
 }else if(stop==3){
  assert(nodes==6980726&&proposals==3904056&&rejects==248111);
  assert(fullAudits==492&&trueAudits==27&&seen.size()==4434928&&seeds.size()==8192);
  assert(topNodes[8]==0&&topNodes[9]==0&&topNodes[10]==6980725);
  assert(keyAudits==8758&&relabellings==4633832);
 }
 cout<<"compact key byte tests "<<byteTests<<" round-trip audits "<<keyAudits<<" relabelings "<<relabellings
     <<" table MiB "<<(seen.cell.size()*sizeof(Code)>>20)<<endl;
 cout<<"status "<<stop<<" nodes "<<nodes<<" proposals "<<proposals<<" theta-prunes "<<rejects
     <<" independent-audits "<<fullAudits<<" positive-audits "<<trueAudits<<endl;
 cout<<"top branch nodes";
 for(int v=8;v<=10;v++)cout<<" "<<topNodes[v];
 cout<<endl;
 cout<<"theta-free exact-girth-five seeds "<<seeds.size()<<" BFS codes "<<seen.size()<<endl;
 seen.clear();
 choose[0][0]=1;
 for(int s=1;s<=m;s++){
  choose[s][0]=1;
  for(int k=1;k<=marks;k++)choose[s][k]=choose[s-1][k-1]+choose[s-1][k];
 }
 array<int,5> cut{};
 uint64_t eligibleMasks=0,remaining=0,hexagonsSeen=0,closed=0;
 for(int i=0;i<int(seeds.size());i++){
  const auto& K=seeds[i];
  auto [g,c]=classify(K);
  assert(g==5&&1<=c&&c<=4);
  ++cut[c];
  if(c<4)continue;
  const int p=pentagons(K,2);
  memo.clear();
  uint64_t masks=countMarks(bit(m)-1,marks);
  eligibleMasks+=masks;
  const auto H=hexagons(K);
  hexagonsSeen+=H.size();
  uint64_t r=useRules?countRemaining(H,bit(m)-1,0,marks):masks;
  assert(r<=masks);
  remaining+=r;closed+=r==0;
  if(dump){
   cout<<"seed "<<i<<" pentagons "<<p<<" masks "<<masks<<" residual "<<r<<" :";
   for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;
   cout<<'\n';
  }
 }
 if(checkPrefix){
  assert((cut==array<int,5>{0,0,0,0,1024}));
  assert(eligibleMasks==34203188&&hexagonsSeen==6032);
  if(useRules)assert(remaining==3213455&&closed==0);
 }else if(stop==3){
  assert((cut==array<int,5>{0,0,0,0,8192}));
  assert(eligibleMasks==559483691&&hexagonsSeen==54481);
  if(useRules)assert(remaining==41568553&&closed==0);
 }
 cout<<"cut bins";for(int z=1;z<=4;z++)cout<<" "<<cut[z];cout<<endl;
 cout<<"marks after pentagons "<<eligibleMasks<<" clean hexagons "<<hexagonsSeen<<endl;
 if(useRules)cout<<"marks after clean hexagons "<<remaining<<" completely filtered seeds "<<closed<<endl;
}
