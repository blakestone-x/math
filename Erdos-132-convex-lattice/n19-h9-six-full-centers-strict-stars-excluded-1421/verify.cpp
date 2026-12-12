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

using Box=array<I,4>;
int k,h;
constexpr int dims=4,cap=8;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo); x.r=min(x.r,hi);return x.l<=x.r;
}
V mul(V a,V b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
V flip(V a){return {-a.x,a.y};}
int test(Box box){
 auto [z,q,s0,s1]=box;
 V u{rt(1-sq(z)),z};V p[5]={{1,0}};
 for(int i=1;i<=h;i++)p[i]=mul(p[i-1],u);
 I co=p[k].x;
 I R=1+4*z*(z-co);
 if(!clip(R,S/2,S))return 1;
 I D=1/rt(R);
 if(!clip(D,S,S*1316/1000))return 1;
 I m=2*z*D;
 if(!clip(m,S/128,S*316/1000))return 1;
 I m2=sq(m),p0=4*z*(co-z)*sq(D);
 if(S<2*(D*p[h].y).l)return 1;
 V a[2],b[2],e[2];
 for(int i=0;i<2;i++){
  V f=p[i?h:k];
  I s=i?s1:s0;
  a[i]={1-2*sq(s),2*s*rt(1-sq(s))};
  e[i]=mul(a[i],f);b[i]=mul(e[i],f);
  for(V *v:{&a[i],&b[i],&e[i]})if(!clip(v->x)||!clip(v->y))return 1;
 }
 if(!clip(q,m.l,S))return 1;
 I w=p0/(D*p[h].x+rt(1-sq(D*p[h].y)));
 if(!clip(w,m.l,S))return 1;
 V v[12]{};
 v[1]={q,0}; v[2]=a[0]*D;v[3]=b[0]*D;
 v[5]=v[1]+flip(a[1])*D; v[4]=v[1]+flip(b[1])*D;
 v[6]={q/2,rt(1-sq(q)/4)}; v[8]=e[0]*m;v[10]=v[1]+flip(e[1])*w;
 I lows[60];int n=0;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
   if((i==0&&(j==2||j==3))||(i==1&&j>=4))continue;
   I g=norm(v[j]-v[i]);
   if(!clip(g,m2.l,S))return 1;
   if(g.r<S)lows[n++]=g;
 }
 for(int i:{1,3,5}){
    V U=v[i],T=v[(i+1)%6],d=T-U;
    I d2=norm(d);
    if(!clip(d2,m2.l,S))return 1;
    I len=rt(d2);if(!clip(len,m.l,S))return 1;
    V t=rot(d)*(I(1)/len); if(!clip(t.x,-S,S)||!clip(t.y,-S,S))return 1;
    v[i+6]=(U+T)*(I(1)/2)+t*rt(1-d2/4);
 }
 for(int i=6;i<12;i++)for(int j=0;j<i;j++){
  if(j==i-6||j==(i-5)%6)continue;
  I g=norm(v[j]-v[i]);
  if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 assert(n<=50);
 L upper=m2.r;
 for(int r=1;r<=6;r++){
   L next=min(4*upper,S);
   for(int i=0;i<n;i++)if(lows[i].l>upper)next=min(next,lows[i].r);
   upper=next;
 }
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}
long long ct[3];
void go(Box box,int depth){
 int t=test(box);if(t||depth>=cap){ct[t]++;return;}
 for(int i=0;i<(1<<dims);i++){
  Box c=box;
  for(int j=0;j<dims;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
int main(){
 long long total=0;
 for(k=1;k<=4;k++)for(h=k;h<=4;h++){
  if(k!=h&&k+h>5)continue;
  I s(0,S*708/1000);
  Box box{I(S/512,S*158/1000),I(S/128,S),s,s};
  for(auto &c:ct)c=0;
  go(box,0);
  printf("%d %d bounds %lld rank %lld open %lld\n",k,h,ct[1],ct[2],ct[0]);
  assert(ct[0]==0);
  total+=ct[1]+ct[2];
 }
 printf("total leaves %lld\n",total);
}
