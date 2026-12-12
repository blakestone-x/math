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
constexpr int depth=14; L extra{};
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
int mode,kind;
V turn(V t,I r){return t*(1-sq(r)*half)+rot(t)*(r*l(r));}
int test(Box b,int dep){
 I a=b[0],c=b[1],h=b[2],p=a*c;
 if(4*p.l>S)return 1;
 I D=rt(1+p),L0=l(a-c);
 V B={0,0},P={a,0},F={(a+c)*half,-L0},Q={(a-c)*half,-L0};
 V X={a*half,-l(a)},Y={a*half,-L0+l(c)},E=turn(F,h);
 V O=mode?Y:X;
 auto k=mode?2:0;
 I tinyx=(rt(3+4*p)-rt(3))*half;
 L tiny=max(T,sq(tinyx).l);
 V sites[6]={B,P,F,Q,E,O};
 I u[40]={sq(a),sq(c),sq(h)*(1+p),norm(E-P),norm(E-Q),norm(E-O),norm(O-sites[2-k])};
 if(bad(u,7,tiny))return 2;
 if(dep<6)return 0;

 auto add=[&](auto&&rec,int d,I t)->bool{
  extra++;
  int i=kind?4:0;
  V Z=sites[i],v=(sites[4-i]-Z)*(I(1)/D);
  I f=(t+p/t)*half/D;
  if(f.l>S)return false;
  f.r=min(f.r,S);
  V dir=v*f-rot(v)*l(2*f);
  V C=Z+dir*t,H=Z+dir*(t*half)+rot(dir)*l(t);
  int n=7;
  for(int k=0;k<6;k++)if(k!=4-i)u[n++]=k==i?sq(t):norm(C-sites[k]);
  for(int k=0;k<6;k++)if(k!=i)u[n++]=norm(H-sites[k]);
  if(bad(u,n,tiny))return false;
  if(d>=dep+2){
    if(dep<9)return true;
    auto second=[&](auto&&self,I z,int dd)->bool{
       int m=n;
       V U=sites[4-i]+turn(v*(-1),z);
       for(int k=0;k<6;k++)if(k!=4-i)u[m++]=k==i?sq(D-1)+D*sq(z):norm(U-sites[k]);
       u[m++]=norm(U-C);u[m++]=norm(U-H);
       if(bad(u,m,tiny))return false;
       if(dd>=dep+2)return true;
       L mid=(z.l+z.r)/2;
       return self(self,{z.l,mid},dd+1)||self(self,{mid,z.r},dd+1);
    };
    return second(second,{-S,S},0);
  }
  L mid=(t.l+t.r)/2;
  return rec(rec,d+1,{t.l,mid})||rec(rec,d+1,{mid,t.r});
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
 for(kind=0;kind<2;kind++)for(mode=0;mode<2;mode++){for(L &v:ct)v=0;extra=0;I a(S/128,S);go({a,a,{0,S}},0);
 printf("kind %d mode %d primary leaves %ld, open %ld, bounds %ld, base %ld, extensions %ld, first-chord boxes %ld\n",
        kind,mode,ct[0]+ct[1]+ct[2]+ct[3],ct[0],ct[1],ct[2],ct[3],extra);
 fflush(stdout);assert(!ct[0]);}
}
