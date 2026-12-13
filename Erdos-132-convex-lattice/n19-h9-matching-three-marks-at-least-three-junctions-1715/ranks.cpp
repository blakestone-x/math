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


int test(Box box){
 auto [v,t,h,z]=box;
 I p=v*t;
 if(p.l>S/4)return 1;
 p.r=min(p.r,S/4);
 I d2=1-p,d=rt(d2);
 if(d<v||d<t)return 1;
 I j=(v+t)/2,k=rt(1-sq(j));
 V e{j,k},f{1-sq(h)/2,h*l(h)},g=f*(1-sq(z)/2)+rot(f)*(z*l(z));
 if(e.y<f.y||f.x<e.x)return 1;
 V B{0,0},F{1,0},P=e*v,Q=F-e*t,E=f*d,A=E-g;
 if(A.y.l>0)return 1;
 V c[6]={B,P,E,F,Q,A};
 I low[48]={sq(v),norm(P-E),sq(p/(1+d))+d*sq(h),sq(t),norm(Q-A),sq(p/(1+d))+d*sq(z),norm(E-Q),norm(F-A),norm(P-A)};
 if(bad(low,9,d2,p))return 2;
 I r=low[2],s=p/r;
 I bz=p/rt(r);if(d<bz)return 2;bz.r=min(d.r,bz.r);V Z=(F-E)*(bz/rt(r));
 if(Z.x.l>S||Z.x.r< -S||Z.y.l>S||Z.y.r< -S)return 2;
 Z.x.l=max(-S,Z.x.l);Z.x.r=min(S,Z.x.r);Z.y.l=max(-S,Z.y.l);Z.y.r=min(S,Z.y.r);
 low[9]=p*s;low[10]=norm(Z-P);low[11]=norm(Z-Q);low[12]=norm(Z-A);
 if(bad(low,13,d2,p))return 2;
 I w=low[12],l=(w+p)/(2*rt(w));
 if(I(1)<l)return 2;l.r=min(l.r,S);
 V LZ=(Z-A)*(I(1)/rt(w));if(LZ.x.l>S||LZ.x.r< -S||LZ.y.l>S||LZ.y.r< -S)return 2;
 LZ.x.l=max(-S,LZ.x.l);LZ.x.r=min(S,LZ.x.r);LZ.y.l=max(-S,LZ.y.l);LZ.y.r=min(S,LZ.y.r);
 V X=A+LZ*l-rot(LZ)*rt(1-sq(l));
 I a=norm(X-Q);if(a<d2||d2<a)return 2;
 low[13]=norm(X-B);low[14]=norm(X-P);low[15]=norm(X-E);low[16]=norm(X-F);
 if(bad(low,17,d2,p))return 2;
 V Y[6];I list[6][6];int good=0;
 for(int i:{0,3,2,4}){
  int j=(i+1)%6;
  I r=low[i];V u;
  if(i==0)u=e;else if(i==3)u=e*(-1);else u=(c[j]-c[i])*(I(1)/rt(r));
  V y=Y[i]=(c[i]+c[j])*(I(1)/2)-rot(u)*rt(d2-r/4);
  int n=17;low[n++]=norm(y-Z);low[n++]=norm(y-X);
  for(int a=0;a<6;a++)if(a!=i&&a!=j)low[n++]=norm(y-c[a]);
  if(bad(low,n,d2,p))continue;
  good|=1<<i;
  copy(low+17,low+23,list[i]);
 }
 if(__builtin_popcount(good)<2)return 3;

 for(int i=0;i<6;i++)if(good>>i&1){
  copy(list[i],list[i]+6,low+17);
  for(int j=i+1;j<6;j++)if(good>>j&1){
   if(i==0&&j==3)continue;
   copy(list[j],list[j]+6,low+23);
   low[29]=norm(Y[i]-Y[j]);
   if(bad(low,30,d2,p))continue;
   return 0;
  }
 }
 return 4;
}
constexpr int lim=11;
void run(Box box,int depth){
 int r=test(box);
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
int main(){
 I a(S/256,S),b(0,S);
 run({a,a,b,b},0);
 printf("open %lld bounds %lld hull %lld single %lld pair %lld\n",totals[0],totals[1],totals[2],totals[3],totals[4]);
 assert(totals[0]==0);
}
