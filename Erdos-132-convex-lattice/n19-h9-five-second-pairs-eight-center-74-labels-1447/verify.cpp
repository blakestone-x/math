#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
// All interval endpoint integers are in units of 2^(-34).
using L=int64_t;using LL=__int128;
constexpr L S=1LL<<34;
L bound(LL v){assert(v>-(LL(1)<<61)&&v<(LL(1)<<61));return L(v);}
L floorp(LL v){return bound(v>>34);}
L ceilp(LL v){return bound(-((-v)>>34));}
struct I {
 L l,r;
 I(int n=0):l(S*n),r(S*n){}
 I(L x,L y):l(x),r(y){assert(x<=y);}
};
I operator+(I x,I y){return {bound(x.l+y.l),bound(x.r+y.r)};}
I operator-(I x,I y){return {bound(x.l-y.r),bound(x.r-y.l)};}
I operator-(I x){return {-x.r,-x.l};}
I operator*(I x,I y){
 LL a=LL(x.l)*y.l,b=LL(x.r)*y.l,c=LL(x.l)*y.r,d=LL(x.r)*y.r;
 return {floorp(min({a,b,c,d})),ceilp(max({a,b,c,d}))};
}
I operator/(I x,I y){assert(y.l>0);return x*I(bound(LL(S)*S/y.r),bound(1+LL(S)*S/y.l));}
bool operator<(I x,I y){return x.r<y.l;}
I sq(I x){I y=x*x;return {max(L(0),y.l),y.r};}
L root(L x){
 if(x<=0)return 0;
 LL a=LL(x)*S;L v=sqrt(double(a));
 assert(v>0&&v<(LL(1)<<58));
 while(LL(v)*v>a)v--;
 while(LL(v+1)*(v+1)<=a)v++;
 return v;
}
I rt(I x){return {root(x.l),root(x.r)+1};}
struct V{I x,y;};
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
 bool check(int n){
  unsigned long long bits=0;
  for(int i=0;i<n;i++){
   unsigned long long g=graph[i];
   for(int j=0;j<n;j++)if(M[j]<M[i])g|=(1ull<<j);
   graph[i]=g;
   bits|=g;
  }
  // At least one edge already. Six more give eight ordered lengths.
  for(int k=0;k<6;k++){
   unsigned long long mask=0;
   while(bits){
    int i=__builtin_ctzll(bits);
    mask|=graph[i];bits&=bits-1;
   }
   if(!mask)return false;
   bits=mask;
  }
  return bits;
 }
};

int filter(Test &q,int N0){
 I *m=q.M;
 for(int i=0;i<N0;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(N0))return 2;
 int l[N]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<N0;i++)for(int j=0;j<N0;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 3;}
  }
  if(!progress)break;
  for(int i=0;i<N0;i++)if((LL(max(L(0),m[i].r))<<(2*(7-l[i])))<S)return 3;
 }

 return 0;
}
template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}
void report(const char *name,long long *ct,long long *ext,long long *ctr){
 printf("%s: open %lld bounds %lld chain %lld gap %lld extension %lld\n",name,ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld reached depth %lld\n",ext[0],ext[1],ext[2]);
 printf("last: bounds %lld chain %lld reached depth %lld\n",ctr[0],ctr[1],ctr[2]);
 assert(ct[0]==0);
}
namespace opp {
enum {BP,FQ,FX,HQ,BH,PH,XH,KF,BK,PK,XK,HK,N0};
using Box=array<I,4>;
long long ext[3],ctr[3],finalct[3];
bool last(Test &q,V *sites,I x,int depth,int n){
 V E=sites[7],v=sites[0]-E;
 I len=rt(norm(v)),diam=1+rt(q.M[BP]*q.M[FQ]);
 if(len.l<=0)return true;
 V U=E+(v*(1-2*sq(x))+rot(v)*(2*x*rt(1-sq(x))))*(rt(diam)/len);
 Test t=q; int k=n;
 for(int i=0;i<9;i++)if(i!=7){
  I z=norm(U-sites[i]);
  if(16384*z<1||diam<z||((i==4||i==5||i==6)&&1<z)){finalct[0]++;return false;}
  if(z<1||(i==4||i==5||i==6))t.M[k++]=z;
 }
 if(t.check(k)){finalct[1]++;return false;}
 if(!depth){finalct[2]++;return true;}
 L m=(x.l+x.r)/2;
 return last(q,sites,I(x.l,m),depth-1,n)||last(q,sites,I(m,x.r),depth-1,n);
}
bool extend(Test &q,V *sites,I r,int depth,int n,bool rev){
 int k=rev?6:5,f=rev?3:2,i=rev?1:0;
 V E=sites[f],v=sites[k]-E;
 E=E+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4)*(rev?1:-1));
 Test t=q;int old=n;auto *counts=rev?ctr:ext;
 for(int j=0;j<(rev?8:7);j++)if(j!=k){
  I a=j==f?sq(r):norm(E-sites[j]);
  if(j==i&&!(a<1||1<a))continue;
  if(16384*a<1||1<a){counts[0]++;return false;}
  t.M[n++]=a;
 }
 if(filter(t,n)){counts[1]++;return false;}
 if(depth==0){counts[2]++;
 if(rev){
 sites[8]=E;
 return last(t,sites,I(-S,S),11,n);}
 sites[7]=E;
 return extend(t,sites,I(S/128,S),13,n,true);}
 L m=(r.l+r.r)/2;
 return extend(q,sites,I(r.l,m),depth-1,old,rev)||extend(q,sites,I(m,r.r),depth-1,old,rev);
}
int test(Box box,int depth){
 auto [a,b,d,e]=box;
 if(21<100*a*b||e<d)return 1;

 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));I y=sq(a)*(I(1)/4+sq(ty));
 q.edge(FX,FQ);
 I al=rt(1-sq(d)/4),cd=lb*al-b*d/4,sd=(lb*d+b*al)/2;
 I be=rt(1-sq(e)/4),ce=lb*be-b*e/4,se=(lb*e+b*be)/2;
 m[HQ]=1-2*b*d*cd;
 m[BH]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[PH]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[XH]=sq(R)+sq(d)-2*d*R*sd;
 m[KF]=1-2*b*e*ce;
 m[PK]=y+sq(e)+a*e*(-ce+2*ty*se);
 m[BK]=y+sq(e)+a*e*(ce+2*ty*se);
 m[XK]=sq(R)+sq(e)-2*e*R*se;
 m[HK]=sq(d*cd+e*ce)+sq(e*se-d*sd);
 q.edge(BH,PH);q.edge(PK,BK);
 if(int r=filter(q,N0))return r;
 if(depth>=7){
 V X{a/2,-la};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{d*cd,d*sd},Y-V{-e*ce,e*se},{}};
 if(!extend(q,sites,I(S/128,S),depth+1,N0,false))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,2*S),I(0,2*S)},0,16,test,ct);
 report("opp",ct,ext,ctr);printf("final %lld %lld %lld\n",finalct[0],finalct[1],finalct[2]);
}
}
namespace shortfull {
enum {BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,YZ,N0};
using Box=array<I,3>;
long long ext[3]{};
long long ctr[3]{};
bool lift(Test &q,V *sites,I g,int depth,int n,int sig){
 V F=sites[2];
 I D=rt(1+rt(q.M[BP]*q.M[FQ])),x=g/D;
 V E=F-F*(sq(x)/2)+rot(F)*(sig*x*rt(1-sq(x)/4));
 Test t=q;int k=n;
 for(int j=1;j<8;j++){
   I z=j==2?sq(g):norm(E-sites[j]);
   if(16384*z<1||1<z){ctr[0]++;return false;}
   t.M[k++]=z;
 }
 if(t.check(k)){ctr[1]++;return false;}
 if(!depth){ctr[2]++;return true;}
 L m=(g.l+g.r)/2;
 return lift(q,sites,I(g.l,m),depth-1,n,sig)||lift(q,sites,I(m,g.r),depth-1,n,sig);
}
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==1){I D=1+rt(t.M[BP]*t.M[FQ]);if(z<1||D<z||(1<z&&z<D)){ext[0]++;return false;}continue;}
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return lift(t,sites,I(S/128,S),12,n,-1)||lift(t,sites,I(S/128,S),12,n,1);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h]=box;if(3341<10000*a*b)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));m[PY]=sq(a)*(I(1)/4+sq(ty));
 m[XY]=sq(R);
 q.edge(FX,FQ);q.edge(PY,BP);
 I be=rt(1-sq(h)/4);
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[XZ]=sq(h);m[PZ]=1-2*a*h*ch;m[FZ]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[QZ]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);
 m[YZ]=sq(R)+sq(h)-2*h*sh*R;
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=6){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V sites[8]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,{a/2,-L+lb},Z,{}};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S)},0,18,test,ct);
 report("short",ct,ext,ctr);
}
}
int main(){opp::verify();shortfull::verify();}
