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

constexpr int n=20,marks=7;
B g[27]{};
int degs[20]{};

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
int slot[20][20],order[20],pos[20];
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
 if(seeds.size()%10000==0)cerr<<"generated "<<seeds.size()<<" seeds ; cache labels "<<seen.size()<<endl;


 // An ordered square r-x-a-y-r fixes 0,1,4,2.
 for(int r=0;r<n;r++)for(B nx=g[r];nx;){
  int x=take(nx);
  for(B na=g[x]&~bit(r);na;){
   int a=take(na);
   for(B ny=g[a]&g[r]&~bit(x);ny;){
    int y=take(ny);
    int z=countr_zero(g[r]&~(bit(x)|bit(y)));
    int b=countr_zero(g[x]&~(bit(r)|bit(a)));
    const int p[6]={r,x,y,z,a,b};
    B known=0;
    for(int j=0;j<6;j++){order[j]=p[j];pos[p[j]]=j;known|=bit(p[j]);}
    assert(popcount(known)==6);
    addBfsRelabellings(2,6,known);
   }
  }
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
 for(int d=0;d<2;d++){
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
 for(int u=1;u<=3;u++)link(0,u);
 link(1,4);link(1,5);link(2,4);
 generate(2,3,6);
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
      assert(sz==1||sz==5||sz==7||sz==9);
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
  B ext=0;
  for(size_t j=0;j<k;j++){
   int w=v[j],nx=v[(j+1)%k],pv=v[(j+k-1)%k];
   in[j]=G.ix[w][nx];
   B b=G.nb[w]&~(bit(nx)|bit(pv));
   assert(popcount(b)==1);
   int z=take(b);
   if(ext&bit(z))return false;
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
  assert(squares>0);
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
// Independent tiny audit: inspect literal vertex subsets, not DFS cuts.
void auditCuts(const Seed& G,const Cuts& c){
 bool one=false,two=false,small=false;
 vector<B> nine;
 for(B s=1;s<bit(20);s++){
  int k=popcount(s);
  if(k>10)continue;
  int cross=0;
  for(B q=s;q&&cross<=3;)cross+=popcount(G.nb[take(q)]&~s);
  if(cross==1)one=true;
  if(cross==2)two=true;
  if(cross==3&&(k==5||k==7))small=true;
  if(cross==3&&k==9)nine.push_back(G.internal(s));
 }
 int kind=one?1:two?2:small?3:0;
 assert(kind==c.kind);
 if(kind==0){
  sort(nine.begin(),nine.end());
  nine.erase(unique(nine.begin(),nine.end()),nine.end());
  assert(nine==c.nine);
 }
}
uint64_t auditMarks(const Rules& R,const vector<B>& nine){
 uint64_t out=0;
 for(B marks=bit(7)-1;marks<bit(30);){
  bool ok=!(marks&~R.allowed);
  for(B p=marks;p&&ok;)if(R.conf[take(p)]&marks)ok=false;
  for(B a:nine)if(popcount(a&marks)<5)ok=false;
  out+=ok;
  B low=marks&-marks,up=marks+low;
  marks=up|(((marks^up)>>2)/low);
 }
 return out;
}
int main(int argc,char**argv){
 generateSeeds();
 cerr<<"exact-girth-four seeds="<<seeds.size()<<" BFS codes="<<seen.size()<<endl;
 assert(seeds.size()==91763&&seen.size()==21989938);
 seen.clear();seen.rehash(0);
 int first=argc>1?stoi(argv[1]):0,last=argc>2?stoi(argv[2]):int(seeds.size());
 assert(0<=first&&first<=last&&last<=int(seeds.size()));
 binom[0][0]=1;
 for(int n=1;n<=30;n++){
  binom[n][0]=1;
  for(int k=1;k<=7;k++)binom[n][k]=binom[n-1][k]+binom[n-1][k-1];
 }
 bool auditKind[4]{},auditNine=false,auditNoNine=false;
 uint64_t nines=0;
 uint64_t cut[4]{},square=0,port=0,full=0,activeSq=0,activePort=0,activeFull=0,squareN=0,portN=0,fullN=0,maxFull=0;
 for(int i=first;i<last;i++){
  Seed G(seeds[i]);Cuts c(G);c.run();
  cut[c.kind]++;
  if(!auditKind[c.kind]){auditCuts(G,c);auditKind[c.kind]=true;}
  if(c.kind)continue;
  nines+=!c.nine.empty();
  Rules a(G);a.run(false);
  Counter x(a,c.nine);
  uint64_t sq=x.independent(a.allowed,7),co=x.count(a.allowed,7,0);
  assert(co<=sq);
  if(!c.nine.empty()){
   squareN+=sq;portN+=co;
  }
  Rules b(G);b.run(true);
  Counter y(b,c.nine);
  uint64_t q=y.count(b.allowed,7,0);
  assert(q<=co);
  bool& audited=c.nine.empty()?auditNoNine:auditNine;
  if(!audited&&co){
   auditCuts(G,c);
   assert(auditMarks(a,{})==sq&&auditMarks(a,c.nine)==co&&auditMarks(b,c.nine)==q);
   audited=true;
  }
  if(!c.nine.empty())fullN+=q;
  square+=sq;port+=co;full+=q;
  activeSq+=(sq>0);activePort+=(co>0);activeFull+=(q>0);
  maxFull=max(maxFull,q);
  if(i%10000==0)cerr<<"counted through "<<i<<endl;
 }
 if(first==0&&last==91763){
  assert(cut[0]==74874&&cut[1]==254&&cut[2]==2625&&cut[3]==14010&&nines==1825);
  assert(square==13534408168ULL&&activeSq==74484&&squareN==85747283);
  assert(port==13452523269ULL&&activePort==73497&&portN==3862384);
  assert(full==463713411ULL&&activeFull==60372&&fullN==0&&maxFull==574332);
  assert(auditNine&&auditNoNine&&all_of(begin(auditKind),end(auditKind),[](bool b){return b;}));
 }
 cout<<"range "<<first<<".."<<last<<" baseline "<<uint64_t(last-first)*binom[30][7]
     <<" cuts "<<cut[0]<<" "<<cut[1]<<" "<<cut[2]<<" "<<cut[3]<<endl;
 cout<<"square "<<square<<" active "<<activeSq<<" nine portion "<<squareN<<endl;
 cout<<"port "<<port<<" active "<<activePort<<" nine portion "<<portN<<endl;
 cout<<"nine-side seeds "<<nines<<" direct-cut audits "<<auditKind[0]<<auditKind[1]<<auditKind[2]<<auditKind[3]
     <<" direct-mark audits "<<auditNoNine<<auditNine<<endl;
 cout<<"pentagon "<<full<<" active "<<activeFull<<" nine portion "<<fullN<<" max "<<maxFull<<endl;
}
