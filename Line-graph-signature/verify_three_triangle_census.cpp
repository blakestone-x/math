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

constexpr int n=14;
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
int main(){
 generateSeeds();
 assert(seeds.size()==509);
 cout<<"seed14 "<<seeds.size()<<" BFS codes "<<seen.size()<<endl;
 uint64_t raw=0,orbits=0,active=0,noTriangle=0,rawNoTriangle=0;
 for(const auto&E:seeds){
  fill(begin(g),end(g),0);
  fill(begin(degs),end(degs),0);
  for(auto [a,b]:E)link(a,b);
  vector<B> triangles;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)
   if((g[i]&bit(j))&&(g[i]&bit(k))&&(g[j]&bit(k)))
    triangles.push_back(bit(i)|bit(j)|bit(k));
  vector<array<int,14>> A=automorphisms();
  uint64_t local=0;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   B v=bit(i)|bit(j)|bit(k);
   if((g[i]|g[j]|g[k])&v)continue;
   bool hits=true;
   for(B t:triangles)if(!(t&v)){hits=false;break;}
   if(!hits)continue;
   raw++;rawNoTriangle+=triangles.empty();
   bool canonical=true;
   for(const auto&a:A)if((bit(a[i])|bit(a[j])|bit(a[k]))<v){canonical=false;break;}
   if(canonical){orbits++;local++;noTriangle+=triangles.empty();}
  }
  active+=local>0;
 }
 assert(seen.size()==167234&&active==491&&raw==39756&&orbits==20864);
 assert(rawNoTriangle==16940&&noTriangle==7403&&orbits*792==16524288);
 cout<<"active="<<active<<" raw-independent-transversal-triples="<<raw
     <<" orbits="<<orbits<<" raw-triangle-free-contracted="<<rawNoTriangle
     <<" orbits-triangle-free-contracted="<<noTriangle
     <<" raw-mark-upper-bound="<<orbits*792<<endl;
}
