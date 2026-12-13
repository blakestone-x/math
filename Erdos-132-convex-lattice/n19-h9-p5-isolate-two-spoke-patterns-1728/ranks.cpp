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
using Box=array<I,4>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 L upper=d2.r;
 L tiny=max(T,d2.l/16384);
 for(int i=0;i<n;i++){
  low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,d2.r);
  if(low[i].l>low[i].r)return true;
  upper=min(upper,low[i].r);
 }
 for(int j=1;j<7;j++){
  L u=min(d2.r,4*upper);
  for(int i=0;i<n;i++)if(low[i].l>upper)u=min(u,low[i].r);
  upper=u;
 }
 if(upper*4<d2.l)return true;
 for(int i=0;i<n;i++)if(low[i].l>upper)return true;
 return false;
}

int omit;
int test(Box box,int depth){
 auto [v,u,t,p]=box;
 I d2=1-p,d=rt(d2);
 if(d<v||d<t||d<u)return 1;
 V B{0,0},F{1,0},P{sq(v)/2,v*l(v)},E{1-sq(u)/2,u*l(u)};
 V Q=F-(F-P)*(sq(t)/2)-rot(F-P)*(t*l(t));
 I low[40]={sq(v),sq(u),sq(t),norm(E-Q)};
 int n=4;
 for(I x:{norm(P-E),norm(B-Q)}){if(d2<x)return 1;if(x<d2)low[n++]=x;}
 if(bad(low,n,d2))return 1;
 V C[5]={B,P,E,F,Q},X[4];
 for(int i:{0,2,3})if(i!=omit){
  I r=i==0?v:i==2?u:t,f=l(r);
  I w=p/(f+rt(d2-sq(r)/4));
  int a=i==0?3:i==2?0:1;
  V y=X[i]=C[a]+(C[i]+C[i+1]-C[a]*2)*(w/(f*2));
  for(int j=0;j<5;j++)if(j!=i&&j!=i+1)low[n++]=a==j?sq(w):norm(y-C[j]);
  for(int j:{0,2})if(j<i&&j!=omit)low[n++]=norm(y-X[j]);
 }
 if(bad(low,n,d2))return 2;
 if(depth>=8){
  auto ext=[&](auto&& self,I x,I y,int k)->bool{
   V A{x,y};
   if(dot(A,rot(Q)).l>0)return false;
   int m=n;
   for(int i=0;i<5;i++){
    I q=norm(A-C[i]);if(d2<q)return false;
    if((i!=1&&i!=2)||q<d2)low[m++]=q;
   }
   for(int i:{0,2,3})if(i!=omit)low[m++]=norm(A-X[i]);
   if(bad(low,m,d2))return false;
   if(!k){
    if(omit==0){
    auto single=[&](auto&& next,I r,int lft)->bool{
      V h=F-P;
      V U=P+(h*(1-sq(r)/2)+rot(h)*(r*l(r)))*d;
      int i=m;
      for(int j:{0,2,3,4})low[i++]=norm(U-C[j]);
      for(int j:{2,3})low[i++]=norm(U-X[j]);
      low[i++]=norm(U-A);
      if(bad(low,i,d2))return false;
      if(!lft)return true;
      L t=(r.l+r.r)/2;
      return next(next,I(r.l,t),lft-1)||next(next,I(t,r.r),lft-1);
    };
    if(!single(single,I(-S,S),depth+2))return false;
   }
    auto step=[&](auto&& next,I r,int lft)->bool{
      V W=A+V{r*l(r),1-sq(r)/2};
      if(dot(W-P,rot(E-P)).r<0)return false;
      int l=m;
      for(int i=0;i<5;i++){
       I q=norm(W-C[i]);if(I(1)<q||(d2<q&&q<I(1)))return false;
       if(q<d2)low[l++]=q;
      }
      for(int i:{0,2,3})if(i!=omit)low[l++]=norm(W-X[i]);
      if(bad(low,l,d2))return false;
      if(!lft)return true;
      L t=(r.l+r.r)/2;
      return next(next,I(r.l,t),lft-1)||next(next,I(t,r.r),lft-1);
    };
    return step(step,I(-3*S/2,3*S/2),depth+2);
   }
   if(k%2){L mid=(y.l+y.r)/2;return self(self,x,I(y.l,mid),k-1)||self(self,x,I(mid,y.r),k-1);}
   L mid=(x.l+x.r)/2;
   return self(self,I(x.l,mid),y,k-1)||self(self,I(mid,x.r),y,k-1);
  };
  if(!ext(ext,I(0,S),I(-S,0),2*depth+2))return 3;
 }
 return 0;
}
constexpr int lim=12;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){for(int o:{2,3,0}){omit=o;fill(totals,totals+5,0);
 I a(S/256,S);
 run({a,a,a,I(S/128,31*S/100)},0);
 printf("omitted %d open %lld bounds %lld hull %lld extension %lld\n",omit,totals[0],totals[1],totals[2],totals[3]);
 fflush(stdout);assert(!totals[0]);}
 
}
