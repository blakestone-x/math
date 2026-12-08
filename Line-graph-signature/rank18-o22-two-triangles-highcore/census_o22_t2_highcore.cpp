#include <chrono>
#include <cstdlib>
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
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=18,N=22;
constexpr uint64_t nodeCap=180'000'000,codeCap=1'200'000,typeCap=55'000;
const auto clock0=chrono::steady_clock::now();
uint64_t nodes=0;
void timeCheck(){
 if(chrono::steady_clock::now()-clock0>=chrono::seconds(20)){cerr<<"wall cap; incomplete"<<endl;exit(2);}
}
B g[24]{};
int degs[18]{};

struct Code {
 array<uint64_t,3> z{};
 bool operator==(const Code&) const=default;
 void set(int i) { z[i/64]|=uint64_t(1)<<(i%64); }
};
struct Hash {
 size_t operator()(const Code& c) const {
  uint64_t h=0x4aea92420ebf1b37ULL;
  for(auto z:c.z) {
   h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);
   h=(h^(h>>27))*0x94d049bb133111ebULL;
  }
  return h;
 }
};
int slot[18][18],order[18],pos[18];

struct Table {
 vector<Code> a;
 size_t total=0;
 static constexpr Code empty{};
 void init(){a.resize(size_t(1)<<21);}
 size_t slotFor(const Code& x)const{
  assert(x!=empty);
  size_t i=Hash{}(x)&(a.size()-1);
  while(a[i]!=empty&&a[i]!=x)i=(i+1)&(a.size()-1);
  return i;
 }
 bool contains(const Code& x)const{return a[slotFor(x)]==x;}
 void insert(const Code& x){auto i=slotFor(x);if(a[i]==empty){a[i]=x;++total;}}
 size_t size()const{return total;}
 void clear(){vector<Code>().swap(a);}
};
static_assert(sizeof(Code)==24);
Table seen;
vector<vector<E>> seeds;
void addBfsRelabellings(int i,int next,B known) {
 if(i==n) {
  Code c;
  for(int a=0;a<n;a++) {
   B nv=g[a]&~(bit(a+1)-1);
   while(nv) c.set(slot[pos[a]][pos[take(nv)]]);
  }
  seen.insert(c);
  if(seen.size()>codeCap){cerr<<"code cap; incomplete"<<endl;exit(2);}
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
 Code c;
 vector<E> es;
 for(int i=0;i<n;i++){
  B m=g[i]&~(bit(i+1)-1);
  while(m){int j=take(m);es.emplace_back(i,j);c.set(slot[i][j]);}
 }
 assert(es.size()==size_t(3*n/2));
 if(seen.contains(c))return;
 seeds.push_back(es);
 if(seeds.size()>455){cerr<<"core cap; incomplete"<<endl;exit(2);}
 for(int r=0;r<n;r++) {
  order[0]=r;pos[r]=0;
  addBfsRelabellings(0,1,bit(r));
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(++nodes>nodeCap){cerr<<"core node cap; incomplete"<<endl;exit(2);}
 if(nodes%8192==1)timeCheck();
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}

 B prohibited=bit(u),frontier=prohibited;
 for(int d=0;d<3;d++){
  B next=0;
  for(B z=frontier;z;)next|=g[take(z)];
  frontier=next&~prohibited;prohibited|=frontier;
 }
 
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++){link(0,u);link(u,2*u+2);link(u,2*u+3);}
 generate(4,5,10);
}

Code encode(const array<int,18>& p){
 Code c;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[p[i]]&bit(p[j]))c.set(slot[i][j]);
 return c;
}
vector<array<int,18>> automorphisms(){
 array<int,18> p{};
 iota(p.begin(),p.end(),0);
 Code id=encode(p);
 vector<array<int,18>> ans;
 auto orders=[&](auto&&self,int i,int next,B known)->void{
  if(i==n){if(encode(p)==id)ans.push_back(p);return;}
  array<int,3> fresh{};int k=0;
  for(B s=g[p[i]]&~known;s;)fresh[k++]=take(s);
  B nk=known|g[p[i]];
  do {
   for(int j=0;j<k;j++)p[next+j]=fresh[j];
   self(self,i+1,next+k,nk);
  }while(next_permutation(fresh.begin(),fresh.begin()+k));
 };
 for(int root=0;root<n;root++){p[0]=root;orders(orders,0,1,bit(root));}
 assert(!ans.empty());
 return ans;
}

template<int V> using Adj=array<B,V>;
template<int V> Adj<V> adjacency(const vector<E>& edges){
 Adj<V> A{};
 for(auto [x,y]:edges){
  assert(0<=x&&x<y&&y<V&&!(A[x]&bit(y)));
  A[x]|=bit(y);A[y]|=bit(x);
 }
 for(B a:A)assert(popcount(a)==3);
 return A;
}

template<int V> int cutClass(const vector<E>& edges,B triangles=0){
 auto A=adjacency<V>(edges);
 const auto toggle=[&](int k){auto [u,v]=edges[k];A[u]^=bit(v);A[v]^=bit(u);};
 const auto reach=[&](){
  B seen=1,q=1;
  while(q){B z=A[take(q)]&~seen;q|=z;seen|=z;}
  return seen;
 };
 assert(reach()==bit(V)-1);
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  if(reach()!=bit(V)-1)return 1;
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   if(reach()!=bit(V)-1)return 2;
   toggle(j);
  }
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   for(int k=j+1;k<int(edges.size());k++){
    toggle(k);B side=reach();toggle(k);
    int nn=popcount(side);
    if(nn>1&&nn<V-1){
     if(triangles&&min(nn,V-nn)==3){
      if(nn>V/2)side^=bit(V)-1;
      if((side&triangles)==side)continue;
     }
     return 3;
    }
   }
   toggle(j);
  }
  toggle(i);
 }
 return 4;
}
int literalCoreCut(const vector<E>& E0){
 int best=4;
 for(B A=1;A<bit(n)-1;A+=2){
  const int s=popcount(A);
  if(s==1||s==n-1)continue;
  int cut=0;
  for(auto[u,v]:E0)cut+=bool(A&bit(u))!=bool(A&bit(v));
  best=min(best,cut);
 }
 return best;
}
template<int V> vector<B> trianglesOf(const Adj<V>& A){
 vector<B> ts;
 for(int a=0;a<V;a++)for(B bs=A[a]&~(bit(a+1)-1);bs;){
  const int b=take(bs);
  for(B cs=A[a]&A[b]&~(bit(b+1)-1);cs;)
   ts.push_back(bit(a)|bit(b)|bit(take(cs)));
 }
 sort(ts.begin(),ts.end());return ts;
}
struct Expanded{vector<E> edges;uint64_t eligible;};
Expanded expand(const vector<E>& E0,B t,bool literalCut){
 const auto A=adjacency<n>(E0);
 array<array<int,n>,n> port{};
 for(auto& a:port)a.fill(-1);
 array<int,N> retract{};
 iota(retract.begin(),retract.end(),0);
 vector<B> expectedTriangles;
 vector<E> E1;
 int z=n;
 for(B q=t;q;){
  const int i=take(q);
  array<int,3> a{i,z,z+1};
  retract[z]=retract[z+1]=i;z+=2;
  expectedTriangles.push_back(bit(a[0])|bit(a[1])|bit(a[2]));
  for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)E1.emplace_back(a[j],a[k]);
  B nbr=A[i];for(int v:a){assert(nbr);const int x=take(nbr);assert(0<=x&&x<n);port[i][x]=v;}
  assert(!nbr);
 }
 assert(z==N&&expectedTriangles.size()==2);
 for(auto [u,v]:E0){
  int x=(t&bit(u))?port[u][v]:u,y=(t&bit(v))?port[v][u]:v;
  assert(x>=0&&y>=0&&x!=y);
  E1.emplace_back(min(x,y),max(x,y));
 }
 sort(E1.begin(),E1.end());
 assert(E1.size()==33);
 const auto Eadj=adjacency<N>(E1);
 sort(expectedTriangles.begin(),expectedTriangles.end());
 assert(trianglesOf<N>(Eadj)==expectedTriangles);
 // Independent literal contraction and markability audit from the
 // validated expanded triangles, not from the construction map.
 vector<B> literal;
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(Eadj[a]&bit(b))
  for(int c=b+1;c<N;c++)if((Eadj[a]&bit(c))&&(Eadj[b]&bit(c)))literal.push_back(bit(a)|bit(b)|bit(c));
 assert(literal.size()==2);
 array<int,N> map{};
 iota(map.begin(),map.end(),0);
 B sterile=0;
 for(B tri:literal){
  assert(!(sterile&tri));sterile|=tri;
  const int center=countr_zero(tri);
  for(B q=tri;q;)map[take(q)]=center;
 }
 assert(map==retract);
 vector<E> back;
 uint64_t eligible=0;
 for(int j=0;j<33;j++){
  const auto[u,v]=E1[j];
  if(map[u]==map[v])continue;
  assert(!(sterile&bit(u))||!(sterile&bit(v)));
  if(!(sterile&(bit(u)|bit(v))))eligible|=uint64_t(1)<<j;
  back.emplace_back(min(map[u],map[v]),max(map[u],map[v]));
 }
 sort(back.begin(),back.end());assert(back==E0&&popcount(eligible)==21);
 if(literalCut)assert(cutClass<N>(E1,sterile)==4);
 return {E1,eligible};
}


template<int V> int literalSquares(const Adj<V>& G){
 int twice=0;
 for(int i=0;i<V;i++)for(int j=i+1;j<V;j++){
  const int k=popcount(G[i]&G[j]);twice+=k*(k-1)/2;
 }
 assert(twice%2==0);return twice/2;
}
int main(int argc,char**argv){
 assert(argc==2&&string(argv[1])=="--dump");
 seen.init();generateSeeds();
 assert(seeds.size()==455&&seen.size()==1116304&&nodes==36387287);
 cout<<"girth at least 5 order "<<n<<" connected simple cubic "<<seeds.size()<<" BFS codes "<<seen.size()
     <<" row-completion nodes "<<nodes<<endl;
 seen.clear();
 uint64_t raw=0,orbits=0,activeCore=0,triangleFree=0,literalCuts=0,burnside=0,autTotal=0,squareAudits=0;
 array<uint64_t,5> cuts{},coreAudits{};
 for(int cid=0;cid<int(seeds.size());cid++){
  if(cid%128==0)timeCheck();
  const auto& E0=seeds[cid];
  const auto A=adjacency<n>(E0);
  assert(trianglesOf<n>(A).empty()&&literalSquares<n>(A)==0);
  const int cuts0=cutClass<n>(E0);
  ++cuts[cuts0];
  if(coreAudits[cuts0]<3){
   assert(literalCoreCut(E0)==cuts0);++coreAudits[cuts0];
  }
  if(cuts0!=4)continue;
  fill(begin(g),end(g),0);fill(begin(degs),end(degs),0);
  for(auto [u,v]:E0)link(u,v);
  ++triangleFree;
  const auto G=automorphisms();
  autTotal+=G.size();
  uint64_t first=0,total=0,fixed=0;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   const B t=bit(i)|bit(j);
   if(g[i]&bit(j))continue;
   ++first;
   bool can=true;
   for(const auto& p:G){
    const B image=bit(p[i])|bit(p[j]);
    fixed+=image==t;can&=image>=t;
   }
   if(!can)continue;
   ++total;
   if(orbits==typeCap){cerr<<"expansion cap; incomplete"<<endl;return 2;}
   if(orbits%512==0)timeCheck();
   const bool direct=orbits%257==0;
   const auto expanded=expand(E0,t,direct);
   literalCuts+=direct;
   assert(literalSquares<N>(adjacency<N>(expanded.edges))==0);++squareAudits;
   cout<<"type "<<orbits<<" core "<<cid<<" centers "<<t<<" eligible "<<expanded.eligible<<" :";
   for(auto[u,v]:expanded.edges)cout<<" "<<u<<"-"<<v;
   cout<<'\n';
   ++orbits;
  }
  assert(fixed==G.size()*total);
  ++burnside;raw+=first;activeCore+=total!=0;
 }
 assert((cuts==array<uint64_t,5>{0,0,0,1,454}));
 assert((coreAudits==array<uint64_t,5>{0,0,0,1,3}));
 assert(triangleFree==cuts[4]&&squareAudits==orbits&&activeCore==454);
 assert(raw==57204&&orbits==42122&&autTotal==1121&&burnside==454&&literalCuts==164);
 timeCheck();
 cout<<"cuts one two nontrivial-three cyclic4";
 for(int i=1;i<=4;i++)cout<<" "<<cuts[i];
 cout<<" literal core cut audits "<<accumulate(coreAudits.begin(),coreAudits.end(),0)<<endl;
 cout<<"cores cyclic4 "<<cuts[4]<<" active "<<activeCore<<" raw independent pairs "<<raw
     <<" expansion types "<<orbits<<" automorphisms "<<autTotal
     <<" Burnside audits "<<burnside<<" literal expanded-cut checks "<<literalCuts
     <<" square-free expansion audits "<<squareAudits<<" raw six-mark upper bound "<<orbits*54264<<endl;
}
