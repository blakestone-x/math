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

int n,marks,minGirth;
bool triangleRoot;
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
  if(!triangleRoot) {addBfsRelabellings(0,1,bit(r));continue;}
  array<int,3> nbr{};int k=0;
  for(B q=g[r];q;)nbr[k++]=take(q);
  assert(k==3);
  for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)
   if(g[nbr[i]]&bit(nbr[j]))for(int swap=0;swap<2;swap++){
    order[1]=nbr[swap?j:i];order[2]=nbr[swap?i:j];order[3]=nbr[3-i-j];
    for(int z=1;z<=3;z++)pos[order[z]]=z;
    addBfsRelabellings(1,4,g[r]|bit(r));
   }
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN,B tri=0) {
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN,tri);return;}
 B prohibited=bit(u)|g[u];
 for(B a=minGirth>=4?g[u]:0;a;){int x=take(a);prohibited|=g[x];if(minGirth==5)for(B b=g[x];b;) prohibited|=g[take(b)];}
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  B more=0;
  if(triangleRoot){
   B c=g[u]&g[v];
   if(c){
    if(popcount(c)>1)continue;
    more=c|bit(u)|bit(v);
    if(more&tri)continue;
   }
  }
  link(u,v);generate(u,v+1,seenN+(v==seenN),tri|more);unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 if(minGirth==5){
  for(int u=1;u<=3;u++) {
   link(0,u);link(u,2*u+2);link(u,2*u+3);
  }
  generate(4,5,10);
 }else{
  for(int u=1;u<=3;u++)link(0,u);
  if(triangleRoot){link(1,2);generate(1,3,4,7u);}
  else generate(1,2,4);
 }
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
uint64_t greedy=0,depth=0,fail=0;
bool cert(const vector<E>& K,B mask) {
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
    ++greedy;return true;
   }
  }
  for(int i=int(links.size())-1;i>0;i--)swap(perm[i],perm[rnd(r)%(i+1)]);
 }
 if(exact(0,7,Forest{})){++depth;return true;}
 ++fail;return false;
}
// New scope: only colors not removed by the proved square/triangle transfers.
// opposite[i] lists decoration conflicts caused by opposite spokes of a square.
B opposite[27];
B allowed;
bool hasSquare,hasTri,adjacentTri;
array<uint64_t,8> seedKinds{};
uint64_t total=0,markedSeeds=0;
void eligible(const vector<E>& K) {
 B A[18]{};
 int ix[18][18]{};
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];A[a]|=bit(b);A[b]|=bit(a);ix[a][b]=ix[b][a]=i;
 }
 allowed=bit(K.size())-1;
 fill(begin(opposite),end(opposite),0);
 hasSquare=hasTri=adjacentTri=false;
 int inTr[27]{};
 auto ixbit=[&](int a,int b){return bit(ix[a][b]);};
 for(int a=0;a<n;a++)for(B bs=A[a]&~(bit(a+1)-1);bs;){
  int b=take(bs);
  for(B cs=A[b]&~(bit(a+1)-1);cs;){
   int c=take(cs);
   if(b<c&&(A[c]&bit(a))){
    hasTri=true;
    for(auto [x,y]:vector<E>{{a,b},{a,c},{b,c}})if(++inTr[ix[x][y]]>1)adjacentTri=true;
    for(int x:{a,b,c})for(B y=A[x];y;)allowed&=~ixbit(x,take(y));
   }
   for(B ds=(A[c]&A[a])&~(bit(b+1)-1);ds;){
    int d=take(ds);
    hasSquare=true;
    const array<int,4> q{a,b,c,d};
    int spokes[4];
    for(int i=0;i<4;i++){
     int x=q[i],y=q[(i+1)%4],z=q[(i+3)%4];
     allowed&=~ixbit(x,y);
     B nbr=A[x]&~(bit(y)|bit(z));
     assert(popcount(nbr)==1);
     spokes[i]=ix[x][countr_zero(nbr)];
    }
    for(int i=0;i<2;i++){
     opposite[spokes[i]]|=bit(spokes[i+2]);
     opposite[spokes[i+2]]|=bit(spokes[i]);
    }
   }
  }
 }
}
void colors(const vector<E>& K,B a,B c,int need) {
 if(!need){
  ++total;
  if(!cert(K,c)){
   cout<<"FAIL mask "<<c;
   for(auto [x,y]:K)cout<<" "<<x<<"-"<<y;
   cout<<endl;exit(1);
  }
  return;
 }
 while(popcount(a)>=need){
  int first=take(a);
  colors(K,a&~opposite[first],c|bit(first),need-1);
 }
}
int main(int argc,char** argv) {
 n=argc>1?stoi(argv[1]):16;
 assert(n==16||n==18);
 minGirth=argc>2?stoi(argv[2]):4;
 assert(minGirth==3||minGirth==4||minGirth==5);
 marks=15-n/2;
 triangleRoot=minGirth==3;
 generateSeeds();
 cerr<<(triangleRoot?"nonoverlapping triangle":"girth >= "+to_string(minGirth))<<" seeds "<<n<<" : "<<seeds.size()<<" ; BFS codes "<<seen.size()<<endl;
 size_t wanted=minGirth==5?(n==16?49:455):minGirth==4?(n==16?792:7805):(n==16?4060:41301);
 if(!triangleRoot)assert(seeds.size()==wanted);
 if(triangleRoot)assert(seeds.size()==size_t(n==16?2397:25781));
 seen.clear();seen.rehash(0);
 int start=argc>3?stoi(argv[3]):0, stop=argc>4?stoi(argv[4]):int(seeds.size());
 assert(0<=start&&start<=stop&&stop<=int(seeds.size()));
 for(int i=start;i<stop;i++){
  auto& K=seeds[i];
  eligible(K);
  ++seedKinds[hasTri+2*hasSquare+4*adjacentTri];
  // Run only the exact-girth class; previous replays cover girth at least five.
  if(minGirth==4&&(hasTri||!hasSquare))continue;
  // For triangles, previously verified local transfers and the adjacent-pair lemma.
  if(minGirth==3&&(!hasTri||adjacentTri))continue;
  uint64_t before=total;
  colors(K,allowed,0,marks);
  if(total>before)++markedSeeds;
  if(n==18&&i%1000==0)cerr<<"seed "<<i<<" masks "<<total<<endl;
 }
 if(start==0&&stop==int(seeds.size())&&n==16){
  if(minGirth==4){
   assert(total==8065450&&markedSeeds==579);
   assert((seedKinds==array<uint64_t,8>{49,0,743,0,0,0,0,0}));
  }
  if(minGirth==3){
   assert(total==2887283&&markedSeeds==1040);
   assert((seedKinds==array<uint64_t,8>{0,220,0,2177,0,0,0,0}));
  }
 }
 if(start==0&&stop==int(seeds.size())&&n==18&&minGirth==4){
  assert(total==162387500&&markedSeeds==7103);
  assert((seedKinds==array<uint64_t,8>{455,0,7350,0,0,0,0,0}));
 }
 if(start==0&&stop==int(seeds.size())&&n==18&&minGirth==3){
  assert(total==88053643&&markedSeeds==19487);
  assert((seedKinds==array<uint64_t,8>{0,2306,0,23475,0,0,0,0}));
 }
 assert(greedy+depth==total&&fail==0);
 cout<<"n="<<n<<" minGirth="<<minGirth<<" seed range="<<start<<".."<<stop<<" of "<<seeds.size()
     <<" with admissible colors="<<markedSeeds<<" fixtures="<<total<<endl;
 cout<<"shape bins";for(auto x:seedKinds)cout<<" "<<x;cout<<endl;
 cout<<"greedy="<<greedy<<" exact="<<depth<<" fail="<<fail<<endl;
}
