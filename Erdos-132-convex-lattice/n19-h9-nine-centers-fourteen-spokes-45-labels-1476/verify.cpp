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
constexpr int N=32;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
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
namespace front {
enum {BP,FQ,QX,FX,BY,PY,PF,XY,N};

I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}


using Box3=array<I,3>;
bool unit;
long long tr[3],tr2[3];
bool witness(Test &q,V *A,V w,I z,int depth,I m){
 V U=A[6]+w*(1-sq(z)/2)+rot(w)*(z*l(z));
 Test t=q;
 for(int i=0;i<6;i++){
   I x=norm(U-A[i]);if(x<m||16384*x<1||1<x){tr2[0]++;return false;}
   t.M[13+i]=x;
 }
 if(t.check(19)){tr2[1]++;return false;}
 if(depth==0){tr2[2]++;return true;}
 L u=(z.l+z.r)/2;
 return witness(t,A,w,I(z.l,u),depth-1,m)||witness(t,A,w,I(u,z.r),depth-1,m);
}
bool possible(Test &q,V *A,V w,I z,int depth,int cap,I m,I D){
 V v=w*(1-sq(z)/2)-rot(w)*(z*l(z));
 V E=A[0]+v*(unit?I(1):D);
 Test t=q;
 for(int i=1;i<6;i++){
   I x=i==2?(unit?sq(D-1)+D*sq(z):sq(D)*sq(z)):norm(E-A[i]);
   if(x<m||16384*x<1||1<x){tr[0]++;return false;}
   t.M[7+i]=x;
 }
 if(t.check(13)){tr[1]++;return false;}
 if(depth==0){tr[2]++;A[6]=E;return witness(t,A,v*(-1),I(-S,S),cap,m);}
 L u=(z.l+z.r)/2;
 return possible(t,A,w,I(z.l,u),depth-1,cap,m,D)||possible(t,A,w,I(u,z.r),depth-1,cap,m,D);
}
int test3(Box3 box,int depth){
 auto [a,b,u]=box; I p=a*b*u;if(21<100*p)return 1;
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 q.edge(QX,FX);q.edge(BY,PY);
 I m=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 for(int i=0;i<8;i++)if(v[i]<m)return 1;
 if(int r=filter(q,N))return r;
 if(depth>=6){
    V sites[]={B,P,F,Q,X,Y,{}};
    I D=rt(1+p);
    if(!possible(q,sites,(F-B)*(I(1)/D),I(0,S),depth+3,depth+4,m,D))return 4;
 }
 return 0;
}
void runall(){
 for(int i=0;i<2;i++){
  unit=i;long long ct[5]{};
  fill(tr,tr+3,0);fill(tr2,tr2+3,0);
  run(Box3{I(S/128,S),I(S/128,S),I(0,S)},0,16,test3,ct);
  report(i?"halfU":"halfD",ct,tr,tr2);
  fflush(stdout);
 }
}
}

namespace twin {
using Box=array<I,4>;
int sym,mode;
I l(I a){return rt(1-sq(a)/4);}
bool add(Test &q,V *pts,I m,I D,I z,int depth){
 V T=pts[4],w=pts[5]-T;
 V W=T+w*(1-sq(z)/2)+rot(w)*(z*l(z));
 Test t=q;int n=24;
 for(int i=0;i<9;i++)if(i!=4){
    I x=norm(pts[i]-W);
    if(16384*x<1||x<sq(m)||1<x)return false;
    t.M[n++]=x;
 }
 if(t.check(n))return false;
 if(!depth)return true;
 L u=(z.l+z.r)/2;
 return add(t,pts,m,D,I(z.l,u),depth-1)||add(t,pts,m,D,I(u,z.r),depth-1);
}
int test(Box box,int depth){
 auto [h,u,v,t]=box;
 I p=sq(h)*u*v;
 if(1<6*p)return 1;
 if(2*(1-6*p+sq(p))<t*sq(1+p))return 1;
 I A[]={h,h*u*v,h*u,h*v}; I a=A[sym],b=A[sym^1],c=A[sym^2],d=A[sym^3];
 I D=rt(1+p),m=p/(rt(1+p-I(1)/4)+rt(1-I(1)/4));
 if(t*D<m||h*u*v<m||128*h*u*v<1||128*t*D<1||1<t*D)return 1;
 V B{0,0},F{D,0},E{D*(1-sq(t)/2),D*t*l(t)};
 V e=V{(a+b)/2,l(a-b)}*(I(1)/D);
 V f=(E*((c+d)/2)-rot(E)*l(c-d))*(I(1)/(1+p));
 V P=e*a,Q=F-e*b,T=f*c,U=E-f*d;
 V X=F-e*(b/2)+rot(e)*l(b);
 V Z=mode?f*(c/2)+rot(f)*l(c):E-f*(d/2)-rot(f)*l(d);
 V pts[]={B,P,F,Q,T,E,U,X,Z};
 Test q;int n=0;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
  if((i==0&&(j==2||j==3||j==5||j==6))||(i==1&&(j==2||j==3))||(i==4&&(j==5||j==6))||(j==7&&(i==2||i==3))||(j==8&&(mode?(i==0||i==4):(i==5||i==6))))continue;
  I x=(i==0&&j==1)?sq(a):(i==0&&j==4)?sq(c):(i==2&&j==3)?sq(b):(i==5&&j==6)?sq(d):(i==2&&j==5)?sq(t)*(1+p):norm(pts[i]-pts[j]);
  if(x<sq(m)||16384*x<1||1<x)return 1;
  q.M[n++]=x;
 }
 assert(n==24);
 if(int r=filter(q,n))return r;
 if(!mode&&depth>=8&&!add(q,pts,m,D,I(-S,S),depth+3))return 4;
 return 0;
}
void runall(){for(mode=0;mode<2;mode++)for(sym=0;sym<4;sym++){
 long long ct[5]={};
 run(Box{I(S/128,S),I(0,S),I(0,S),I(0,S)},0,12,test,ct);
 printf("fork%d %d open %lld, bounds %lld chain %lld gap %lld extension %lld\n",mode,sym,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);assert(ct[0]==0);
}}
}
int main(){front::runall();twin::runall();}
