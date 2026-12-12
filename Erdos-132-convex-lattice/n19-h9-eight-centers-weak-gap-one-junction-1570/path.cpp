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
template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}


using Box=array<I,2>;
I l(I z){return rt(1-sq(z)/4);}
V turn(V v,I x){return v*(1-sq(x)/2)+rot(v)*(x*l(x));}
I chord(V v){I z=rt(norm(v));return I(max(z.l,S/128),min(z.r,S));}
bool possible(V v){I y=norm(v);return !(16384*y<1||1<y);}
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}
V j(V a,V b){I z=chord(b-a);V x=(a+b)*(I(1)/2)-rot(b-a)*(l(z)/z);return {cap(x.x),cap(x.y)};}


int test(Box box,int depth){
 auto [a,b]=box;
 I f=1-2*a*b*(l(a)*l(b)-a*b/4);
 if(1335*f<1000||1<f)return 1;
 f.l=max(1000*S/1335,f.l);f.r=min(f.r,S);
 I D=I(1)/rt(f);
 V pts[12]{};
 int ids[6]={5,1,4,0,3,7};
 V e{D,0};
 for(int i=0;i<5;i++){
   pts[ids[i+1]]=pts[ids[i]]+e*(i%2?-1:1);
   V &u=pts[ids[i+1]];u={cap(u.x),cap(u.y)};
   e=turn(e,i%2?b:a);
   e={cap(e.x),cap(e.y)};
 }

 if(!possible(pts[5]-pts[7])||!possible(pts[1]-pts[3]))return 1;
 pts[2]=j(pts[5],pts[7]);pts[6]=j(pts[1],pts[3]);
 {
  if(!possible(pts[1]-pts[2])||!possible(pts[6]-pts[7]))return 1;
  pts[8]=j(pts[1],pts[2]);pts[9]=j(pts[6],pts[7]);
 }
 I x[66];int n=0;
 for(int i=0;i<10;i++)for(int k=i+1;k<10;k++){
   I v=norm(pts[i]-pts[k]);
   switch(10*i+k){
     case 3:case 4:case 14:case 15:case 37:continue;
     case 5:case 13:case 16:case 25:case 27:case 36:case 47:continue;
     case 18:case 28:case 69:case 79:continue;
     case 26:if(v<sq(D)||sq(D)<v)return 2;continue;
   }
   if(16384*v<1||1<v)return 3;
   x[n++]=v;
 }
 assert(n==28);
 sort(x,x+n,[](I a,I b){return a.r<b.r;});
 L last=-100*S; int ranks=0;
 for(int i=0;i<n;i++)if(!ranks||last<x[i].l){
   if(++ranks>7)return 4;
   last=x[i].r;
 }
 return 0;
}
int main(){
 {
  long long ct[5]{};run(Box{I(0,S),I(0,S)},0,18,test,ct);
  printf("path: %lld %lld %lld %lld %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(!ct[0]);
 }
}
