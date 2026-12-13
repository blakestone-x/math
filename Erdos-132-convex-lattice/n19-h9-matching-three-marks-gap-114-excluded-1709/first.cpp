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
using Box=array<I,5>;

I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2,I p){
 L upper=d2.r;
 L tiny=max({T,d2.l/16384,sq(p).l/4});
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
struct Wing{V P,Q,X;I near;};
Wing build(V B,V R,I a,I t,I d2,int sig){
 I j=(a+t)/2,k=rt(1-sq(j));
 V e=(R-B)*j+rot(R-B)*(sig*k),N=rot(e)*(-sig);
 I H=rt(d2-sq(a)/4),l=(t-2*a)/(4*(H+k));
 return {B+e*a,R-e*t,B+e*(a/2)+N*H,sq(t)*(I(1)/4+sq(l))};
}
// Modes: 0 all d; 1 LR low; 2 PR diameter; 3 PR low.
int mode;
int test(Box box){
 auto [a,b,v,w,z]=box;
 if(mode<2){
  if(b<a)return 1;
  a.r=min(a.r,b.r);b.l=max(a.l,b.l);
 }
 I p=2*a*b*(l(a)*l(b)-a*b/4);
 I lr=1-p;
 if(mode==1)p=z;
 if(4*p.l>S)return 1;
 p.r=min(p.r,S/4);
 I d2=1-p,d=rt(d2);
 V B{0,0},F{1,0},L0{sq(a)/2,a*l(a)},R{1-sq(b)/2,b*l(b)};
 I t=p/v,s=p/w;
 if(d<t||d<s||d<v||d<w)return 1;
 t.r=min(t.r,d.r);s.r=min(s.r,d.r);
 I low[48]={sq(a),sq(b),sq(v),sq(w),sq(t),sq(s)};
 if(mode<2&&bad(low,6,d2,p))return 1;
 Wing one;
 if(mode<2)one=build(B,R,v,t,d2,-1);
 else{
   I j=mode==2?v/2:1-sq(z)/2;
   if(mode==3&&j<(v+t)/2)return 1;
   I k=mode==2?l(v):z*l(z);
   V e=R*j-rot(R)*k;
   I h=(v-t)/2,H=rt(d2-sq(v)/4),K=rt(d2-sq(h));
   one={e*v,e*h+rot(e)*K,e*(v/2)+rot(e)*H,sq(t)*(I(1)/4+sq((t-2*v)/(4*(H+K))))};
   low[4]=norm(R-one.Q);
 }
 Wing two=build(F,L0,w,s,d2,1);
 V P=one.P,Q=one.Q,U=two.P,A=two.Q,X=one.X,Z=two.X;
 // B F L R P Q U A — optional LR, PR handled by mode below.
 // BL FR BP FU RQ LA. Other lows: BU BA FP FQ LP LQ RU RA PU PA QU QA.
 V sites[10]={B,F,L0,R,P,Q,U,A,X,Z};
 int n=6;
 for(int i:{0,1,2,3,4,5}){
  int j=(i==0||i==3||i>=4)?6:4;
  low[n++]=norm(sites[i]-sites[j]);low[n++]=norm(sites[i]-sites[j+1]);
 }
 bool u=!(low[15]<d2||d2<low[15]),v0=!(low[16]<d2||d2<low[16]);
 if(!u&&!v0)return 2;
 if(u)low[15]=sq(a);
 if(v0)low[16]=sq(a);
 if(mode==1)low[n++]=lr;
 if(mode==3)low[n++]=norm(P-R);
 if(bad(low,n,d2,p))return 2;

 V Zs[4]={X,Z};
 int i0[4]={0,1,4,5},j0[4]={4,6,6,7};
 for(int i:{4,5}){
   V G=sites[i],H=sites[i+2];
   I r=low[14+3*(i-4)];
   Zs[i-2]=(G+H)*(I(1)/2)+rot(H-G)*(rt(d2-r/4)/rt(r));
 }
 for(int i=0;i<3;i++){
  int m=n;
  for(int x=0;x<8;x++)if(x!=i0[i]&&x!=j0[i])low[m++]=norm(Zs[i]-sites[x]);
  if(bad(low,m,d2,p))continue;
  for(int j=i+1;j<4;j++){
   int m2=m;
   for(int x=0;x<8;x++)if(x!=i0[j]&&x!=j0[j])low[m2++]=norm(Zs[j]-sites[x]);
   low[m2++]=norm(Zs[i]-Zs[j]);
   if(!bad(low,m2,d2,p))return 0;
  }
 }
 return 3;
}
void run(Box box,int depth){
 int r=test(box);
 if(r||depth==12){totals[r]++;return;}
 int mvars=mode%2?5:4;
 for(int mask=0;mask<(1<<mvars);mask++){
  auto b=box;
  for(int k=0;k<mvars;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){
 I a(S/256,S);
 for(mode=0;mode<4;mode++){
  fill(totals,totals+5,0);
  run({a,a,a,a,I(0,mode==1?S/4:3*S/2)},0);
  printf("mode %d open %lld bounds %lld hull %lld XZ %lld\n",mode,totals[0],totals[1],totals[2],totals[3]);fflush(stdout);
  assert(totals[0]==0);
 }
}
