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
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;


constexpr int depth=12;
long long leaves,opens,extra[4];
I c(I a){return rt(1-sq(a)*half*half);}
L tiny;
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],tiny,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

I opp(I a,I b){return 1-2*a*b*(c(a)*c(b)-a*b*half*half);}
I chord(I a,I b){return a*c(b)+b*c(a);}
bool possible(I a,I t,I s,I z,int d){
 I cs=c(s),p=2*a*s*(c(a)*cs+a*s*half*half);
 if(3*p.l>S)return false;
 tiny=T;
 I af=chord(a,z);if(!clip(af,S/128,S))return false;
 I f=(t-p/t)*half;
 if(!clip(f,-S,S))return false;
 V X={0,0},E={1,0},F=turn(E,-z),A=turn(E,a),C={sq(s)*half,-s*cs};
 V V0=F*f+rot(F)*rt(1-sq(f)),Q=V0*t;
 I hb=rt(1+p-sq(t)*half*half);
 V B=V0*(t*half)-rot(V0)*hb;
 V L0[7]={A,B,C,Q,X,E,F};
 I bc=norm(B-C);
 if(bc.l<=S&&bc.r>=S)bc=sq(a);
 I low[56]={sq(a),sq(af),sq(z),sq(s),sq(t),norm(C-Q),bc,opp(z,s),norm(E-Q),norm(B-E),norm(B-A),norm(A-Q),sq(p*half/t)+sq(hb-rt(1-sq(f)))};
 if(bad(low,13))return false;
 if(d<5)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V R=F*(sq(h)*half)+rot(F)*(h*c(h));
  int n=13;
  for(int j=0;j<6;j++)low[n++]=j==4?sq(h):norm(R-L0[j]);
  if(bad(low,n))return false;
  if(e>=d+1){
   for(int j:{0,3}){
    I r=low[13+j];
    V P=(R-L0[j])*(I(1)/rt(r));if(!clip(P.x,-S,S)||!clip(P.y,-S,S))return false;
    if(j==0)P=P*(-1);
    V Z=(R+L0[j])*half-rot(P)*rt(1-r*half*half);
    for(int i=0;i<7;i++)if(i!=j)low[n++]=norm(Z-L0[i]);
    if(bad(low,n))return false;
   }
   return true;
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
}
void go(I x,I b,I s,I z,int d){
 if(!possible(x,b,s,z,d)){leaves++;return;}
 if(d==depth){if(opens++<3)printf("open %.8f %.8f %.8f %.8f\n",x.l/double(S),b.l/double(S),s.l/double(S),z.l/double(S));return;}
 auto halves=[](I a,bool split=true){
  if(!split)return vector<I>{a};
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x))for(I B:halves(b))for(I S0:halves(s))for(I Z:halves(z))go(X,B,S0,Z,d+1);
}
int main(){
  I a(S/128,S);
  go(a,a,a,a,0);
  printf("eight primary leaves %lld open %lld R %lld\n",leaves,opens,extra[0]);
  assert(!opens);
}
