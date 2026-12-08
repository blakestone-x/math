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
struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,8> part{};int k=0; };
struct Cube { B p=0,n=0; };
struct Dsu {
 array<int,27> p;
 Dsu(){iota(p.begin(),p.end(),0);}
 int root(int a){while(p[a]!=a)a=p[a];return a;}
 bool join(int a,int b){
  a=root(a);b=root(b);
  if(a==b)return false;
  p[a]=b;return true;
 }
};
vector<Link> L;
B adj[27];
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
using W=uint64_t;
uint64_t fallback=0,attempted=0;

constexpr int marks=7;
const Rules* rule=nullptr;
const vector<B>* hard=nullptr;
struct Cert { W edges=0; Cube cube; int size=0; };
int capacity(Cube c) {
 int w=marks-popcount(c.p),f=30-popcount(c.p|c.n);
 if(w<0||w>f)return 0;
 return binom[f][w];
}
Cert makeCert(const vector<E>& K,B mask,W chosen,B used) {
 Cube cube;
 cube.n=ALL&~rule->allowed;
 for(W z=chosen;z;z&=z-1){
  auto l=L[countr_zero(z)];
  if(l.a>=20||l.b>=20)cube.p|=bit(l.seed);
  else cube.n|=bit(l.seed);
 }
 Dsu uf;
 for(auto l:L)if((used&l.nodes)==l.nodes){
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 // Protect only marked direct edges that would create cycles in the union.
 for(B z=mask&~cube.p;z;){
  int j=take(z);
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))&&!uf.join(a,b))cube.p|=bit(j);
 }
 for(B z=cube.p;z;)cube.n|=rule->conf[take(z)];
 assert((cube.p&mask)==cube.p&&!(cube.n&mask));
 return {chosen,cube,capacity(cube)};
}
void auditCert(const vector<E>& K,B mask,Cert c) {
 assert(popcount(c.edges)==8);
 assert(!(c.cube.p&c.cube.n));
 assert((c.cube.p&mask)==c.cube.p&&!(c.cube.n&mask));
 B used=0;
 for(W z=c.edges;z;z&=z-1){
  auto l=L[countr_zero(z)];
  assert(!(used&l.nodes));
  used|=l.nodes;
  if(l.a>=20||l.b>=20)assert(c.cube.p&bit(l.seed));
  else assert(c.cube.n&bit(l.seed));
 }
 assert(popcount(used)==16);
 Dsu uf;
 for(const Link& l:L)if((l.a>=20||l.b>=20)&&(used&l.nodes)==l.nodes){
  assert(c.cube.p&bit(l.seed));
  bool ok=uf.join(l.a,l.b);assert(ok);
 }
 for(int j=0;j<int(K.size());j++)if(!(c.cube.p&bit(j))){
  auto [a,b]=K[j];
  if((used&bit(a))&&(used&bit(b))){
   bool ok=uf.join(a,b);assert(ok);
  }
 }
}
bool exact(const vector<E>& K,B mask,int start,int need,const Forest& F,W e,Cert& answer) {
 if(!need){answer=makeCert(K,mask,e,F.used);return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(K,mask,j+1,need-1,G,e|(W(1)<<j),answer))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
Cert witness(const vector<E>& K,B mark,int greedtries) {
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=20;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==27&&L.size()==37);
 int perm[40];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<20&&L[i].b<20;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t state=0xf81af2b7^mark;
 Cert best;
 for(int r=0;r<greedtries;r++){
  attempted++;
  W used=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;used|=W(1)<<z;
   if(++h==8){
    Cert C=makeCert(K,mark,used,F.used);
    if(C.size>best.size)best=C;
    break;
   }
  }
  if(best.size>=10000)break;
  for(int j=int(L.size())-1;j>0;j--)swap(perm[j],perm[rnd(state)%(j+1)]);
  if(r%4<=1)directFirst();
 }
 if(!best.size){
  fallback++;
  if(!exact(K,mark,0,8,Forest{},0,best))return {};
 }
 auditCert(K,mark,best);
 return best;
}
constexpr int lo=6,hi=24;
constexpr B LOW=bit(lo)-1,HIGH=bit(hi)-1;
W lowCube[64][64][7];
vector<W> uncovered(bit(hi));
vector<W> nonempty(bit(hi-6));
vector<W> summary(bit(hi-12));
uint64_t raw=0,cubes=0,removed=0,wordTouches=0;
void seedMask(B m){
 W z=W(1)<<(m&LOW);
 W& u=uncovered[m>>lo];
 assert(!(u&z));
 if(!u){
  B h=m>>lo,w=h>>6;
  if(!nonempty[w])summary[w>>6]|=W(1)<<(w&63);
  nonempty[w]|=W(1)<<(h&63);
 }
 u|=z;raw++;
}
void colors(B a,B c,int need){
 if(!need){for(B a:*hard)if(popcount(a&c)<5)return;seedMask(c);return;}
 while(popcount(a)>=need){
  int j=take(a);
  colors(a&~rule->conf[j],c|bit(j),need-1);
 }
}
uint64_t removeCube(Cube c){
 const B p=c.p>>lo,no=c.n>>lo;
 const W* pat=lowCube[c.p&LOW][c.n&LOW];
 uint64_t cnt=0;
 int need=marks-popcount(p);
 auto descend=[&](auto&& self,B a,B m,int k,W pattern)->void {
  if(!k){
   wordTouches++;
   W& w=uncovered[m];
   if(w){
    cnt+=popcount(w&pattern);
    w&=~pattern;
    if(!w){
     B h=m>>6;
     nonempty[h]&=~(W(1)<<(m&63));
     if(!nonempty[h])summary[h>>6]&=~(W(1)<<(h&63));
    }
   }
   return;
  }
  for(;popcount(a)>=k;){
   int h=take(a);
   self(self,a,m|bit(h),k-1,pattern);
  }
 };
 B avail=HIGH&~(p|no);
 int exactCapacity=0;
 for(int k=0;k<=6;k++)if(pat[k]&&need>=k&&need-k<=popcount(avail)){
  exactCapacity+=popcount(pat[k])*binom[popcount(avail)][need-k];
  descend(descend,avail,p,need-k,pat[k]);
 }
 assert(exactCapacity==capacity(c));
 return cnt;
}




int main(int argc,char**argv){
 int stride=argc>1?stoi(argv[1]):1;
 assert(stride>=1);
 int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)slot[i][j]=slot[j][i]=k++;
 run(false);
 assert(cores.size()==7805&&seen.size()==16369762);
 seen.clear();seen.rehash(0);
 binom[0][0]=1;
 for(int s=1;s<=30;s++){
  binom[s][0]=1;
  for(int k=1;k<=7;k++)binom[s][k]=binom[s-1][k-1]+binom[s-1][k];
 }
 for(B p=0;p<=LOW;p++)for(B no=0;no<=LOW;no++)if(!(p&no))
  for(B m=0;m<=LOW;m++)if((m&p)==p&&!(m&no))
   lowCube[p][no][popcount(m)]|=W(1)<<m;
 int active=0,scanned=0,skippedCuts=0,roots=0;
 uint64_t nineCovered=0;
 for(const auto&C:cores)for(B rs=C.roots;rs;){
  int r=take(rs),serial=roots++;
  if(serial%stride)continue;
  const Exp ex=expand(C.e,r);
  const auto& K=ex.e;
  scanned++;
  Seed G(K);Cuts c(G);c.run();
  if(c.kind){skippedCuts++;continue;}
  Rules R(G);R.run(true);
  R.allowed&=ex.marks;
  rule=&R;hard=&c.nine;
  Counter cnt(R,c.nine);
  uint64_t expected=cnt.count(R.allowed,marks,0);
  if(!expected)continue;
  uint64_t old=raw;
  colors(R.allowed,0,marks);
  assert(raw-old==expected);
  active++;
  for(B t=0;t<bit(hi-12);t++)while(summary[t]){
   B w=(t<<6)|countr_zero(summary[t]);assert(nonempty[w]);
   B h=(w<<6)|countr_zero(nonempty[w]);assert(uncovered[h]);
   B cand=(h<<lo)|countr_zero(uncovered[h]);
   Cert x=witness(K,cand,8);
   if(!x.size){
    cout<<"FAIL t=1 seed="<<serial<<" mask="<<cand<<" allowed="<<R.allowed;
    for(auto [a,b]:K)cout<<" "<<a<<"-"<<b;
    cout<<endl;return 1;
   }
   uint64_t ct=removeCube(x.cube);
   assert(ct>0&&!(uncovered[h]&(W(1)<<(cand&LOW))));
   removed+=ct;cubes++;
   if(!c.nine.empty())nineCovered+=ct;
  }
  assert(raw==removed);
  if(active%5000==0)cerr<<"seed "<<serial<<" active "<<active<<" covered "<<raw<<" cubes "<<cubes<<" fallback "<<fallback<<endl;
 }
 assert(roots==120320);
 if(stride==1){
  assert(scanned==120320&&skippedCuts==21117&&active==68571&&raw==204273516ULL);
  assert(nineCovered==15969&&raw==removed);
  assert(cubes==3455596&&wordTouches==2001017140ULL&&attempted==27644768&&fallback==0);
 }
 if(stride==128){
  assert(scanned==940&&skippedCuts==163&&active==539&&raw==1374744&&removed==raw);
  assert(nineCovered==266&&cubes==27206&&wordTouches==14515226&&attempted==217648&&fallback==0);
 }
 cout<<"ordinary=20 triangles=1 stride="<<stride<<" scanned="<<scanned<<" skipped-cuts="<<skippedCuts<<" active="<<active
     <<" raw="<<raw<<" covered="<<removed<<" nine-side-covered="<<nineCovered<<" cubes="<<cubes<<" word-touches="<<wordTouches
     <<" greedy-attempts="<<attempted<<" fallbacks="<<fallback<<endl;
}
