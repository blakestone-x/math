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

I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

namespace seven {
constexpr int depth=15;
long long leaves,opens,trials;
int which,side; bool flip;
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
 I a=s*half,b=(t-v)*half,f=t*half;
 if(!clip(a,-S,S)||!clip(b,-S,S)||!clip(f,-S,S))return false;
 I ha=rt(1+p-sq(a)),hb=rt(1-sq(b)),hf=rt(1-sq(f));
 V A=U*a+rot(U)*ha,B=V0*b-rot(V0)*hb,F=V0*f-rot(V0)*hf;
 I ae=sq(u*half)+sq(ha+D*U.y),be=sq(v)+sq(hb-D*V0.y),ef=sq(v*half)+sq(hf-D*V0.y),bf=sq(v*half)+sq(hb-hf);
 V L0[7]={A,B,C,Q,X,E,F};
 I low[48]={ae,be,norm(A-F),bf,norm(A-B),norm(C-Q),ef,sq(s),sq(t),norm(A-Q),norm(B-C),norm(F-C)};
 if(bad(low,12))return false;
 if(d<6)return true;
 I ab=low[4];V G=(B-A)*(I(1)/rt(ab)); if(!clip(G.x,-S,S)||!clip(G.y,-S,S))return false;
 V W=(B+A)*half-rot(G)*rt(1-ab*half*half);
 if(flip){
  swap(A,B);swap(C,Q);
  A.y=-A.y;B.y=-B.y;C.y=-C.y;Q.y=-Q.y;F.y=-F.y;W.y=-W.y;
  L0[0]=A;L0[1]=B;L0[2]=C;L0[3]=Q;L0[6]=F;
 }
 int n=12;
 for(int j=2;j<7;j++)low[n++]=norm(W-L0[j]);
 if(bad(low,n))return false;
 if(d<7)return true;
 auto ext=[&](auto&&self,I w,int i)->bool{
  trials++;
  V H=side?C:B; // R marked C or B
  V K=side?Q:A; // K chosen on the corresponding side
  I y=low[side?5:4];I q=rt(y);
  V v=(K-H)*(I(1)/q);
  if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
  I f=(1+y-sq(w))/(2*q);if(!clip(f))return false;
  // C,Q,R clockwise, B,A,R counterclockwise
  V R=H+v*f+rot(v)*((side?-1:1)*rt(1-sq(f)));
  int u=n;
  for(int j=0;j<7;j++)if(j!=(side?2:1)){I val=j==(side?3:0)?sq(w):norm(R-L0[j]);if(j==(side?1:2)&&val.l<=S&&val.r>=S)val=sq(w);low[u++]=val;}
  low[u++]=norm(R-W);
  if(bad(low,u))return false;
  if(i>=d+1)return true;
  L mid=(w.l+w.r)/2;return self(self,I(w.l,mid),i+1)||self(self,I(mid,w.r),i+1);
 };
 return ext(ext,I(S/128,S),0);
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
 for(side=0;side<3;side++){
  flip=side==2;
  I a(S/128,S);leaves=opens=trials=0;
  for(which=0;which<2;which++)go(I(0,S*9/4),a,a,0);
  printf("seven side %d leaves %lld open %lld R %lld\n",side,leaves,opens,trials);fflush(stdout);assert(!opens);
 }
}
}


namespace six {
constexpr int depth=12;
long long leaves,opens,trials;
int mode;
int style;
bool extend(V *L0,I *low,int n0,int d,I p){
 V A=L0[0],B=L0[1],Q=L0[3],C=L0[2];I D=rt(1+p);
 if(bad(low,n0))return false;
 if(d<5)return true;
 V M;
 if(style==2){
  I aq=low[9];
  V v=(Q-A)*(I(1)/rt(aq));
  if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
  M=(A+Q)*half+rot(v)*c(rt(aq));
  for(int j:{1,2,4,5,6})low[n0++]=norm(M-L0[j]);
  if(bad(low,n0))return false;
 }
 auto add=[&](auto&&self,I h,int e)->bool{
  trials++;
  int n=n0;V R;
  if(style==2){
   R=M+turn((A-M)*D,h);
   for(int j=0;j<7;j++)low[n++]=j==0?sq(D-1)+D*sq(h):norm(R-L0[j]);
   if(bad(low,n))return false;
  }else{
   M=style?Q+turn((B-Q)*(I(1)/D),-h):A+turn((C-A)*(I(1)/D),h);
   for(int j=0;j<7;j++)if(j!=(style?3:0))low[n++]=j==(style?1:2)?sq(D-1)+D*sq(h):norm(M-L0[j]);
   if(bad(low,n))return false;
   if(e>=d+1){
    V H=style?C:B;
    I g=rt(low[n0+(style?2:0)]),f=(g-p/g)*half;
    if(!clip(f,-S,S))return false;
    V v=(M-H)*(I(1)/g);
    if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
    R=H+v*f+rot(v)*((style?1:-1)*rt(1-sq(f)));
    for(int j=0;j<7;j++)if(j!=(style?2:1))low[n++]=norm(R-L0[j]);
    if(bad(low,n))return false;
   }
  }
  if(e>=d+1){
   int ok=0;
   for(int k=0;k<4;k++){
    V U=k==1||k==2?M:R,H=L0[k],v=U-H;
    I r=norm(v);if(!clip(r,T,S))continue;
    V W=(U+H)*half+rot(v)*((k==0||k==2?1:-1)*c(rt(r))/rt(r));
    int t=n;
    for(int j=0;j<7;j++)if(j!=k)low[t++]=norm(W-L0[j]);
    low[t++]=norm(W-(k==1||k==2?R:M));
    if(!bad(low,t)&&++ok>=2)return true;
   }
   return false;
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(0,S),0);
}
// Modes 0,1: a<=b before the optional exchange.
I chord(I a,I b){return a*c(b)+b*c(a);}
bool possible(I x,I b,I s,I z,int d){
 I a=x*b,ca=c(a),cb=c(b),cs=c(s);
 if(a.r<S/128)return false;
 I f=x*s*(ca*cs+a*s*half*half),p=2*b*f;
 if(3*p.l>S)return false;
 I m=b*half-f;
 if(!clip(m,-S,S))return false;
 I k=rt(1-sq(m)),ct2=half*(1+cb*k+b*m*half),ct=rt(ct2);
 if(!clip(ct,rt(3).l/2,S))return false;
 I t=(b*k*half-cb*m)/ct;
 if(!clip(t,S/128,s.r))return false;
 ct=c(t);
 if(mode==1){swap(a,b);swap(s,t);cs=c(s);ct=c(t);}
 I af=chord(a,z),be=chord(b,z);
 if(!clip(af,S/128,S)||!clip(be,S/128,S))return false;
 I ab=chord(af,b);if(!clip(ab,S/128,S))return false;
 V X={0,0},E={1,0},F=turn(E,-z),A=turn(E,a),B=turn(E,-be),C={sq(s)*half,-s*cs},Q=turn({sq(t)*half,t*ct},-z);
 V L0[7]={A,B,C,Q,X,E,F};
 I low[56]={sq(a),sq(b),sq(af),sq(be),sq(ab),norm(C-Q),sq(z),sq(s),sq(t),norm(A-Q),norm(B-C),norm(F-C),norm(E-Q)};
 return extend(L0,low,13,d,p);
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
 for(style=0;style<3;style++)for(mode=0;mode<1+(style==2);mode++){
  I a(S/128,S);leaves=opens=trials=0;
  go(a,a,a,a,0);
  printf("six style %d mode %d leaves %lld open %lld M %lld\n",style,mode,leaves,opens,trials);fflush(stdout);assert(!opens);
 }
}
}


int main(){seven::run();six::run();}
