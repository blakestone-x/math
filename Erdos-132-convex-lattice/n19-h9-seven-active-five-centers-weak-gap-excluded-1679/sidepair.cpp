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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

using Box=array<I,3>;
I l(I a){return rt(1-sq(a)/4);}
L ct[4];
I half(S/2,S/2);
constexpr L T=S/16384;
constexpr int depth=13; L extra{};
bool bad(I*low,int n,L tiny){
 L upper=S;
 for(int i=0;i<n;i++){
   low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,S);
   if(low[i].l>low[i].r)return true;
   upper=min(upper,low[i].r);
 }
 for(int i=0;i<6;i++){
   L val=min(upper*4,S);
   for(int j=0;j<n;j++)if(low[j].l>upper)val=min(val,low[j].r);
   upper=val;
 }
 if(upper*4<S)return true;
 for(int j=0;j<n;j++)if(low[j].l>upper)return true;
 return false;
}

V turn(V t,I r){return t*(1-sq(r)*half)+rot(t)*(r*l(r));}
int mode;
int test(Box b,int dep){
 I a=b[0],c=b[1],h=b[2],p=a*c;
 if(4*p.l>S)return 1;
 I L0=l(a-c);
 V B={0,0},P={a,0},F={(a+c)*half,-L0},Q={(a-c)*half,-L0};
 V X={a*half,-l(a)};
 V v={1-sq(h)*half,-h*l(h)};
 I g=a*v.x+rt(1-sq(a*v.y));
 g.l=max(g.l,S/128);g.r=min(g.r,S);if(g.l>g.r)return 1;
 V A=v*g,Z=A*half+rot(v)*l(g);
 I t=rt(norm(Q-A));
 t.l=max(t.l,S/128);t.r=min(t.r,S);if(t.l>t.r)return 1;
 V Y=(Q+A)*half+rot(Q-A)*(l(t)/t);
 L tiny=max(T,sq((rt(3+4*p)-rt(3))*half).l);
 V sites[8]={B,P,F,Q,X,Z,A,Y};
 I u[40]={sq(a),sq(c),norm(F-X),sq(g),sq(t),norm(A-X),norm(X-Z),norm(Z-P),norm(Z-F),norm(Z-Q),norm(A-F),norm(Y-B),norm(Y-P),norm(Y-F),norm(Y-X),norm(Y-Z)};
 if(bad(u,16,tiny))return 2;
 if(dep<7)return 0;
 auto add=[&](auto&&rec,int d,I z)->bool{
  extra++;

  V U=P+turn(X-P,-z);
  int n=16;
  for(int j=0;j<8;j++)if(j!=1)u[n++]=j==4?sq(z):norm(U-sites[j]);
  if(bad(u,n,tiny))return false;
  if(d>=dep+3)return true;
  L mid=(z.l+z.r)/2;
  return rec(rec,d+1,{z.l,mid})||rec(rec,d+1,{mid,z.r});
 };
 return add(add,0,{S/128,S})?0:3;
}
void go(Box b,int dep){
 int r=test(b,dep);
 if(r||dep>=depth){ct[r]++;return;}
 for(int i=0;i<8;i++){
   auto t=b;
   for(int j=0;j<3;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1);
 }
}
int main(){
 for(mode=0;mode<1;mode++){fill(ct,ct+4,0);extra=0;printf("mode %d ",mode);
 I a(S/128,S);go({a,a,{0,2*S}},0);
 printf("sidepair primary leaves %ld, open %ld, bounds %ld, base %ld, extensions %ld, first-chord boxes %ld\n",
        ct[0]+ct[1]+ct[2]+ct[3],ct[0],ct[1],ct[2],ct[3],extra);
 fflush(stdout);assert(!ct[0]);}
}
