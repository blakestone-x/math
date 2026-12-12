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

int mode,gap;
constexpr int cap=17;
constexpr int dims=4;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
V dir(I s){return {1-2*sq(s),2*s*rt(1-sq(s))};}
int test(Box box){
 auto [D,a,b,c]=box;
 I m(S/128,S);
 I m2=sq(m);
 V v[10]{};
 I q=mode==0?I(1):b;
 if(!clip(q,m.l,S))return 1;
 V A=dir(a),B,T=dir(c);
 if(mode==0)B=dir(b);
 else {
  I h= mode==1?(sq(D)-1+sq(q))/(2*D*q):q/(2*D);
  if(!clip(h))return 1;
  B={h,rt(1-sq(h))};
 }
 if(B.y.r<A.y.l||A.x.r<B.x.l)return 1;
 v[1]={q,0}; v[2]=A*D;v[3]=B*D;
 v[4]=v[1]+V{-T.x,T.y}*D;
 I lows[32];int n=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
   if((i==0&&(j==2||j==3))||(i==1&&(j==4||(j==3&&mode==2))))continue;
   I g=norm(v[j]-v[i]);
   if(!clip(g,m2.l,S))return 1;
   if(g.r<S)lows[n++]=g;
 }
 I w=sq(D)-1;
 I f=norm(v[2]-v[3])/4;
 if(!clip(f,0,S/4))return 1;
 I l=rt(sq(D)-f);
 I t=w/(l+rt(1-f));
 if(!clip(t,m.l,S))return 1;
 v[7]=(v[2]+v[3])*(t/(2*l));
 if(gap!=0)v[5]={q/2,rt(1-sq(q)/4)};
 for(int i:{1,3,4}){
    if(i==gap)continue;
    V U=v[i],T=v[(i+1)%5],d=T-U;
    I d2=norm(d);
    if(!clip(d2,m2.l,S))return 1;
    I len=rt(d2);if(!clip(len,m.l,S))return 1;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return 1;
    v[i+5]=(U+T)*(I(1)/2)+p*rt(1-d2/4);
 }
 for(int i=5;i<10;i++)for(int j=0;j<i;j++){
  if(i==gap+5||j==gap+5)continue;
  if(j==i-5||j==(i-4)%5)continue;
  I g=norm(v[j]-v[i]);
  if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 assert(n<=32);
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
 for(mode=0;mode<3;mode++)for(gap=0;gap<5;gap++){
  if(gap!=4&&!(gap==0&&mode==0))continue;
  I s(0,S*708/1000);
  Box box{I(S,S*1415/1000),s,mode==0?s:I(S/128,S),s};
  for(auto &c:ct)c=0;
  go(box,0);
  printf("%d %d bounds %lld rank %lld open %lld\n",mode,gap,ct[1],ct[2],ct[0]);total+=ct[1]+ct[2];
  assert(ct[0]==0);
 }
 printf("total leaves %lld\n",total);
}
