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

int n=18,marks=8,minGirth;
bool triangleRoot;
B g[26]{};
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
B reach(const vector<E>& K,int i=-1,int j=-1,int k=-1){
 B seen=1,old=0;
 while(old!=seen){
  old=seen;
  for(int p=0;p<int(K.size());p++)if(p!=i&&p!=j&&p!=k){
   auto [a,b]=K[p];B e=bit(a)|bit(b);if(e&seen)seen|=e;
  }
 }
 return seen;
}

int main(){
 minGirth=5;generateSeeds();assert(seeds.size()==455);
 int cyc4=0,above=0;
 for(int z=0;z<int(seeds.size());z++){
  const auto& K=seeds[z];int m=int(K.size());bool bad=false;assert(m==27);
  for(int i=0;i<m;i++)if(popcount(reach(K,i))<18)bad=true;
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(popcount(reach(K,i,j))<18)bad=true;
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++){int s=popcount(reach(K,i,j,k));if(s>1&&s<17)bad=true;}
  if(bad)continue;
  array<B,18> adj{};for(auto [u,v]:K){adj[u]|=bit(v);adj[v]|=bit(u);}
  bool penta=false;
  for(int a=0;a<18;a++)for(B y=adj[a];y;){int b=take(y);if(b<=a)continue;
   for(B z=adj[b]&~bit(a);z;){int c=take(z);if(c<=a)continue;
    for(B q=adj[c]&~(bit(a)|bit(b));q;){int d=take(q);if(d<=a)continue;
     B x=adj[d]&adj[a]&~(bit(b)|bit(c));for(;x;){int e=take(x);if(e>a)penta=true;}
  }}}
  cyc4++;if(!penta)above++;
  cout<<"SEED "<<z<<" "<<(penta?5:6);for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;cout<<"\n";
 }
 assert(cyc4==454);
 cout<<"total "<<seeds.size()<<" cyc4 "<<cyc4<<" girth5 "<<cyc4-above<<" girth>=6 "<<above<<endl;
}
