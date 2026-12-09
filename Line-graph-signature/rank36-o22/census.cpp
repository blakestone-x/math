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
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=22,marks=6;
B g[n]{};
int degs[n]{};

struct Code {
 array<uint64_t,4> z{};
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
int slot[n][n],order[n],pos[n];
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
 B prohibited=bit(u),front=prohibited;
 for(int d=0;d<4;d++){
  B next=0;
  for(B q=front;q;)next|=g[take(q)];
  front=next&~prohibited;
  prohibited|=front;
 }
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))){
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
 assert(argc==1||(argc==2&&string(argv[1])=="--dump"));
 generateSeeds();
 cout<<"girth>=6 seeds "<<seeds.size()<<" BFS codes "<<seen.size()<<endl;
 assert(seeds.size()==385&&seen.size()==3850464);
 array<array<int,5>,n+1> count{};
 int eligible=0;
 for(int i=0;i<int(seeds.size());i++){
  const auto& K=seeds[i];
  auto [g,c]=classify(K);
  assert(g==6&&c==4);
  ++count[g][c];
  if(c==4)++eligible;
  if(argc==2){
   cout<<"seed "<<i<<" girth "<<g<<" cut "<<c<<" :";
   for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;
   cout<<"\n";
  }
 }
 for(int g=6;g<=n;g++)if(accumulate(count[g].begin(),count[g].end(),0)){
  cout<<"girth "<<g<<" cut bins";
  for(int c=1;c<=4;c++)cout<<" "<<count[g][c];
  cout<<endl;
 }
 uint64_t masks=1;
 for(int i=1;i<=marks;i++)masks=masks*(3*n/2-i+1)/i;
 assert(eligible==385&&masks==1107568&&eligible*masks==426413680);
 cout<<"eligible "<<eligible<<" masks-per-seed "<<masks<<" eligible-masks "<<eligible*masks<<endl;
}
