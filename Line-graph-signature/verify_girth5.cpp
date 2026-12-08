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

int n,marks;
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
 for(int r=0;r<n;r++) {
  order[0]=r;pos[r]=0;
  addBfsRelabellings(0,1,bit(r));
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}
 B prohibited=bit(u)|g[u];
 for(B a=g[u];a;){int x=take(a);prohibited|=g[x];for(B b=g[x];b;) prohibited|=g[take(b)];}
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++) {
  link(0,u);link(u,2*u+2);link(u,2*u+3);
 }
 generate(4,5,10);
}

// Enumerate every ordinary perfect and near-perfect matching once per seed.
vector<B> perfect,oneShort;
vector<pair<int,int>> inc[18];
void ordinaryMatch(B v,B e,int miss) {
 if(!v){if(miss==0)perfect.push_back(e);else if(miss==2)oneShort.push_back(e);return;}
 int u=take(v);
 if(miss<2)ordinaryMatch(v,e,miss+1);
 for(auto [w,i]:inc[u])if(v&bit(w))ordinaryMatch(v^bit(w),e|bit(i),miss);
}

struct Link {int a,b; B nodes;};
struct Forest {B used=0; array<B,7> part{};int k=0;};
B adj[24];
vector<Link> links;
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
bool exact(int i,int k,const Forest& f) {
 if(!k)return true;
 if(i+k>int(links.size()))return false;
 for(int j=i;j+k<=int(links.size());j++){
  Forest a;
  if(extend(f,a,links[j])&&exact(j+1,k-1,a))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
array<uint64_t,3> greedy,depth,fail,tests;
int verifyEvery;
bool cert(const vector<E>& K,B mask,int d) {
 fill(adj,adj+n+marks,0);
 links.clear();
 auto add=[&](int a,int b) {adj[a]|=bit(b);adj[b]|=bit(a);links.push_back({a,b,bit(a)|bit(b)});};
 int t=n;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mask&bit(i)){add(a,t);add(t++,b);}
  else add(a,b);
 }
 assert(t==n+marks);
 int perm[40];
 iota(perm,perm+links.size(),0);
 stable_sort(perm,perm+links.size(),[](int a,int b){
  int da=popcount(adj[links[a].a])+popcount(adj[links[a].b]);
  int db=popcount(adj[links[b].a])+popcount(adj[links[b].b]);
  return da<db;
 });
 uint32_t r=0xf81af2b7;
 for(int attempt=0;attempt<10;attempt++) {
  Forest before;
  int k=0;
  for(int j=0;j<int(links.size());j++) {
   Forest after;
   if(!extend(before,after,links[perm[j]]))continue;
   before=after;
   if(++k==7){
    // Redundant component flood-fill check on every successful greedy witness.
    B left=before.used;int ne=0,nc=0;
    for(B m=left;m;){ne+=popcount(adj[take(m)]&left);}
    while(left){
     ++nc;
     B todo=bit(take(left));
     while(todo){B reach=adj[take(todo)]&left;todo|=reach;left^=reach;}
    }
    assert(ne==2*(14-nc));
    ++greedy[d];return true;
   }
  }
  for(int i=int(links.size())-1;i>0;i--)swap(perm[i],perm[rnd(r)%(i+1)]);
 }
 if(exact(0,7,Forest{})){++depth[d];return true;}
 ++fail[d];return false;
}
B nextmask(B b) {
 B f=b&-b,r=b+f;
 return (((r^b)>>2)/f)|r;
}
bool disjointOne(const vector<B>& l,B mask) {
 for(B g:l)if(!(g&mask))return true;
 return false;
}
int main(int argc,char** argv) {
 n=argc>1?stoi(argv[1]):16;
 assert(n==16||n==18);
 marks=15-n/2;
 // Minimum checked deficiency: 0 = all, 2 = no 2-factor, 4 = deficiency at least four.
 verifyEvery=argc>2?stoi(argv[2]):4;
 assert(verifyEvery==0||verifyEvery==2||verifyEvery==4);
 generateSeeds();
 cerr<<"girth>=5 seeds "<<n<<" : "<<seeds.size()<<" ; BFS codes "<<seen.size()<<endl;
 assert(seeds.size()==size_t(n==16?49:455));
 uint64_t total=0;
 int seed=0;
 for(auto& K:seeds){
  perfect.clear();oneShort.clear();
  for(int i=0;i<n;i++)inc[i].clear();
  for(int i=0;i<int(K.size());i++){
   auto [u,v]=K[i];inc[u].emplace_back(v,i);inc[v].emplace_back(u,i);
  }
  ordinaryMatch(bit(n)-1,0,0);
  ++seed;

  for(B mask=bit(marks)-1;mask<bit(K.size());mask=nextmask(mask)){
   ++total;
   int d=disjointOne(perfect,mask)?0:disjointOne(oneShort,mask)?1:2;
   ++tests[d];
   if(2*d<verifyEvery)continue;
   if(!cert(K,mask,d)){
    cout<<"FAIL seed "<<seed<<" mask "<<mask;
    for(auto [x,y]:K)cout<<" "<<x<<"-"<<y;
    cout<<endl;return 1;
   }
  }
  if(n==18&&seed%100==0)cerr<<"completed seeds "<<seed<<endl;
 }
 if(n==18){
  assert(total==134684550);
  assert((tests==array<uint64_t,3>{97590611,37071558,22381}));
  for(int d=0;d<3;d++)assert(greedy[d]+depth[d]==(2*d>=verifyEvery?tests[d]:0));
 }
 if(n==16){
  assert(total==16959096);
  assert((tests==array<uint64_t,3>{7503588,9364926,90582}));
  for(int d=0;d<3;d++)assert(greedy[d]+depth[d]==(2*d>=verifyEvery?tests[d]:0));
 }
 cout<<"n="<<n<<" seeds="<<seeds.size()<<" masks="<<total<<endl;
 for(int d=0;d<3;d++)cout<<(d==2?"def>=4":"def="+to_string(2*d))<<" "<<tests[d]
      <<" greedy="<<greedy[d]<<" exact="<<depth[d]<<" fail="<<fail[d]<<endl;
}
