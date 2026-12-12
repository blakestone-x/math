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
 if(side){swap(A,B);swap(C,Q);A.y=-A.y;B.y=-B.y;C.y=-C.y;Q.y=-Q.y;F.y=-F.y;L0[0]=A;L0[1]=B;L0[2]=C;L0[3]=Q;L0[6]=F;}
 auto add=[&](auto&&rec,I h,int i)->bool{
  extra[0]++;
  V J=E+(Q-E)*(sq(h)*half)-rot(E-Q)*(h*c(h));
  int n=12;
  for(int j=0;j<7;j++)if(j!=3)low[n++]=j==5?sq(h):norm(J-L0[j]);
  if(bad(low,n))return false;
  if(i>=d+1){
   if(d<8)return true;
   auto center=[&](auto&&rec,I r,int i)->bool{
    extra[1]++;
    V R=Q+(J-Q)*(sq(r)*half)-rot(Q-J)*(r*c(r));
    int k=n;
    for(int j=0;j<7;j++){
     I val=j==3?sq(r):norm(R-L0[j]);
     if(mode==1&&j==6){if(val.r<S||val.l>S)return false;val=sq(r);}
     if(mode==0&&(j==1||j==2)&&val.l<=S&&val.r>=S)val=sq(r);
     low[k++]=val;
    }
    if(bad(low,k))return false;
    if(i>=d+1){
     I ra=low[n];
     V G=(A-R)*(I(1)/rt(ra)); if(!clip(G.x,-S,S)||!clip(G.y,-S,S))return false;
     V Z=(A+R)*half-rot(G)*rt(1-ra*half*half);
     for(int j=1;j<7;j++)low[k++]=norm(Z-L0[j]);
     low[k++]=norm(Z-J);
     return !bad(low,k);
    }
    L mid=(r.l+r.r)/2; return rec(rec,I(r.l,mid),i+1)||rec(rec,I(mid,r.r),i+1);
   };
   return center(center,I(S/128,S),0);
  }
  L mid=(h.l+h.r)/2; return rec(rec,I(h.l,mid),i+1)||rec(rec,I(mid,h.r),i+1);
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
int main(){
 for(mode=0;mode<2;mode++)for(side=0;side<2-mode;side++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=0;
  for(which=0;which<2;which++)go(I(0,S*9/4),a,a,0);
  printf("mode %d side %d leaves %lld open %lld J %lld R %lld\n",mode,side,leaves,opens,extra[0],extra[1]);fflush(stdout);assert(!opens);
 }
}
