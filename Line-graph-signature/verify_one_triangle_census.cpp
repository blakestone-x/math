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

constexpr int n=18;
B g[n]{};
int degs[n]{},slot[n][n],order[n];
struct Code {
 array<uint64_t,3> z{};
 bool operator==(const Code&)const=default;
 void set(int i){z[i/64]|=uint64_t(1)<<(i%64);}
};
struct Hash{
 size_t operator()(const Code&c)const{
  uint64_t h=0x4aea92420ebf1b37ULL;
  for(auto z:c.z){h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);h=(h^(h>>27))*0x94d049bb133111ebULL;}
  return h;
 }
};
struct Core{vector<E> e;B roots;};
vector<Core> cores;
unordered_set<Code,Hash> seen;
bool rooted=false;
int orb[n];
int rootOf(int u){while(orb[u]!=u)u=orb[u];return u;}
void link(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++;}
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void bfs(int i,int next,B known,const Code& ident){
 if(i==n){
  Code c;
  int pos[n];
  for(int j=0;j<n;j++)pos[order[j]]=j;
  for(int a=0;a<n;a++)for(B z=g[a]&~(bit(a+1)-1);z;)
    c.set(slot[pos[a]][pos[take(z)]]);
  seen.insert(c);
  if(!rooted&&c==ident)for(int j=0;j<n;j++)orb[rootOf(j)]=rootOf(order[j]);
  return;
 }
 assert(i<next);
 array<int,3> fresh{};int k=0;
 for(B z=g[order[i]]&~known;z;)fresh[k++]=take(z);
 B nk=known|g[order[i]];
 do{
  for(int j=0;j<k;j++)order[next+j]=fresh[j];
  bfs(i+1,next+k,nk,ident);
 }while(next_permutation(fresh.begin(),fresh.begin()+k));
}
void record(){
 Code id;
 vector<E> e;
 for(int u=0;u<n;u++)for(B z=g[u]&~(bit(u+1)-1);z;){int v=take(z);e.emplace_back(u,v);id.set(slot[u][v]);}
 assert(e.size()==27);
 if(seen.contains(id))return;
 B roots=0;
 if(!rooted){
  iota(orb,orb+n,0);
  for(int r=0;r<n;r++){order[0]=r;bfs(0,1,bit(r),id);}
  int low[n];fill(low,low+n,n);
  for(int i=0;i<n;i++)low[rootOf(i)]=min(low[rootOf(i)],i);
  for(int i=0;i<n;i++)if(low[i]<n)roots|=bit(low[i]);
 }else{
  for(B xs=g[0];xs;){
   int x=take(xs);
   for(B ys=g[x]&g[0];ys;){
    int y=take(ys);
    int z=countr_zero(g[0]&~(bit(x)|bit(y)));
    order[0]=0;order[1]=x;order[2]=y;order[3]=z;
    bfs(1,4,g[0]|bit(0),id);
   }
  }
  roots=1;
 }
 assert(seen.contains(id)&&roots);
 cores.push_back({move(e),roots});
}
void generate(int u,int v0,int next){
 if(u==n){assert(next==n);record();return;}
 if(u==next)return;
 if(degs[u]==3){generate(u+1,u+2,next);return;}
 B forbid=bit(u)|g[u];
 for(B w=g[u];w;){
  int x=take(w);
  if(!rooted||x!=0)forbid|=g[x];
 }
 for(int v=v0;v<=next&&v<n;v++)if(degs[v]<3&&!(forbid&bit(v))){
  link(u,v);generate(u,v+1,next+(v==next));unlink(u,v);
 }
}
void run(bool tri){
 rooted=tri;
 fill(begin(g),end(g),0);fill(begin(degs),end(degs),0);
 for(int i=1;i<=3;i++)link(0,i);
 if(tri)link(1,2);
 generate(1,tri?3:2,4);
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

struct Exp{vector<E> e;B marks=0;};
Exp expand(const vector<E>& core,int r){
 Exp out;
 int at[n]{},next=17;
 auto add=[&](int a,int b){out.e.emplace_back(min(a,b),max(a,b));};
 for(auto[u,v]:core)if(u==r||v==r)at[u^v^r]=next++;
 assert(next==20);
 add(17,18);add(18,19);add(17,19);
 for(auto[u,v]:core){
  if(u!=r&&v!=r)add(u-(u>r),v-(v>r));
  else{
   int a=u^v^r;
   add(a-(a>r),at[a]);
  }
 }
 sort(out.e.begin(),out.e.end());
 assert(out.e.size()==30&&adjacent_find(out.e.begin(),out.e.end())==out.e.end());
 for(int j=0;j<30;j++)if(out.e[j].second<17)out.marks|=bit(j);
 assert(popcount(out.marks)==24);
 Seed G(out.e);
 int tri=0;
 for(int u=0;u<20;u++)for(B q=G.nb[u]&~(bit(u+1)-1);q;){
  int v=take(q);
  tri+=popcount(G.nb[u]&G.nb[v]&~(bit(v+1)-1));
 }
 assert(tri==1);
 return out;
}
int main(int argc,char**argv){
 int stride=argc>1?stoi(argv[1]):1;
 assert(stride>=1);
 int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)slot[i][j]=slot[j][i]=k++;
 run(false);
 assert(cores.size()==7805&&seen.size()==16369762);
 int freeCores=cores.size();uint64_t freeRoots=0;
 for(const auto&c:cores)freeRoots+=popcount(c.roots);
 cout<<"triangle-free cores "<<freeCores<<" roots "<<freeRoots<<" BFS codes "<<seen.size()<<endl;
 seen.clear();seen.rehash(0);
 run(true);
 cout<<"rooted cores with triangles "<<cores.size()-freeCores<<" BFS codes "<<seen.size()<<endl;
 assert(freeRoots==120320&&cores.size()==44085&&seen.size()==954246);
 seen.clear();seen.rehash(0);
 binom[0][0]=1;
 for(int s=1;s<=30;s++){
  binom[s][0]=1;
  for(int k=1;k<=7;k++)binom[s][k]=binom[s-1][k-1]+binom[s-1][k];
 }
 uint64_t roots=0,scanned=0,cut[4]{},nineSeeds=0;
 uint64_t marksSq=0,marksPort=0,marksFull=0,sqActive=0,portActive=0,fullActive=0,nineFull=0,maxFull=0,fullFree=0;
 for(int j=0;j<int(cores.size());j++)for(B rs=cores[j].roots;rs;){
  int r=take(rs);
  if(roots++%stride)continue;
  ++scanned;
  auto P=expand(cores[j].e,r);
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
  if(j<freeCores)fullFree+=full;
  maxFull=max(maxFull,full);
  if(scanned%10000==0)cerr<<"scanned "<<scanned<<" full masks "<<marksFull<<endl;
 }
 assert(roots==freeRoots+cores.size()-freeCores);
 if(stride==1){
  assert(roots==156600&&scanned==156600);
  assert(cut[0]==99203&&cut[1]==643&&cut[2]==6479&&cut[3]==50275&&nineSeeds==3271);
  assert(marksSq==5970582172ULL&&sqActive==97260&&marksPort==5929830084ULL&&portActive==95394);
  assert(marksFull==204273516ULL&&fullActive==68571&&nineFull==15969&&fullFree==marksFull&&maxFull==346104);
 }
 cout<<"total roots "<<roots<<" universal raw masks "<<roots*binom[24][7]<<" stride "<<stride
     <<" scanned "<<scanned<<" cuts "<<cut[0]<<" "<<cut[1]<<" "<<cut[2]<<" "<<cut[3]<<" nine seeds "<<nineSeeds<<endl;
 cout<<"square "<<marksSq<<" active "<<sqActive<<" port "<<marksPort<<" active "<<portActive
     <<" pentagon "<<marksFull<<" active "<<fullActive<<" nine portion "<<nineFull<<" triangle-free core portion "<<fullFree<<" max "<<maxFull<<endl;
}
