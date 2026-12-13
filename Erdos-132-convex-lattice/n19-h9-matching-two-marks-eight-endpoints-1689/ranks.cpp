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


namespace eight {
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
  if(low[15].l<=S&&low[15].r>=S)low[15]=sq(h); // RC optional
  if(bad(low,n))return false;
  if(e>=d+1){
   for(int j:{0,3}){n=19;
    I r=low[13+j];
    V P=(R-L0[j])*(I(1)/rt(r));if(!clip(P.x,-S,S)||!clip(P.y,-S,S))continue;
    if(j==0)P=P*(-1);
    V Z=(R+L0[j])*half-rot(P)*rt(1-r*half*half);
    for(int i=0;i<7;i++)if(i!=j)low[n++]=norm(Z-L0[i]);
    if(!bad(low,n))return true;
   }
   return false;
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
}
void go(I x,I b,I s,I z,int d){
 if(!possible(x,b,s,z,d)){leaves++;return;}
 if(d==depth){opens++;return;}
 auto halves=[](I a,bool split=true){
  if(!split)return vector<I>{a};
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x))for(I B:halves(b))for(I S0:halves(s))for(I Z:halves(z))go(X,B,S0,Z,d+1);
}
void run(){
  I a(S/128,S);
  go(a,a,a,a,0);
  printf("eight primary leaves %lld open %lld R %lld\n",leaves,opens,extra[0]);
  assert(!opens);
}

}
namespace nine {
int mode;
constexpr int depth=15;
long long leaves,opens,extra[2];
I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

int which,side;
bool possible(I x,I y,I z,int d){
 I s=y*z,t=z,u=x,v=x*y;
 if(which){swap(s,t);swap(u,v);}
 if(s.r<S/128||t.r<S/128)return false;
 I p=x*y*z;

 if(3*p.l>S)return false;
 I D=rt(1+p);
 I i=(s+u)*half/D,j=(t+v)*half/D;
 if(!clip(i)||!clip(j))return false;
 V U={i,-rt(1-sq(i))},V0={j,rt(1-sq(j))};
 V X={0,0},E={D,0},C=U*s,Q=V0*t;
 I a=mode?(s-u)*half:s*half,b=mode?t*half:(t-v)*half,f=mode?(t-v)*half:t*half;
 if(!clip(a,-S,S)||!clip(b,-S,S)||!clip(f,-S,S))return false;
 I ha=rt(1+(1-mode)*p-sq(a)),hb=rt(1+mode*p-sq(b)),hf=rt(1-sq(f));
 V A=U*a+rot(U)*ha,B=V0*b-rot(V0)*hb,F=V0*f-rot(V0)*hf;
 I ae=sq(mode?u:u*half)+sq(ha+D*U.y),be=sq(mode?v*half:v)+sq(hb-D*V0.y),ef=sq(mode?v:v*half)+sq(hf-D*V0.y),bf=sq(v*half)+sq(hb-hf);
 V L0[7]={A,B,C,Q,X,E,F};
 I low[48]={ae,be,norm(A-F),bf,norm(A-B),norm(C-Q),ef,sq(s),sq(t),norm(A-Q),norm(B-C),norm(F-C)};
 if(bad(low,12))return false;
 if(d<6)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V R=F*(sq(h)*half)+rot(F)*(h*c(h));
  int n=12;
  for(int j=0;j<6;j++)low[n++]=j==4?sq(h):norm(R-L0[j]);
  if(low[14].l<=S&&low[14].r>=S)low[14]=sq(h); // RC optional
  if(bad(low,n))return false;
  if(e>=d+1){
   for(int j:{3}){n=18;
    I r=low[12+j];
    V P=(R-L0[j])*(I(1)/rt(r));if(!clip(P.x,-S,S)||!clip(P.y,-S,S))continue;
    if(j==0)P=P*(-1);
    V Z=(R+L0[j])*half-rot(P)*rt(1-r*half*half);
    for(int i=0;i<7;i++)if(i!=j)low[n++]=norm(Z-L0[i]);
    if(!bad(low,n))return true;
   }
   return false;
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
}
void go(I x0,I y0,I z0,int d){
 if(!possible(x0,y0,z0,d)){leaves++;return;}
 if(d==depth){opens++;return;}
 auto halves=[](I a){
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I x:halves(x0))for(I y:halves(y0))for(I z:halves(z0))go(x,y,z,d+1);
}
void run(){
 mode=1;{
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=0;
  for(which=0;which<2;which++)go(I(0,S*9/4),a,a,0);
  printf("nine primary leaves %lld open %lld R %lld\n",leaves,opens,extra[0]);fflush(stdout);assert(!opens);
 }
}

}
int main(){eight::run();nine::run();}
