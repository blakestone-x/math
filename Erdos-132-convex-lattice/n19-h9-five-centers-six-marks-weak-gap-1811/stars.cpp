#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
#include <vector>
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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
int ranktest(I m2,I *lows,int n){
 L upper=m2.r;
 for(int i=0;i<n;i++)upper=min(upper,lows[i].r);

 for(int r=1;r<=6;r++){
   L next=min(4*upper,S);
   for(int i=0;i<n;i++)if(lows[i].l>upper)next=min(next,lows[i].r);
   upper=next;
 }
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}

I half=I(1)/2;

constexpr L T=S/16384;


long long leaves,opens;
void run(I x,I y,int d){
 I p=x*y;
 if(!clip(p,S/128,S)){leaves++;return;}
 I z=(y-x)*half,b0=rt(1-sq(z)),u=(1-p)*half,H=rt(1-sq(u));
 V P{0,0},Q{1,0},X{1+x*z,x*b0},Y{y*z,y*b0},R{1-u,H},A{u,H},W{half,H-rt(1-sq(p*half))};
 I lo[32]={sq(x),sq(y),sq(p),norm(X-R),norm(X-A),norm(Y-R),norm(Y-A)};
 int n=7;
 for(V a:{P,Q,X,Y})lo[n++]=norm(W-a);
 for(int i=0;i<n;i++)if(!clip(lo[i],T,S)){leaves++;return;}
 if(ranktest(I(T,S),lo,n)){leaves++;return;}
 I f=rt(lo[6]);
 V U=(Y+A)*half+rot(Y-A)*(rt(1-sq(f*half))/f);
 for(V a:{P,Q,X,R,W})lo[n++]=norm(U-a);
 for(int i=0;i<n;i++)if(!clip(lo[i],T,S)){leaves++;return;}
 if(ranktest(I(T,S),lo,n)){leaves++;return;}
 if(d==19){opens++;return;}
 L xm=(x.l+x.r)/2,ym=(y.l+y.r)/2;
 for(I a:{I(x.l,xm),I(xm,x.r)})for(I b:{I(y.l,ym),I(ym,y.r)})run(a,b,d+1);
}
int main(){run(I(S/128,S),I(S/128,S),0);printf("closed %lld open %lld\n",leaves,opens);assert(!opens);}
