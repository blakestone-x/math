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


int test(Box box,int depth){
 auto [a,g,s,c,p]=box;
 I x=g*(1+s),y=g*(1-s);
 if(a*I(min(x.l,y.l),min(x.r,y.r))<p)return 1;
 if(p.l>31*S/100)return 1;
 I d2=1-p;
 d2.l=max(d2.l,69*S/100);
 I d=rt(d2);
 if(d<a||d<g||d<c)return 1;
 I fx=(a+x)/2,qx=(a+y)/2;
 if(fx.l>S||qx.l>S)return 1;
 I L1=rt(1-sq(fx)),L2=rt(1-sq(qx)),den=L1+L2;
 if(den.r<S/2)return 1;
 den.l=max(den.l,S/2);
 I h=s*(a+g)/den,b2=sq(g)*(1+sq(h));
 if(d2<b2)return 1;
 I ld=rt(d2-sq(a)/4);
 I Z=rt((d2-b2/4)/(1+sq(h)));
 V B{0,0},P{a,0},F{fx,-L1},Q{a-qx,-L2};
 V X{a/2,-ld},Y{a/2+g*s/2-h*Z,-den/2+Z};
 auto nx=[&](I x,I L){return sq(x)/4+sq((p-a*x/2-sq(x)/4)/(L+ld));};
 I low[40]={sq(a),b2,nx(x,L1),nx(y,L2),norm(Y),norm(P-Y),norm(X-Y),1-a*I(max(x.l,y.l),max(x.r,y.r))};
 auto turn=[](V h,I v){return h*(1-sq(v)/2)+rot(h)*(v*l(v));};
 V E=turn(F,c);
 low[8]=sq(c);
 low[9]=norm(E-P);low[10]=norm(E-Q);low[11]=norm(E-X);low[12]=norm(E-Y);
 low[13]=1-a*I(min(x.l,y.l),min(x.r,y.r));
 if(bad(low,14,d2))return 1;
 {
   I w=p/(rt(1-low[8]/4)+rt(d2-low[8]/4));
   V U=(E+F)*(w/(2*rt(1-low[8]/4)));
   int n=14;
   low[n++]=sq(w);
   for(V H:{P,Q,X,Y})low[n++]=norm(U-H);
   return bad(low,n,d2)?2:0;
 }
}
constexpr int lim=14;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<32;mask++){
  auto b=box;
  for(int k=0;k<5;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){{fill(totals,totals+5,0);
 I a(S/256,S);run({a,I(0,S),I(-S,S),a,I(0,31*S/100)},0);
 printf("shared open %lld core %lld shared %lld\n",totals[0],totals[1],totals[2]); assert(!totals[0]);}
}
