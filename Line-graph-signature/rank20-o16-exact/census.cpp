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
constexpr int goal=8;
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
 for(B q=g[u];q;) prohibited|=g[take(q)];
 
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
 n=16;generateSeeds();assert(seeds.size()==792);
 int triFree=0,bridgeless=0,e3c=0,cyc4=0,squares=0;
 for(int z=0;z<int(seeds.size());z++){
  const auto& K=seeds[z]; int m=int(K.size());assert(m==24);
  array<B,16> adj{};
  for(auto [a,b]:K){adj[a]|=bit(b);adj[b]|=bit(a);}
  bool tri=false;for(auto [a,b]:K)if(adj[a]&adj[b])tri=true;
  if(tri)continue;
  triFree++;
  bool bridge=false;for(int i=0;i<m;i++)if(popcount(reach(K,i))<n)bridge=true;
  if(bridge)continue;
  bridgeless++;
  bool t2=false;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(popcount(reach(K,i,j))<n)t2=true;
  if(t2)continue;
  e3c++;
  bool n3=false;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++){int x=popcount(reach(K,i,j,k));if(1<x&&x<n-1)n3=true;}
  if(n3)continue;
  cyc4++;
  bool sq=false;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(popcount(adj[i]&adj[j])>=2)sq=true;
  if(sq)squares++;
  cout<<"SEED "<<z<<" "<<(sq?4:5);for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;cout<<endl;
 }
 cout<<"total "<<seeds.size()<<" triangle_free "<<triFree<<" bridgeless "<<bridgeless<<" three_edge_connected "<<e3c<<" cyclically4 "<<cyc4<<" square_bearing "<<squares<<" no_square "<<cyc4-squares<<" BFS "<<seen.size()<<endl;
}
