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


#include <array>
I c(I a){return rt(1-sq(a)*half*half);}
int mode;
long long leaves,opens;
bool bad(I*v,int n){
 for(int i=0;i<n;i++)if(!clip(v[i],T,S))return true;
 return ranktest(I(T,S),v,n);
}
bool right(V x,V y,V &z){
 I f=rt(norm(y-x));
 if(!clip(f,S/128,S))return false;
 V r=(y-x)*(I(1)/f);
 if(!clip(r.x,-S,S)||!clip(r.y,-S,S))return false;
 z=(x+y)*half-rot(r)*c(f);
 return true;
}
bool test(I a,I b,I g,int d){
 I p=a*b,h=p/g;
 if(!clip(p,0,(mode?210:172)*S/1000+1)||!clip(h,S/128,S))return false;
 I L=c(a-b);
 V B{0,0},P{a,0},F{(a+b)*half,-L},Q{(a-b)*half,-L};
 V v=((Q-P)*((g+h)*half)+rot(Q-P)*c(g-h))*(I(1)/(1+p));
 V K=P+v*g,R=Q-v*h;
 I low[48]={sq(a),sq(b),sq(g),sq(h),sq(a)+sq(g)+2*a*g*v.x,sq(b)+sq(h)+2*b*h*v.x,1-p-2*a*h*v.x,1-p-2*b*g*v.x};
 int n=8;
 if(bad(low,n))return false;
 V A;
 if(!right(K,F,A))return false;
 for(V x:{B,P,Q,R})low[n++]=norm(x-A);
 if(bad(low,n))return false;
 V w=B-A,Y=F+w*(p/low[8]);
 if(!clip(Y.x,-2*S,2*S)||!clip(Y.y,-2*S,2*S))return false;
 for(V z:{P,K,F,Q})low[n++]=norm(Y-z);
 I ry=norm(Y-R);
 if(!mode)low[n++]=ry;
 else if(!clip(ry,S+p.l,S+p.r))return false;
 if(bad(low,n))return false;
 if(d<5)return true;
 V sites[]={B,P,K,Y,F,Q,R,A};
 bool protrudes=false;
 for(int i=0;i<8;i++){
   V U=sites[i],V0=sites[(i+1)%8],C=sites[(i+4)%8],D=sites[(i+5)%8],N=rot(V0-U);
   auto dot=[](V a,V b){return a.x*b.x+a.y*b.y;}; I g=rt(norm(N));
   if(dot(N,U-C).l>=g.r||dot(N,U-D).l>=g.r)continue;
   if(dot(N,U-(C+D)*half).l<(g*rt(1-norm(C-D)*half*half)).r){protrudes=true;break;}
 }
 if(!protrudes)return false;
 bool hit[9]={};
 V X[9];
 for(int i=0;i<8;i++){
  int j=(i+1)%8;
  if(!right(sites[i],sites[j],X[i]))continue;
  int m=n;
  for(int k=0;k<8;k++)if(k!=i&&k!=j)low[m++]=norm(X[i]-sites[k]);
  if(bad(low,m))continue;
  hit[i]=true;
  for(int l=0;l<i;l++)if(hit[l]){
   int z=m;
   for(int k=0;k<8;k++)if(k!=l&&k!=l+1)low[z++]=norm(X[l]-sites[k]);
   low[z++]=norm(X[l]-X[i]);
   if(!bad(low,z))return true;
  }
 }
 return false;
}
void go(I a,I b,I g,int d){
 if(!test(a,b,g,d)){leaves++;return;}
 if(d==17){if(opens++<3){printf("open %.6f %.6f %.6f\n",a.l/double(S),b.l/double(S),g.l/double(S));}return;}
 auto split=[](I x){L m=(x.l+x.r)/2;return array<I,2>{I(x.l,m),I(m,x.r)};};
 for(I x:split(a))for(I y:split(b))for(I z:split(g))go(x,y,z,d+1);
}
int main(){
 for(mode=0;mode<2;mode++){
   leaves=opens=0;
   I z(S/128,S);go(z,z,z,0);
   printf("mode %d leaves %lld open %lld\n",mode,leaves,opens);fflush(stdout);assert(!opens);
 }
}
