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
constexpr int N=52;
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
using Box=array<I,3>;
int mode,side;
bool clip(I&x,L lo,L hi){x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;}
bool unit(V&v){return clip(v.x,-S,S)&&clip(v.y,-S,S);}
int test(Box box,int){
 auto [a,b,h]=box;
 I p=a*b,D=rt(1+p); 
 I height=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 V B{0,0},P{a,0},F{(a+b)/2,-height},Q{(a-b)/2,-height};
 V Z=side? V{a/2,-height+lb}:V{a/2,-la};
 V E=(F*(1-sq(h)/2)+rot(F)*(h*rt(1-sq(h)/4)))*(mode?I(1):I(1)/D);
 I f2=mode?(1+p)*sq(h):sq(D-1)+D*sq(h);
 I min2=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));L minl=max(min2.l,S/16384);
 I ep=norm(E-P);
 if(!clip(f2,minl,S)||!clip(ep,minl,S))return 1;
 I f=rt(f2),g=rt(ep);V Rdir=(F-E)*(I(1)/f),Xdir=(E-P)*(I(1)/g);
 if(!unit(Rdir)||!unit(Xdir))return 1;
 I s=mode?(f2+p)/(2*f):f/2;
 V R=E+Rdir*s-rot(Rdir)*rt(1+p-sq(s));
 V X=(P+E)*(I(1)/2)-rot(Xdir)*rt(1-ep/4);
 V all[]={B,P,F,Q,E,R,X,Z};
 Test t;int n=0;
 for(int i=1;i<8;i++)for(int j=0;j<i;j++){
   if((i==2&&j<2)||(i==3&&j<2)||(i==4&&j==0)||(i==5&&(j==2||j==4))||(i==6&&(j==1||j==4))||(i==7&&j/2==side))continue;
   I v=(i==4&&j==2)?f2:norm(all[i]-all[j]);
   if(!clip(v,minl,S))return 1;
   t.M[n++]=v;
 }
 if(int r=filter(t,n))return r;
 for(int i=0;i<2;i++){
   V A=i?R:Q;
   I l=norm(A-X);
   if(!clip(l,minl,S))return 1;
   V dir=(A-X)*(I(1)/rt(l));
   if(!unit(dir))return 1;
   V W=(X+A)*(I(1)/2)+rot(dir)*((i?-1:1)*rt(1-l/4));
   for(int j=0;j<8;j++){
       if(j==6||j==(i?5:3))continue;
       I val=norm(W-all[j]);
       if(!clip(val,minl,S))return 1;
       t.M[n++]=val;
   }
 }
 return filter(t,n);
}
int main(){for(mode=0;mode<2;mode++)for(side=0;side<2;side++){long long ct[5]={};
 run(Box{I(S/128,S),I(S/128,S),I(0,S)},0,15,test,ct);
 printf("mode %d side %d open %lld, bounds %lld chain %lld gap %lld\n",mode,side,ct[0],ct[1],ct[2],ct[3]);fflush(stdout);assert(!ct[0]);
}}
