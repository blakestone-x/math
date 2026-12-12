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

using Box=array<I,5>;
int k,h,mode,cap;
constexpr int dims=5;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo); x.r=min(x.r,hi);return x.l<=x.r;
}
V mul(V a,V b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
V flip(V a){return {-a.x,a.y};}
I det(V a,V b){return a.x*b.y-a.y*b.x;}
int test(Box box,int mask){
 auto [z,q,s0,s1,t]=box;
 I D,m,p0;
 V f[2],a[2],b[2],e[2];
 f[1]={rt(1-sq(t)),t};
 if(mode==0){
   f[0]=f[1];
   D=1+z;
   p0=z*(2+z);
   m=p0/(D*f[0].x+rt(1-sq(D*t)));
 }else{
   V r{rt(1-sq(z)),z};V pow[5]={{1,0}};
   for(int i=1;i<=max(k,h);i++)pow[i]=mul(pow[i-1],r);
   f[0]=pow[k];
   if(mode==4){
    f[1]=pow[h];
    D=1+t;
    p0=t*(2+t);
   }else{
    I co=mode==1?f[0].x:(mode==2?r.x:f[1].x);
    I R=1+4*z*(z-co);if(!clip(R,S/2,S))return 0;
    D=1/rt(R);if(!clip(D,S,S*1316/1000))return 0;
    p0=4*z*(co-z)*sq(D);
   }
   m=2*z*D;
 }
 if(!clip(m,S/128,S*316/1000)||!clip(q,m.l,S))return 0;
 if((D-1).l>m.r||(p0-sq(m)-rt(3)*m).r<=0)return 0;
 I m2=sq(m);
 I w[2],f2[2];
 for(int i=0;i<2;i++){
   if(!clip(f[i].y,S/512,S/2)||!clip(f[i].x,S*866/1000,S))return 0;
   I x=2*D*f[i].y;
   if(!clip(x,m.l,S))return 0;
   f2[i]=sq(x);
   w[i]=p0/(D*f[i].x+rt(1-f2[i]/4));
   if(mode==0||(mode==1&&!i)||(mode==3&&i))w[i]=m;
   if(w[i].r<m.l)mask&=1<<(i?4:2);
   if(!mask)return 0;
   I s=i?s1:s0;
   a[i]={1-2*sq(s),2*s*rt(1-sq(s))};
   if(!clip(a[i].x))return 0;
   a[i].y={root(S-sq(a[i].x).r),root(S-sq(a[i].x).l)+1};
   if(!clip(a[i].y))return 0;
   V delta=mul(a[i],V{-f[i].y,f[i].x})*(2*f[i].y);
   e[i]=mul(a[i],f[i]);b[i]=a[i]+delta;
   for(V *v:{&b[i],&e[i]})if(!clip(v->x)||!clip(v->y))return 0;
   if((2*q*D*b[i].x-sq(q)-p0).r<0)return 0;
 }
 V v[12]{};
 v[1]={q,0}; v[2]=a[0]*D;v[3]=b[0]*D;
 v[5]=v[1]+flip(a[1])*D; v[4]=v[1]+flip(b[1])*D;
 v[6]={q/2,rt(1-sq(q)/4)}; v[8]=e[0]*w[0];v[10]=v[1]+flip(e[1])*w[1];
 I lows[55];int omit[55];int n=0;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
   if((i==0&&(j==2||j==3))||(i==1&&j>=4))continue;
   I g=norm(v[j]-v[i]);
   if(i==2&&j==3)g=f2[0];
   if(i==4&&j==5)g=f2[1];
   if(!clip(g,m2.l,S))return 0;
   if(g.r<S){omit[n]=0;lows[n++]=g;}
 }
 for(int i:{1,3,5}){
    if(mask==(1<<i))continue;
    V U=v[i],T=v[(i+1)%6],d=T-U;
    I d2=norm(d);
    if(!clip(d2,m2.l,S))return 0;
    I len=rt(d2);if(!clip(len,m.l,S))return 0;
    V t=rot(d)*(I(1)/len); if(!clip(t.x,-S,S)||!clip(t.y,-S,S))return 0;
    v[i+6]=(U+T)*(I(1)/2)+t*rt(1-d2/4);
 }
 for(int i=6;i<12;i++)for(int j=0;j<i;j++){
  if(j==i-6||j==(i-5)%6)continue;
  int bits=(1<<(i-6))|(j>=6?(1<<(j-6)):0);
  if((mask&~bits)==0)continue;
  I g=norm(v[j]-v[i]);
  if(i==8&&j==0)g=sq(w[0]);if(i==10&&j==1)g=sq(w[1]);
  if(!clip(g,m2.l,S)){mask&=bits;if(!mask)return 0;continue;}
  omit[n]=bits;lows[n++]=g;
 }
 assert(n<=50);
 for(int b=1;b<=32;b*=2)if(mask&b){
  L upper=m2.r;
  for(int r=1;r<=6;r++){
    L next=min(4*upper,S);
    for(int i=0;i<n;i++)if((omit[i]&b)==0&&lows[i].l>upper)next=min(next,lows[i].r);
    upper=next;
  }
  if(4*upper<S){mask^=b;continue;}
  for(int i=0;i<n;i++)if((omit[i]&b)==0&&lows[i].l>upper){mask^=b;break;}
 }
 return mask;
}
long long closed,openN;
void go(Box box,int depth,int mask){
 mask=test(box,mask);
 if(!mask){closed++;return;}
 if(depth>=cap){openN++;return;}
 for(int i=0;i<(1<<dims);i++){
  Box c=box;
  for(int j=0;j<dims;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,mask);
 }
}

void run(int type,int first,int second,int mask){
 mode=type;k=first;h=second;cap=12;closed=openN=0;
 I s(0,S*708/1000),e(S*6/1000,S*316/1000);
 Box box{mode==0?e:I(S/512,S*158/1000),I(S/128,S),s,s,mode==4?e:I(S/512,S/2)};
 go(box,0,mask);
 printf("%c %d %d mask %d closed %lld open %lld\n","SKLOF"[mode],k,h,mask,closed,openN);
 fflush(stdout);
}
int main(){
 run(0,0,0,11);
 for(int j=1;j<=4;j++)run(1,j,0,j==1?63:59);
 run(2,2,0,63);
 run(2,3,0,55);
 run(3,1,0,4);
 run(3,2,0,47);
 run(3,3,0,37);
 run(3,4,0,47);
 run(4,1,4,20);
 run(4,2,2,20);
 run(4,2,3,20);
}
