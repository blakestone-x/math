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

constexpr int n=14,N=22;
constexpr uint64_t nodeCap=30'000'000,codeCap=200'000,typeCap=100'000;
const auto clock0=chrono::steady_clock::now();
uint64_t nodes=0;
void timeCheck(){
 if(chrono::steady_clock::now()-clock0>=chrono::seconds(10)){cerr<<"wall cap; incomplete"<<endl;exit(2);}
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
unordered_set<Code,Hash> seen;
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
 if(seeds.size()>509){cerr<<"core cap; incomplete"<<endl;exit(2);}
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
 B prohibited=bit(u)|g[u];
 
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++)link(0,u);
 generate(1,2,4);
}

Code encode(const array<int,14>& p){
 Code c;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[p[i]]&bit(p[j]))c.set(slot[i][j]);
 return c;
}
vector<array<int,14>> automorphisms(){
 array<int,14> p{};
 iota(p.begin(),p.end(),0);
 Code id=encode(p);
 vector<array<int,14>> ans;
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
template<int V> bool threeConnected(const vector<E>& edges){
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
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   if(reach()!=bit(V)-1)return false;
   toggle(j);
  }
  toggle(i);
 }
 return true;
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
struct Expanded{vector<E> edges;B eligible;};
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
 assert(z==N&&expectedTriangles.size()==4);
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
 assert(literal.size()==4);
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
 B eligible=0;
 for(int j=0;j<33;j++){
  const auto[u,v]=E1[j];
  if(map[u]==map[v])continue;
  assert(!(sterile&bit(u))||!(sterile&bit(v)));
  if(!(sterile&(bit(u)|bit(v))))eligible|=bit(j);
  back.emplace_back(min(map[u],map[v]),max(map[u],map[v]));
 }
 sort(back.begin(),back.end());assert(back==E0&&popcount(eligible)==9);
 if(literalCut)assert(threeConnected<N>(E1));
 return {E1,eligible};
}
int main(int argc,char**argv){
 assert(argc==2&&string(argv[1])=="--dump");
 generateSeeds();
 assert(seeds.size()==509&&seen.size()==167234&&nodes==2862428);
 cout<<"core order "<<n<<" connected simple cubic "<<seeds.size()<<" BFS codes "<<seen.size()
     <<" row-completion nodes "<<nodes<<endl;
 uint64_t allRaw=0,allOrbits=0,eligibleCore=0,eligibleRaw=0,eligibleOrbit=0;
 uint64_t activeCore=0,triangleFree=0,literalCuts=0,burnside=0,autTotal=0;
 for(int cid=0;cid<int(seeds.size());cid++){
  const auto& E0=seeds[cid];
  fill(begin(g),end(g),0);fill(begin(degs),end(degs),0);
  for(auto [u,v]:E0)link(u,v);
  const bool eligible=threeConnected<n>(E0);eligibleCore+=eligible;
  const auto T=trianglesOf<n>(adjacency<n>(E0));
  const auto G=automorphisms();
  autTotal+=G.size();
  uint64_t raw=0,orbit=0,fixed=0;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
   const B t=bit(i)|bit(j)|bit(k)|bit(l);
   if((g[i]|g[j]|g[k]|g[l])&t)continue;
   if(any_of(T.begin(),T.end(),[&](B s){return !(s&t);}))continue;
   ++raw;
   bool canonical=true;
   for(const auto& p:G){
    const B image=bit(p[i])|bit(p[j])|bit(p[k])|bit(p[l]);
    fixed+=image==t;
    if(image<t)canonical=false;
   }
   if(!canonical)continue;
   ++orbit;
   if(!eligible)continue;
   if(eligibleOrbit==typeCap){cerr<<"expansion cap; incomplete"<<endl;return 2;}
   if(eligibleOrbit%512==0)timeCheck();
   const bool direct=eligibleOrbit%257==0;
   const auto expanded=expand(E0,t,direct);
   literalCuts+=direct;
   triangleFree+=T.empty();
   cout<<"type "<<eligibleOrbit<<" core "<<cid<<" centers "<<t<<" eligible "<<expanded.eligible<<" :";
   for(auto[u,v]:expanded.edges)cout<<" "<<u<<"-"<<v;
   cout<<'\n';
   ++eligibleOrbit;
  }
  assert(fixed==G.size()*orbit);
  ++burnside;
  allRaw+=raw;allOrbits+=orbit;
  if(eligible){eligibleRaw+=raw;activeCore+=orbit!=0;}
 }
 timeCheck();
 assert(allRaw==50515&&allOrbits==26584&&autTotal==3259&&burnside==509);
 assert(eligibleCore==341&&activeCore==341&&eligibleRaw==38612&&eligibleOrbit==22568);
 assert(triangleFree==7076&&literalCuts==88);
 cout<<"all cores before cuts raw quads "<<allRaw<<" expansion orbits "<<allOrbits
     <<" automorphisms "<<autTotal<<" Burnside audits "<<burnside<<endl;
 cout<<"3-edge-connected cores "<<eligibleCore<<" active "<<activeCore<<" raw quads "<<eligibleRaw
     <<" expansion types "<<eligibleOrbit<<" triangle-free cores-orbits "<<triangleFree
     <<" literal expanded-cut checks "<<literalCuts<<" raw mask count "<<eligibleOrbit*84<<endl;
}
