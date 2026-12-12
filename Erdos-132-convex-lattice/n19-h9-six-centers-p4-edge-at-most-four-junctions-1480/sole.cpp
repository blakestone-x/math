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

int gap;
constexpr int cap=16;
constexpr int dims=3;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
V dir(I s){return {1-2*sq(s),2*s*rt(1-sq(s))};}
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

bool flank(V a,V b,V P,I D,I m,V &X) {
 I f=norm(b-a)/4;if(!clip(f,0,S/4))return false;
 I l=rt(sq(D)-f);
 I t=(sq(D)-1)/(l+rt(1-f));if(!clip(t,m.l,S))return false;
 X=P+(a+b-P*2)*(t/(2*l));return true;
}
bool junction(V U,V T,I m,V &X){
    V d=T-U;
    I d2=norm(d);
    if(!clip(d2,sq(m).l,S))return false;
    I len=rt(d2);if(!clip(len,m.l,S))return false;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return false;
    X=(U+T)*(I(1)/2)+p*rt(1-d2/4);
    return true;
}
long long trials=0;
int test(Box box,int depth){
 auto [D,x,w,unused]=box;
 I m(S/128,S/2); if(!clip(m,S/128,((D-1)*50/43).r))return 1;
 if(!clip(x,m.l,S))return 1;
 I m2=sq(m),p=sq(D)-1,a=p/(2*x),y=sq(D)-sq(a+x/2);
 if(!clip(a,m.l/2,S/2)||y.r<0)return 1;
 V v[10];
 v[0]={0,rt(sq(D)-sq(x/2))};v[2]={-x/2,0};v[3]={x/2,0};
 v[1]={-a,rt(y)};v[5]={a,rt(y)};
 V u=(v[3]-v[1])*(I(1)/D),t=dir(w);
 v[4]=v[1]+u*t.x+rot(u)*t.y;
 if(!flank(v[2],v[3],v[0],D,m,v[6]))return 1;
 if(!flank(v[5],v[0],v[2],D,m,v[9]))return 1;
 if(!junction(v[3],v[4],m,v[7]))return 1;
 if(!junction(v[4],v[5],m,v[8]))return 1;
 I lows[52];int n=0;
 for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){
   if((i==0&&(j==2||j==3))||(i==1&&(j==2||j==3||j==4))||(i==2&&j==5)||(i==3&&j==5))continue;
   if(j>=6&&(i==j-4||i==(j-3)%6))continue;
   I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 1;
   if((i!=1&&j!=1)||j>=6||g.r<S)lows[n++]=g;
 }
 if(ranktest(m2,lows,n))return 2;
 return 0;
}
long long ct[4];
void go(Box box,int depth){
 int t=test(box,depth);if(t||depth>=cap){ct[t]++;return;}
 for(int i=0;i<(1<<dims);i++){
  Box c=box;
  for(int j=0;j<dims;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
int main(){go({I(S,S*1415/1000),I(S/128,S),I(0,S/2),I(0)},0);printf("sole bounds %lld rank %lld open %lld\n",ct[1],ct[2],ct[0]);}
