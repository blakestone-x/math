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

int n=10;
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

struct Module {
 B A[12]{};
 int index[12][12]{},m=0;
 B allowed=(B(1)<<12)-1,conf[12]{};
 Module(const vector<E>& edges,int apex){
  for(auto&row:index)fill(begin(row),end(row),-1);
  int eport=9;
  for(auto[u,v]:edges){
   if(u==apex||v==apex){
    int a=u^v^apex;a-=a>apex;
    A[a]|=bit(eport);A[eport++]|=bit(a);
   } else {
    u-=u>apex;v-=v>apex;
    A[u]|=bit(v);A[v]|=bit(u);index[u][v]=index[v][u]=m++;
   }
  }
  assert(m==12&&eport==12);
 }
 bool triangleFreeConnected() const {
  constexpr B core=(B(1)<<9)-1;
  B reach=1,front=1;
  while(front){
   B nb=0;
   for(B x=front;x;)nb|=A[take(x)]&core;
   front=nb&~reach;reach|=front;
  }
  if(reach!=core)return false;
  for(int u=0;u<9;u++)for(B a=A[u]&core;a;)if(A[u]&A[take(a)]&core)return false;
  return true;
 }
 void ban(int a,int b){
  if(a<0||b<0)return;
  assert(a!=b);
  conf[a]|=bit(b);conf[b]|=bit(a);
 }
 template<size_t p> bool scope(const array<int,p>& v,array<int,p>& in,array<int,p>& ext){
  B ports=0;
  for(size_t j=0;j<p;j++){
   int a=v[j],b=v[(j+1)%p],z=v[(j+p-1)%p];
   in[j]=index[a][b];assert(in[j]>=0);
   B n=A[a]&~(bit(b)|bit(z));assert(popcount(n)==1);
   int w=take(n);
   if(ports&bit(w))return false;
   ports|=bit(w);ext[j]=index[a][w];
  }
  return true;
 }
 bool filters(){
  constexpr B core=(B(1)<<9)-1;
  for(int r=0;r<9;r++){
   B above=core&~(bit(r+1)-1);
   for(B x=A[r]&above;x;){
    int v=take(x);
    B later=core&~(bit(v+1)-1);
    for(B y=A[v]&above;y;){
     int a=take(y);
     for(B z=A[a]&A[r]&later;z;){
      int w=take(z);
      array<int,4> c{r,v,a,w},in{},ext{};
      if(!scope(c,in,ext))return false;
      for(int i:in)allowed&=~bit(i);
      ban(ext[0],ext[2]);ban(ext[1],ext[3]);
     }
     for(B y2=A[a]&above&~bit(v);y2;){
      int b=take(y2);
      for(B z=A[b]&A[r]&later;z;){
       int w=take(z);
       array<int,5> c{r,v,a,b,w},in{},ext{};
       if(!scope(c,in,ext))continue;
       for(int i=0;i<5;i++){
        for(int j=i+1;j<5;j++)ban(in[i],in[j]);
        for(int off:{0,1,3})ban(in[i],ext[(i+off)%5]);
       }
      }
     }
    }
   }
  }
  return true;
 }
 bool admissible(B a) const {
  if(a&~allowed)return false;
  for(B u=a;u;)if(conf[take(u)]&a)return false;
  return true;
 }
};
using Edge=pair<int,int>;
using Profile=array<vector<pair<int,int>>,8>;
struct Graph {int n=3;vector<Edge> e;};
struct Dsu {
 int p[22];Dsu(int n){iota(p,p+n,0);}
 int rt(int u){while(p[u]!=u)u=p[u];return u;}
 bool join(int u,int v){u=rt(u);v=rt(v);if(u==v)return false;p[v]=u;return true;}
};
struct Evaluator {
 const Graph&G;vector<unsigned> adj;vector<unsigned char> seen;array<array<int,64>,8> rows;
 explicit Evaluator(const Graph& g):G(g),adj(g.n),seen(1u<<g.n){
  for(auto &r:rows)r.fill(-100);
  for(auto [u,v]:G.e){adj[u]|=1u<<v;adj[v]|=1u<<u;}
 }
 void dfs(unsigned free,unsigned used){
  if(free){
    const int u=__builtin_ctz(free);free^=1u<<u;
    dfs(free,used);
    for(unsigned a=free&adj[u];a;a&=a-1){const unsigned b=a&-a;dfs(free^b,used|(1u<<u)|b);}
    return;
  }
  if(seen[used])return;
  seen[used]=1;int s=__builtin_popcount(used)/2;
  for(int ext=0;ext<8;ext++)if(!(ext&used)){
    unsigned sel=used|ext;Dsu d(G.n);bool ok=true;
    for(auto [u,v]:G.e)if((sel>>u&1u)&&(sel>>v&1u)&&!d.join(u,v)){ok=false;break;}
    if(!ok)continue;
    unsigned key=(used&7u)<<3;int t=0;
    for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
      if((sel>>i&1u)&&(sel>>j&1u)&&d.rt(i)==d.rt(j))key|=1u<<t;
      t++;
    }
    rows[ext][key]=max(rows[ext][key],s);
  }
 }
 Profile run(){
  dfs((1u<<G.n)-1,0);Profile t;
  for(int i=0;i<8;i++)for(int k=0;k<64;k++)if(rows[i][k]>=0)t[i].emplace_back(k,rows[i][k]);
  return t;
 }
};
bool gain(const Profile&A,const Profile&B){
 for(int e=0;e<8;e++)for(auto[a,x]:A[e]){
  bool ok=false;for(auto[b,y]:B[e])if((b&~a)==0&&y>=x+1){ok=true;break;}
  if(!ok)return false;
 }
 return true;
}
vector<Profile> stars(int q){
 vector<Profile> ans;
 for(int a=0;a<=q;a++)for(int b=0;b<=q-a;b++){
  const int c=q-a-b;const int w[3]={a,b,c};
  Graph g;g.n=4;
  for(int j=0;j<3;j++){
   int u=j;for(int i=0;i<w[j];i++){g.e.emplace_back(u,g.n);u=g.n++;}
   g.e.emplace_back(u,3);
  }
  ans.emplace_back(Evaluator(g).run());
 }
 return ans;
}

void trial(const vector<E>& E,int apex,B mask){
 vector<Edge> inside;
 Graph M;M.n=12;
 auto idx=[&](int u){return u+(u<apex?3:2);};
 int ports=0;
 for(auto [u,v]:E){
  if(u==apex||v==apex)M.e.emplace_back(ports++,idx(u^v^apex));
  else inside.emplace_back(idx(u),idx(v));
 }
 assert(ports==3&&inside.size()==12);
 for(int j=0;j<12;j++){
  auto [a,b]=inside[j];
  if(mask&bit(j)){M.e.emplace_back(a,M.n);a=M.n++;}
  M.e.emplace_back(a,b);
 }
 auto P=Evaluator(M).run();
 for(int q=7;q<=8;q++){
  int hit=0;
  for(const auto&T:stars(q))hit+=gain(T,P);
  assert(hit==(q==7?36:45));
  cout<<"local transfer q "<<q<<" passing tree profiles "<<hit<<endl;
 }
}
int main(){
 generateSeeds();assert(seeds.size()==19);
 int all=0,noTriangles=0,noRepeatedSquare=0,maxMark=0,nWith5=0;
 uint64_t tot5=0;
 array<int,13> byMax{};
 for(int i=0;i<int(seeds.size());i++){
  const auto&E=seeds[i];
  for(int apex=0;apex<10;apex++){
   all++;
   Module M(E,apex);
   if(!M.triangleFreeConnected())continue;
   noTriangles++;
   if(!M.filters())continue;
   noRepeatedSquare++;
   int m=0;uint64_t number=0;
   for(B a=0;a<bit(12);a++)if(M.admissible(a)){
    int k=popcount(a);m=max(m,k);
    number+=k>=5;
    if(k>=5){assert(i==12&&apex==0&&a==31);cout<<"marked-internal-bit-mask "<<a<<endl;trial(E,apex,a);}
   }
   if(number){
    nWith5++;
    if(nWith5<=3){
     cout<<"sole high-mark local fixture "<<i<<" apex "<<apex<<" max "<<m<<" edges";
     for(auto[u,v]:E)cout<<" "<<u<<"-"<<v;
     cout<<endl;
    }
   }
   tot5+=number;byMax[m]++;maxMark=max(maxMark,m);
  }
 }
 assert(all==190&&noTriangles==71&&noRepeatedSquare==56&&maxMark==5&&nWith5==1&&tot5==1);
 assert((byMax==array<int,13>{0,15,34,4,2,1,0,0,0,0,0,0,0}));
 cout<<"completed roots "<<all<<" triangle-free connected "<<noTriangles<<" valid squares "<<noRepeatedSquare
     <<" maximum "<<maxMark<<" roots with >=5 "<<nWith5<<" masks >=5 "<<tot5<<endl;
 cout<<"max histogram";for(int j:byMax)cout<<" "<<j;cout<<endl;
}
