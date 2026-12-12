#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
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




int mirror;
bool split(I *low,int n){
 int w[40]={};
 for(int i=0;i<n;i++)w[i]=1;
 for(int j=0;j<7;j++){
  for(int i=0;i<n;i++)for(int r=0;r<n;r++)if(low[i].r<low[r].l)w[r]=max(w[r],w[i]+1);
  auto push=[&](int i,int j,int k=1){w[j]=max(w[j],w[i]+k);};
  push(1,3);push(3,5);push(6,4);push(4,2);push(1,0);push(6,0);push(0,7);
  if(!mirror){push(1,6);push(3,4);push(5,2);}
  push(4,7);
  
  for(int i=0;i<n;i++)if(w[i]>7)return true;
 }
 return false;
}
int yy;
long long scans=0;
bool possible(int k,I x,I y,I b,int d){
 I a1=x*b,b1=y*b,a2=x*b1,p=a1*b1;
 if(3*p.l>S||min({a1.r,b1.r,a2.r})<S/128)return false;
 I D=rt(1+p),q=(a1+b1)/(2*D),t=(a2+b)/(2*D);
 if(!clip(q)||!clip(t))return false;
 I w=rt(1-sq(q)),z=rt(1-sq(t));
 V C[6],U={q,-w},W={t,z},B={D,0};
 C[0]={0,0};C[3]=B;
 C[2]=B-U*b1;C[4]=B-W*b;
 C[5]=U*a1;C[1]=W*a2;
 I u=norm(W-U*y)*sq(b);
 if(!clip(u,max(T,sq(b).l),S))return false;
 I low[30];int n=0;
 low[n++]=sq(x)*u;
 low[n++]=sq(a2);low[n++]=norm(B-U*b1-W*a2);low[n++]=sq(b1);
 low[n++]=sq(b);low[n++]=norm(B-U*a1-W*b);low[n++]=sq(a1);low[n++]=u;
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return false;
 if(ranktest(I(T,S),low,n)||split(low,n))return false;
 bool valid=true;
 auto junction=[&](int k){
 int j=(k+1)%6;
 V E=k==0?W:k==2?U:k==3?W*(-1):k==5?U*(-1):(C[j]-C[k])*(I(1)/rt(low[k+1]));
 if(!clip(E.x,-S,S)||!clip(E.y,-S,S)){valid=false;return V{};}
 return (C[k]+C[j])*half-rot(E)*rt(1-low[k+1]*half*half);
 };
 V X=junction(k);if(!valid)return false;for(int i=0;i<6;i++)if(i!=k&&i!=(k+1)%6)low[n++]=norm(C[i]-X);
 I m0(T,S);
 for(int i=0;i<n;i++)if(!clip(low[i],m0.l,S))return false;
 if(ranktest(m0,low,n)||split(low,n))return false;
 int i3=mirror?((k==2||k==3)?0:3):((k==0||k==1||k==5)?3:1);
 int l=yy<0?i3:yy;
 if(yy<0&&d<6)return true;
 V Y=junction(l);V T0=yy<0?junction((l+5)%6):Y;
 if(!valid)return false;
 I lim=norm(Y-T0);
 auto can=[&](auto&&self,I h,int deep)->bool{
  scans++;
  if(yy<0&&sq(h).l>lim.r)return false;
  V Z=yy<0?C[l]+turn(Y-C[l],h):Y;
  int r=n;
  for(int i=0;i<6;i++)if(i!=l&&(yy<0||i!=(l+1)%6))low[r++]=norm(C[i]-Z);
  low[r++]=norm(X-Z);
  for(int j=n;j<r;j++)if(!clip(low[j],T,S))return false;
  if(ranktest(I(T,S),low,r)||split(low,r))return false;
  if(yy>=0||deep>=d+2)return true;
  L v=(h.l+h.r)/2;
  return self(self,I(h.l,v),deep+1)||self(self,I(v,h.r),deep+1);
 };
 return can(can,I(0,2*S),0);
}
int cap;
long long cases,unresolved;
void go(int k,I p,I s,I h,int d){
 if(!possible(k,p,s,h,cap-d)){cases++;return;}
 if(!d){
  if(unresolved++<1)printf("open %d %.11f %.11f %.11f\n",k,p.l/double(S),s.l/double(S),h.l/double(S));
  return;
 }
 L a=(p.l+p.r)/2,b=(s.l+s.r)/2,c=(h.l+h.r)/2;
 for(I z:{I(p.l,a),I(a,p.r)})for(int j=0;j<2-mirror;j++){
  I u=j?I(b,s.r):I(s.l,b);
  for(I t:{I(h.l,c),I(c,h.r)})go(k,z,u,t,d-1);

 }
}
void chart(int i,int l){
 yy=l;
 scans=cases=unresolved=0;
 go(i,I(S/128,S),I(mirror?S:S/128,S),I(S/128,S),cap);
 printf("k %d l %d primary %lld extension %lld open %lld\n",i,yy,cases,scans,unresolved);
 assert(!unresolved);
}
int main(){
 cap=18;
 mirror=0;
 for(int i=0;i<6;i++){
  int c=(i==0||i==1||i==5)?3:1;
  for(int l:{c-1,c,-1}){
   if(i==4&&l==1)continue;
   chart(i,l);
  }
 }
 puts("equal b parameters");
 mirror=1;
 for(int i=0;i<6;i++){
  chart(i,-1);
  if(i==2||i==3){chart(i,0);chart(i,5);}
 }
}
