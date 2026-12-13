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
 assert(n>0&&n<=50);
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


int mode;
bool clip(I &x,L a,L b){
 x.l=max(x.l,a);x.r=min(x.r,b);return x.l>x.r;
}
V unit(V a,I r){
 V w=a*(1/rt(r));
 if(clip(w.x,-S,S))w.x=I(-S,S);
 if(clip(w.y,-S,S))w.y=I(-S,S);
 return w;
}
int test(Box box,int depth){
 auto [v,u,t,z]=box;
 if(!mode)t=u;
 V B{0,0},F{1,0},P{sq(v)/2,v*l(v)},E{1-sq(u)/2,u*l(u)};
 // Mode 0 has t=u; modes 1,2 use t; modes 3,4 recover Q using Y.
 V Q,Y;
 I d2=1-z;
 if(mode>=3){
   I h=(sq(u)+z)/(2*u);
   if(clip(h,-S,S))return 1;
   V e{-u/2,l(u)};
   Y=F+e*h+rot(e)*rt(1-sq(h));
   if(clip(Y.x,0,S)||clip(Y.y,0,S))return 1;
   I r=norm(Y-P);if(clip(r,T,d2.r))return 1;
   I a=(r+z)/(2*rt(r));if(clip(a,-S,S))return 1;
   V j=unit(Y-P,r);
   Q=P+j*a+rot(j)*rt(1-sq(a));
   if(clip(Q.x,0,S)||clip(Q.y,-S,0))return 1;
   t=rt(norm(Q-F));
 }
 else Q=F-(F-P)*(sq(t)/2)-rot(F-P)*(t*l(t));
 auto dist=[](I a,I b){return 1-a*b*(2*l(a)*l(b)-a*b/2);};
 I pe=dist(v,u),bq=dist(v,t);
 if(mode<3)d2=I(max(pe.l,bq.l),max(pe.r,bq.r));
 if(d2.l>S||d2.r<69*S/100)return 1;
 d2.l=max(d2.l,69*S/100);d2.r=min(d2.r,S);
 I d=rt(d2);
 if(d<v||d<t||d<u)return 1;
 I low[60]={sq(v),sq(u),sq(t),norm(E-Q)};
 int n=4;
 for(I x:{pe,bq}){if(d2<x)return 1;if(mode>=3||x<d2)low[n++]=x;}
 if(mode>=3){for(V H:{B,P})low[n++]=norm(Y-H);bq=norm(Q);}
 if(bad(low,n,d2))return 1;
 V A,W;
 if(mode==0)A={box[2],-z};
 if(mode>=2){
   if(clip(bq,T,d2.r))return 1;
   I x=mode==4?(bq+d2-1)/(2*rt(bq)):rt(bq)/2;
   V h=unit(Q,bq);
   W=h*x+rot(h)*rt(d2-sq(x));
   if(clip(W.x,0,S)||clip(W.y,0,S))return 1;
   for(V H:{P,E})low[n++]=norm(W-H);
   I wf=norm(W-F);
   if(d2<wf)return 1;
   if(mode==4){if(wf<d2||d2<wf)return 1;}
   else low[n++]=wf;
   if(bad(low,n,d2))return 1;
 }
 if(mode==2){
   I h=norm(W-E);if(clip(h,T,d2.r))return 1;
   V e=unit(W-E,h);I x=(h+d2-1)/(2*rt(h));
   if(clip(x,-S,S))return 1;
   A=E+e*x+rot(e)*rt(d2-sq(x));
 }
 if(mode==1||mode>=3){
   if(clip(pe,T,d2.r))return 1;
   A=(P+E)*(I(1)/2)-rot(unit(E-P,pe))*rt(d2-pe/4);
 }
 if(mode>=2){
   // Crossed equal sides at B,W,E,A.
   V g=E-W; I r=norm(g),p=1-d2;
   if(clip(r,T,d2.r))return 1;
   I a=sq(p)/r;
   low[n++]=a;
   V A1=g*(p/r);
   if(clip(A.x,A1.x.l,A1.x.r)||clip(A.y,A1.y.l,A1.y.r))return 1;
   if(mode>=3){
    I ac=A.x*g.y-A.y*g.x;if(ac<0||I(0)<ac)return 1;
    I ad=dot(A,g);if(p<ad||ad<p)return 1;
    I a2=norm(A); if(a<a2||a2<a)return 1;
   }
 }
 if(clip(A.x,0,S)||clip(A.y,-S,0))return 1;
 if(mode>=2){
    I aw=norm(A-W);if(aw<1||I(1)<aw)return 1;
 }
 if(A.y.l>0||dot(A,rot(Q)).l>0)return 1;
 V C[6]={B,P,E,F,Q,A},X[6];
 for(int i=0;i<5;i++){
   I q=norm(A-C[i]);if(d2<q)return 1;
   if((mode==2&&i==1)||(i!=1&&i!=2)||q<d2)low[n++]=q;
 }
 if(bad(low,n,d2))return 1;
 for(int i:{4,5}){
   V vec=C[(i+1)%6]-C[i];I r=norm(vec);
   r.l=max(r.l,T);r.r=min(r.r,d2.r);if(r.l>r.r)return 1;
   V y=X[i]=(C[(i+1)%6]+C[i])*(I(1)/2)-rot(vec)*(rt(d2-r/4)/rt(r));
   for(int j=0;j<6;j++)if(j!=i&&j!=(i+1)%6)low[n++]=norm(y-C[j]);
 }
 low[n++]=norm(X[4]-X[5]);
 if(mode>=2)for(int j:{4,5})low[n++]=norm(W-X[j]);
 if(mode==2){
    // Crossed equal sides at Y,W,Q,A.
    V g=A-Q;I r=norm(g);
    if(clip(r,T,d2.r))return 2;
    V Y=W+g*((1-d2)/r);
    if(clip(Y.x,0,S)||clip(Y.y,0,S))return 2;
    I yf=norm(Y-F);if(yf<d2||d2<yf)return 2;
    for(V H:{B,P,E,W,X[4],X[5]})low[n++]=norm(Y-H);
    I aq=norm(Y-Q),aa=norm(Y-A);
    if(aq<1||I(1)<aq||aa<d2||d2<aa)return 2;
 }
 if(mode>=3){
    for(V H:{W,A,X[4],X[5]})low[n++]=norm(Y-H);
 }
 if(bad(low,n,d2))return 2;
 if(depth>=7){
    auto step=[&](auto&& next,I r,int lft)->bool{
      V W=A+V{r*l(r),1-sq(r)/2};
      if(dot(W-P,rot(E-P)).r<0)return false;
      int i=n;
      bool both=norm(A-P)<d2&&norm(A-E)<d2;
      for(int j=0;j<5;j++){
       I q=norm(W-C[j]);if(I(1)<q||(d2<q&&q<I(1)))return false;
       if(both&&(j==0||j==4)&&(q<d2||d2<q))return false;
       if(j!=4&&d2<q)return false;
       if(j==1||j==2||q<d2)low[i++]=q;
      }
      for(int j:{4,5})low[i++]=norm(W-X[j]);
      if(bad(low,i,d2))return false;
      if(!lft)return true;
      L t=(r.l+r.r)/2;
      return next(next,I(r.l,t),lft-1)||next(next,I(t,r.r),lft-1);
    };
    if(mode<2&&!step(step,I(-3*S/2,3*S/2),depth+2))return 3;
    for(int h0:{1,2}){
      V h=C[h0==1?3:0]-C[h0];
      auto one=[&](auto&& next,I r,int lft)->bool{
       V U=C[h0]+(h*(1-sq(r)/2)+rot(h)*(r*l(r)))*d;
       int cap=n;
       for(int j=0;j<6;j++)if(j!=h0)low[cap++]=norm(U-C[j]);
       for(int j:{4,5})low[cap++]=norm(U-X[j]);
       if(mode>=2)low[cap++]=norm(U-W);
       if(mode>=3)low[cap++]=norm(U-Y);
       if(bad(low,cap,d2))return false;
       if(!lft)return true;
       L t=(r.l+r.r)/2;
       return next(next,I(r.l,t),lft-1)||next(next,I(t,r.r),lft-1);
      };
      if(one(one,I(-S,S),depth+2))return 0;
    }
    return 4;
 }
 return 0;
}
constexpr int lim=13;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<((mode>0)?8:16);mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   if((mode>=3&&k==2)||((mode==1||mode==2)&&k==3))continue;
   L m=(b[k].l+b[k].r)/2;
   if(mask>>(mode>=3&&k==3?2:k)&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){for(mode=0;mode<=4;mode++){fill(totals,totals+5,0);
 I a(S/256,S);
 run({a,a,mode?a:I(0,S),I(0,mode>=3?31*S/100:(mode?0:S))},0);
 printf("mode %d open %lld bounds %lld hull %lld W %lld U %lld\n",mode,totals[0],totals[1],totals[2],totals[3],totals[4]);
 fflush(stdout);assert(totals[0]==0);}
 
}
