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
namespace marked {
using Box=array<I,3>;
long long ext[4];
I DD;V WW;I sep; bool last;
bool mark(Test& t,V* sites,V A,V v,I m,int n,I z,int depth){
 I c=1-sq(z)/2,s=z*rt(1-sq(z)/4);
 V U=A+v*c+rot(v)*s;
 Test u=t;
 for(int i=0;i<8;i++){
    I x=i==5?sq(DD-1)+DD*sq(z):norm(U-(i==7?WW:sites[i]));
    if(x<m||16384*x<1||1<x)return false;
    u.M[n+i]=x;
 }
 assert(n+8==31);
 if(filter(u,n+8))return false;
 if(!depth)return true;
 L k=(z.l+z.r)/2;
 return mark(u,sites,A,v,m,n,I(z.l,k),depth-1)||mark(u,sites,A,v,m,n,I(k,z.r),depth-1);
}
bool add(Test &q,V *sites,I m,I z,int depth){
 I c=1-sq(z)/2,s=z*rt(1-sq(z)/4);
 V E=sites[5],U=E-(E*c+rot(E)*s)*DD;
 if(sep<dot(sites[1]-sites[3],E-U))return false;
 Test t=q; int n=17;
 for(int i=0;i<=6;i++)if(i!=5){
     I x=i==0?sq(DD-1)+DD*sq(z):norm(U-sites[i]);
     if(x<m||16384*x<1||1<x)return false;
     if(i==2)continue; // AF may be unit. Never insert it into the low list.
     t.M[n++]=x;
 }
 I aw=norm(U-WW);
 if(aw<m||16384*aw<1||1<aw)return false;
 t.M[n++]=aw;
 assert(n==23);
 if(filter(t,n))return false;
 if(!depth)return !last||mark(t,sites,U,E*c+rot(E)*s,m,n,I(-S,S),13);
 L a=(z.l+z.r)/2;
 return add(t,sites,m,I(z.l,a),depth-1)||add(t,sites,m,I(a,z.r),depth-1);
}
bool pos(Test &q,V *sites,I m,I z,int depth){
 I c=1-sq(z)/2,s=z*rt(1-sq(z)/4);
 V Q=sites[3],w=sites[7]-Q;
 V U=Q+w*c-rot(w)*s;
 Test t=q;int n=11;
 for(int i=0;i<7;i++)if(i!=3){
     I x=norm(U-sites[i]);if(x<m||16384*x<1||1<x){ext[1]++;return false;}
     t.M[n++]=x;
 }
 assert(n==17);
 if(filter(t,n)){ext[2]++;return false;}
 if(!depth){WW=U;if(!add(t,sites,m,I(0,S),15))return false;ext[0]++;return true;}
 L a=(z.l+z.r)/2;
 return pos(t,sites,m,I(z.l,a),depth-1)||pos(t,sites,m,I(a,z.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h]=box;
 if(2*a<b)return 1;
 I p=a*b,D=rt(1+p);DD=D;
 if(21<100*p)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la));
 I f=sq(b)*(I(1)/4+sq(tx));
 I m=p/(rt(1+p-I(1)/4)+rt(1-I(1)/4));
 if(h<m)return 1;
 I u=(p/h+h)/(2*D);if(1<u)return 1;
 u.r=min(u.r,S);
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la},Y{a/2,-L+lb};
 V w=(F*(-u)+rot(F)*rt(1-sq(u)))*(I(1)/D);
 V E=F+w*h,V0=F+w*(h/2)+rot(w)*rt(1-sq(h)/4);
 Test t;t.M[0]=sq(a);t.M[1]=sq(b);t.M[2]=f;t.M[3]=sq(h);
 t.edge(2,1);
 t.M[4]=norm(E-P);t.M[5]=norm(E-Q);t.M[6]=norm(E-X);
 t.M[7]=norm(V0-B);t.M[8]=norm(V0-P);t.M[9]=norm(V0-Q);t.M[10]=norm(V0-X);
 for(int i=0;i<11;i++)if(t.M[i]<sq(m))return 1;
 if(int r=filter(t,11))return r;
 if(depth>=7){
    last=depth>=14;
    V sites[]={B,P,F,Q,X,E,V0,Y};
    I d=(1-p)/(1+p),e=sq(D+1)/(2*(1+p))-1;
    sep=(1+p)*(d*e-rt(1-sq(d))*rt(1-sq(e)));
    if(!pos(t,sites,sq(m),I(0,2*S),depth+3))return 4;
 }
 return 0;
}
void runall(){long long ct[5]={};
 run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,14,test,ct);
 printf("marked: open %lld, bounds %lld chain %lld gap %lld\n",ct[0],ct[1],ct[2],ct[3]);printf("ext %lld bound %lld chain %lld depth %lld\n",ct[4],ext[1],ext[2],ext[0]);fflush(stdout);assert(ct[0]==0);
}
}
int main(){marked::runall();}
