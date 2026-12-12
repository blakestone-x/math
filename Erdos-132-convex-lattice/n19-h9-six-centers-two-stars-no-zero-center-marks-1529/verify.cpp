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

int mode;
int cap;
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

bool apex(V A,V B,I D,V &X){
 V d=B-A; I g=norm(d);if(!clip(g,S/16384,S))return false;
 I h=rt(g);if(!clip(h,S/128,S))return false;
 V v=rot(d)*(I(1)/h);if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
 X=(A+B)*(I(1)/2)+v*rt(sq(D)-g/4);
 return clip(X.y);
}
bool test(Box box){
 auto [t,u,a,b]=box;
 if(t.r<2*u.l||a.l>b.r)return false;
 I h=rt(1-sq(t-u)/4),D=rt(1+t*u),m(S/128,S/2);
 V v[14],U=dir(a),W=dir(b);
 v[6]={-u/2,0};v[7]={u/2,0};v[8]={0,rt(1-sq(u)/4)};
 v[3]={t/2,h};v[4]={-t/2,h};
 v[2]=v[6]+U;v[5]=v[7]+V{-W.x,W.y};
 I low[80],m2=sq(m);int n=0;
 auto save=[&](int i,int j){
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return false;
  low[n++]=g;return true;
 };
 for(int i=2;i<9;i++)for(int j=i+1;j<9;j++){
  int k=10*i+j;
  if(k==36||k==47||k==26||k==37||k==46||k==57||k==68||k==78)continue;
  if(!save(i,j))return false;
 }
 v[11]={0,h-rt(1-sq(t)/4)};
 for(int i=2;i<9;i++)if(i!=3&&i!=4&&!save(i,11))return false;
 if(ranktest(m2,low,n))return false;
 if(!apex(v[2],v[3],D,v[0])||!apex(v[4],v[5],D,v[1]))return false;
 for(int i=0;i<2;i++)for(int j=i+1;j<9;j++){
  int k=10*i+j;
  if(k==2||k==3||k==14||k==15)continue;
  if(!save(i,j))return false;
 }
 if(!save(0,11)||!save(1,11)||ranktest(m2,low,n))return false;
 for(int i:{2,4,1,5}){
  if(i==2||i==4){
   if(!flank(v[i],v[i+1],v[i==2?0:1],D,m,v[8+i]))return false;
  }else if(!junction(v[i],v[(i+1)%6],m,v[8+i]))return false;
  for(int j=0;j<9;j++)if(j!=i&&j!=(i+1)%6&&!save(j,8+i))return false;
 }
 for(int i=9;i<14;i++)for(int j=i+1;j<14;j++)if(!save(i,j))return false;
 return !ranktest(m2,low,n);
}
long long ct[2];
void go(Box box,int depth){
 if(!test(box)){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
int main(){
 cap=14;I s(0,(708*S+999)/1000);
 go({I(S/128,S),I(S/128,S/2),s,s},0);
 printf("closed %lld open %lld\n",ct[0],ct[1]);assert(!ct[1]);
}
