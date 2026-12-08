#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=16;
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

Code encode(const array<int,16>& p){
 Code c;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[p[i]]&bit(p[j]))c.set(slot[i][j]);
 return c;
}
vector<array<int,16>> automorphisms(){
 array<int,16> p{};
 iota(p.begin(),p.end(),0);
 Code id=encode(p);
 vector<array<int,16>> ans;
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
constexpr B ALL=(B(1)<<30)-1;
struct Seed {
 const vector<E>& edges;
 array<array<E,3>,20> inc{};
 int ix[20][20]{},d[20]{};
 B nb[20]{};
 Seed(const vector<E>& raw):edges(raw){
  for(int i=0;i<30;i++){
   auto [a,b]=edges[i];
   inc[a][d[a]++]={b,i};inc[b][d[b]++]={a,i};
   nb[a]|=bit(b);nb[b]|=bit(a);ix[a][b]=ix[b][a]=i;
  }
 }
 B internal(B a) const {
  B e=0;
  for(int j=0;j<30;j++){
   auto [u,v]=edges[j];
   if((a&bit(u))&&(a&bit(v)))e|=bit(j);
  }
  return e;
 }
};
struct Cuts {
 const Seed& G;
 int disc[20]{},low[20]{},tt=0,skip1=-1,skip2=-1,kind=0;
 vector<B> nine;
 Cuts(const Seed& g):G(g){}
 B visit(int u,int par){
  B sub=bit(u);disc[u]=low[u]=++tt;
  for(auto [v,e]:G.inc[u]){
   if(e==par||e==skip1||e==skip2)continue;
   if(!disc[v]){
    B child=visit(v,e);
    if(kind)return 0;
    sub|=child;low[u]=min(low[u],low[v]);
    if(low[v]>disc[u]){
     if(skip2<0){kind=skip1<0?1:2;return 0;}
     if(e>skip2){
      if(popcount(child)>10)child^=bit(20)-1;
      int sz=popcount(child);
      assert(sz==1||sz==3||sz==5||sz==7||sz==9);
      if(sz==5||sz==7){kind=3;return 0;}
      if(sz==9){
       B inside=G.internal(child);
       assert(popcount(inside)==12);
       nine.push_back(inside);
      }
     }
    }
   }else low[u]=min(low[u],disc[v]);
  }
  return sub;
 }
 void test(int a,int b){
  fill(begin(disc),end(disc),0);tt=0;skip1=a;skip2=b;
  B all=visit(0,-1);
  assert(kind||all==bit(20)-1);
 }
 void run(){
  test(-1,-1);
  for(int a=0;a<30&&!kind;a++)test(a,-1);
  for(int a=0;a<30&&!kind;a++)for(int b=a+1;b<30&&!kind;b++)test(a,b);
  sort(nine.begin(),nine.end());
  nine.erase(unique(nine.begin(),nine.end()),nine.end());
 }
};

struct Rules {
 B allowed=ALL,conf[30]{};
 int squares=0,pentagons=0,safePentagons=0;
 const Seed& G;
 Rules(const Seed& g):G(g){}
 void pair(int a,int b){
  assert(a!=b);
  conf[a]|=bit(b);conf[b]|=bit(a);
 }
 template<size_t k> bool scope(const array<int,k>& v,array<int,k>& in,array<int,k>& spoke){
  B ext=0,inside=0;
  for(int u:v)inside|=bit(u);
  for(size_t j=0;j<k;j++){
   int w=v[j],nx=v[(j+1)%k],pv=v[(j+k-1)%k];
   in[j]=G.ix[w][nx];
   B b=G.nb[w]&~(bit(nx)|bit(pv));
   assert(popcount(b)==1);
   int z=take(b);
   if((ext|inside)&bit(z))return false;
   ext|=bit(z);spoke[j]=G.ix[w][z];
  }
  return true;
 }
 void run(bool withPentagons){
  for(int r=0;r<20;r++){
   B above=~(bit(r+1)-1);
   for(B X=G.nb[r]&above;X;){
    int x=take(X);B later=~(bit(x+1)-1);
    for(B A=G.nb[x]&above;A;){
     int a=take(A);
     for(B Y=G.nb[a]&G.nb[r]&later;Y;){
      int y=take(Y);
      array<int,4> v{r,x,a,y},in{},spoke{};
      bool distinct=scope(v,in,spoke);
      assert(distinct); // malformed square already excluded by 1/2-cuts or a five-side 3-cut
      for(int j:in)allowed&=~bit(j);
      pair(spoke[0],spoke[2]);pair(spoke[1],spoke[3]);squares++;
     }
     if(withPentagons)for(B Bs=G.nb[a]&above&~bit(x);Bs;){
      int b=take(Bs);
      for(B Y=G.nb[b]&G.nb[r]&later;Y;){
       int y=take(Y);
       assert(y!=a&&y!=b);
       array<int,5> v{r,x,a,b,y},in{},spoke{};
       pentagons++;
       if(!scope(v,in,spoke))continue;
       safePentagons++;
       for(int j=0;j<5;j++){
        for(int k=j+1;k<5;k++)pair(in[j],in[k]);
        for(int d:{0,1,3})pair(in[j],spoke[(j+d)%5]);
       }
      }
     }
    }
   }
  }
 }
};
int binom[31][8];
struct Counter {
 const Rules& R;
 const vector<B>& nine;
 unordered_map<uint64_t,uint64_t> memo;
 Counter(const Rules& r,const vector<B>& cuts):R(r),nine(cuts){}
 uint64_t independent(B a,int k){
  if(!k)return 1;
  int n=popcount(a);
  if(n<k)return 0;
  uint64_t key=(uint64_t(a)<<3)|k;
  if(auto it=memo.find(key);it!=memo.end())return it->second;
  int degree=0,v=-1;
  for(B u=a;u;){
   int x=take(u),d=popcount(a&R.conf[x]);
   if(d>degree){degree=d;v=x;}
  }
  if(!degree)return binom[n][k];
  a^=bit(v);
  auto z=independent(a,k)+independent(a&~R.conf[v],k-1);
  memo.emplace(key,z);
  return z;
 }
 uint64_t count(B a,int k,B marked){
  if(popcount(a)<k)return 0;
  B target=0;
  int slack=31,open=0,need=0;
  for(B h:nine){
   int d=5-popcount(h&marked);
   if(d<=0)continue;
   int s=popcount(h&a)-d;
   if(s<0||d>k)return 0;
   open++;
   if(s<slack){slack=s;target=h&a;need=d;}
  }
  if(!target)return independent(a,k);
  int p=-1,degree=-1;
  for(B u=target;u;){
   int v=take(u),d=popcount(R.conf[v]&a);
   if(d>degree){degree=d;p=v;}
  }
  if(open==1&&degree==0){
   bool edgeless=true;
   for(B z=a&~target;z;)if(R.conf[take(z)]&a){edgeless=false;break;}
   if(edgeless){
    uint64_t out=0;
    int in=popcount(target),outcount=popcount(a)-in;
    for(int j=need;j<=k;j++)out+=uint64_t(binom[in][j])*binom[outcount][k-j];
    return out;
   }
  }
  a^=bit(p);
  return count(a,k,marked)+count(a&~R.conf[p],k-1,marked|bit(p));
 }
};

struct Exp { vector<E> e; B marks=0; };
Exp expand(const vector<E>& core,B T){
 int index[16]{},at[16][16]{};
 int next=0;
 for(int i=0;i<n;i++)if(!(T&bit(i)))index[i]=next++;
 assert(next==14);
 Exp out;
 auto add=[&](int u,int v){out.e.emplace_back(min(u,v),max(u,v));};
 for(B z=T;z;){
  int i=take(z),start=next;
  for(B adj=g[i];adj;){int j=take(adj);at[i][j]=next++;}
  assert(next==start+3);
  add(start,start+1);add(start+1,start+2);add(start+2,start);
 }
 for(auto[u,v]:core)add(T&bit(u)?at[u][v]:index[u],T&bit(v)?at[v][u]:index[v]);
 sort(out.e.begin(),out.e.end());
 assert(out.e.size()==30&&adjacent_find(out.e.begin(),out.e.end())==out.e.end());
 for(int i=0;i<30;i++)if(out.e[i].second<14)out.marks|=bit(i);
 assert(popcount(out.marks)==18);
 int found=0;
 Seed G(out.e);
 for(int i=0;i<20;i++)for(int j=i+1;j<20;j++)for(int k=j+1;k<20;k++)
  if((G.nb[i]&bit(j))&&(G.nb[i]&bit(k))&&(G.nb[j]&bit(k)))found++;
 assert(found==2);
 return out;
}
int main(int argc,char**argv){
 int stride=argc>1?stoi(argv[1]):1;
 assert(stride>=1);
 generateSeeds();assert(seeds.size()==4060&&seen.size()==3311918);
 cerr<<"core16 "<<seeds.size()<<" BFS codes "<<seen.size()<<endl;
 seen.clear();seen.rehash(0);
 binom[0][0]=1;
 for(int s=1;s<=30;s++){
  binom[s][0]=1;
  for(int k=1;k<=7;k++)binom[s][k]=binom[s-1][k-1]+binom[s-1][k];
 }
 uint64_t rawPairs=0,orbits=0,activeCores=0,noTriOrbits=0,scanned=0,cut[4]{},nineSeeds=0;
 uint64_t marksSq=0,marksPort=0,marksFull=0,sqActive=0,portActive=0,fullActive=0,nineFull=0,maxFull=0;
 for(int seed=0;seed<int(seeds.size());seed++){
  const auto&E=seeds[seed];
  fill(begin(g),end(g),0);fill(begin(degs),end(degs),0);
  for(auto [a,b]:E)link(a,b);
  vector<B> triangles;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)
   if((g[i]&bit(j))&&(g[i]&bit(k))&&(g[j]&bit(k)))triangles.push_back(bit(i)|bit(j)|bit(k));
  auto A=automorphisms();
  bool fixedActive=false;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   B v=bit(i)|bit(j);
   if(g[i]&bit(j))continue;
   bool hits=true;
   for(B t:triangles)if(!(t&v)){hits=false;break;}
   if(!hits)continue;
   rawPairs++;
   bool canonical=true;
   for(const auto&a:A)if((bit(a[i])|bit(a[j]))<v){canonical=false;break;}
   if(!canonical)continue;
   uint64_t k=orbits++;
   noTriOrbits+=triangles.empty();fixedActive=true;
   if(k%stride)continue;
   scanned++;
   auto P=expand(E,v);
   Seed G(P.e);Cuts c(G);c.run();
   cut[c.kind]++;
   if(c.kind)continue;
   nineSeeds+=!c.nine.empty();
   Rules a(G);a.run(false);a.allowed&=P.marks;
   Counter x(a,c.nine);
   auto sq=x.independent(a.allowed,7),port=x.count(a.allowed,7,0);
   assert(port<=sq);
   Rules b(G);b.run(true);b.allowed&=P.marks;
   Counter z(b,c.nine);
   auto full=z.count(b.allowed,7,0);
   assert(full<=port);
   sqActive+=sq>0;portActive+=port>0;fullActive+=full>0;
   marksSq+=sq;marksPort+=port;marksFull+=full;
   if(!c.nine.empty())nineFull+=full;
   maxFull=max(maxFull,full);
  }
  activeCores+=fixedActive;
 }
 assert(activeCores==3311&&rawPairs==130411&&orbits==93119&&noTriOrbits==51149);
 if(stride==1){
  assert(scanned==93119&&cut[0]==42551&&cut[1]==612&&cut[2]==6036&&cut[3]==43920&&nineSeeds==1982);
  assert(marksSq==329004695&&sqActive==39780&&marksPort==324330144&&portActive==38668);
  assert(marksFull==21748948&&fullActive==24387&&nineFull==6813&&maxFull==31824);
 }
 cout<<"active cores "<<activeCores<<" raw pairs "<<rawPairs<<" orbits "<<orbits
     <<" triangle-free-core-orbits "<<noTriOrbits<<" raw masks "<<orbits*31824<<endl;
 cout<<"stride "<<stride<<" scanned "<<scanned<<" cuts "<<cut[0]<<" "<<cut[1]<<" "<<cut[2]<<" "<<cut[3]
     <<" nine-side seeds "<<nineSeeds<<endl;
 cout<<"square "<<marksSq<<" active "<<sqActive<<" port "<<marksPort<<" active "<<portActive
     <<" pentagon "<<marksFull<<" active "<<fullActive<<" nine portion "<<nineFull<<" max "<<maxFull<<endl;
}
