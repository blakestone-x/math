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
using Box=array<I,3>;



I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 assert(n>0&&n<=40);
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






V turn(V a,I t){return a*(1-sq(t)/2)+rot(a)*(t*l(t));}
int kind;
constexpr int lim=13;
int test(Box box,int depth){
 auto [p,f,g]=box;
 I d2=1-p,d=rt(d2);
 if(d<f||d<g||g<f)return 1;
 I c=l(f)*l(g)-f*g/4,s=(f*l(g)+g*l(f))/2;
 I y=1-2*f*g*c;
 if(d2<y||y.r<S/65536)return 1;
 I w=p/(l(f)+rt(d2-sq(f)/4)),v=p/(l(g)+rt(d2-sq(g)/4));
 int sign=2*kind-1;
 V B{0,0},A{1,0},P{1-sq(f)/2,sign*f*l(f)},Q{sq(g)/2,sign*g*l(g)},X{w*l(f),sign*w*f/2},Z{1-v*l(g),sign*v*g/2};
 I low[40]={sq(f),sq(g),sq(w),sq(v),1-2*p+2*w*v*c,sq(f)+sq(v)-2*f*v*s,sq(g)+sq(w)-2*g*w*s};
 int n=7;
 if(y<d2)low[n++]=y;
 if(bad(low,n,d2))return 1;
 if(depth<5)return 0;
 for(int side=0;side<2;side++){
   V O=side?(kind?B:Q):(kind?A:P);
   V K=side?(kind?P:A):(kind?Q:B);
   V U=side?Z:X;
   auto pass=[&](auto&& walk,I r,int level)->bool{
     V R=O+turn(U-O,side?r:-r);
     int k=n;low[k++]=sq(r)*d2;
     for(V C:{(side?X:Z),(side?A:B),(side?P:Q), (side?(kind?Q:B):(kind?P:A))})low[k++]=norm(R-C);
     if(bad(low,k,d2))return false;
     if(level){
       L j=(r.l+r.r)/2;return walk(walk,I(r.l,j),level-1)||walk(walk,I(j,r.r),level-1);
     }
     auto step=[&](auto&& go,I t,int h)->bool{
       V H=R+turn(O-R,side?t:-t);
       int b=k;low[b++]=sq(t)*d2;
       for(V C:{X,Z,(side?(kind?A:P):(kind?B:Q)),(side?(kind?Q:B):(kind?P:A))})low[b++]=norm(H-C);
       I p=norm(H-K);
       if(d2<p)return false;
       if(p<d2)low[b++]=p;
       if(bad(low,b,d2))return false;
       if(!h){
         if(depth<10)return true;
         return !(H.x.l>=S/2-S/1024 && H.x.r<=S/2+S/1024&&H.y.l>=-643*S/1024 && H.y.r<=-641*S/1024);
       }
       L j=(t.l+t.r)/2;return go(go,I(t.l,j),h-1)||go(go,I(j,t.r),h-1);
     };
     return step(step,I(S/128,S),depth+1);
   };
   if(pass(pass,I(S/128,S),depth+1))return 0;
 }
 return 3;
}
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<8;mask++){
  auto b=box;
  for(int k=0;k<3;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}


int main(){
 for(kind=0;kind<2;kind++){
   fill(totals,totals+5,0);
   I a(S/256,S);run({I(S/256,31*S/100),a,a},0);
   printf("kind %d open %lld bounds %lld extra %lld\n",kind,totals[0],totals[1],totals[3]); fflush(stdout);assert(!totals[0]);
 }
}