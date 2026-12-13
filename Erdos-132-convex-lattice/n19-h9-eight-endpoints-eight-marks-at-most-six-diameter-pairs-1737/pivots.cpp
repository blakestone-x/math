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
 if(4*upper<S/2)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}

I half=I(1)/2;
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;


#include <array>
I c(I a){return rt(1-sq(a)*half*half);}
long long leaves,opens;
int mode;
bool fan;
bool bad(I*v,int n,I A){
 for(int i=0;i<n;i++)if(!clip(v[i],S/65536,A.r))return true;
 return ranktest(I(T,S),v,n);
}
bool test(I a,I b,I z,int d){
 I h=2*a*b*(c(a)*c(b)-a*b*half*half),A=1-h;
 if(!clip(A,S/2,S))return false;
 I x=0;
 if((fan&&mode>1)||(!fan&&(mode==1||mode==2))){
   I t=z*half+h/(2*z);
   if(!clip(t,0,S))return false;
   I D=rt(half*(1+rt(1-sq(t))*c(z)-t*z*half));
   if(!clip(D,S/2,S))return false;
   x=h/(2*z*D);
   if(!clip(x,S/256,S))return false;
 }
 I w[6]={a,b,a,b,a,b};
 if(fan&&mode){
   I sum=z*c(b)+b*c(z);
   if(!clip(sum,S/256,S))return false;
   for(int i=0;i<5;i++)w[i]=i<mode-1?((mode-i)%2?z:x):i==mode-1?sum:((i-mode)%2?b:a);
 }else if(!fan){
   if(mode==0)w[0]=z;
   if(mode==1){w[0]=x;w[1]=z;}
   if(mode==2){w[0]=x;w[1]=z;w[2]=x;}
   if((mode==0 && z.r<=a.l)||(mode==1 && (z.r<=b.l||x.l>=a.r))||(mode==2 && (x.r<=a.l||z.l>=b.r)))return false;
 }
 int n0=fan?7:8;
 V P[8];P[3]={};P[4]={1,0};V u=P[4];
 for(int i=3;i<n0-2;i++){
   u=turn(u,-w[i])*(-1);
   if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
   P[i+2]=P[i+1]+u;
   if(!clip(P[i+2].x,-S,S)||!clip(P[i+2].y,-S,S))return false;
 }
 u=P[4];
 for(int i=2;i>=0;i--){
   u=turn(u,w[i])*(-1);
   if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
   P[i]=P[i+1]-u;
   if(!clip(P[i].x,-S,S)||!clip(P[i].y,-S,S))return false;
 }
 if(fan)P[7]=mode==0?P[0]+turn(P[1]-P[0],b):P[mode]+turn(P[mode-1]-P[mode],-z);
 I low[48];int n=0;
 for(int i=0;i<n0;i++)for(int j=i+2;j<n0;j++){
   I q=j==i+2?sq(w[i]):norm(P[j]-P[i]);
   if(fan&&mode==0&&i==0&&j==6){
     if(!clip(q,S,S))return false;
   }else if(fan? ((j-i==3&&mode!=i+1&&mode!=i+2)||(mode!=0&&i==1&&j==5)||(i==0&&j==6)||(mode==0&&i==0&&j==4))
               : ((j-i==3&&mode!=i)||(j-i==6&&i+6!=mode))){
     if(!clip(q,A.l,A.r))return false;
   }else low[n++]=q;
 }
 if(fan)for(int i=0;i<7;i++)if(i!=mode){
   I q=norm(P[i]-P[7]);
   if(abs(i-mode)==2||(mode==0&&i==5)){if(!clip(q,A.l,A.r))return false;}
   else low[n++]=q;
 }
 if(bad(low,n,A))return false;
 if(d<4)return true;
 int r[]={0,2,4,6,1,3,5,fan?0:7,0};
 V X[8];bool hit[8]={};
 for(int i=0;i<n0;i++){
  int k=r[i],l=r[i+1];V v=P[l]-P[k];I f=rt(norm(v));
  if(!clip(f,S/256,S))continue;
  v=v*(I(1)/f);
  if(!clip(v.x,-S,S)||!clip(v.y,-S,S))continue;
  X[i]=(P[k]+P[l])*half-rot(v)*rt(A-sq(f)*half*half);
  int m=n;
  for(int j=0;j<8;j++)if(j!=k&&j!=l)low[m++]=norm(X[i]-P[j]);
  if(bad(low,m,A))continue;
  hit[i]=true;
 }
 if(fan&&mode==0){
  for(int i=0;i<7;i++)if(hit[i])for(int e=0;e<i;e++)if(hit[e]){
    int q=n;
    for(int k:{i,e})for(int j=0;j<8;j++)if(j!=r[k]&&j!=r[k+1])low[q++]=norm(X[k]-P[j]);
    low[q++]=norm(X[e]-X[i]);
    if(!bad(low,q,A))return true;
  }
  return false;
 }
 for(int i:{3,n0-1})if(hit[i]){
  int j=n0+2-i;
  V u=P[r[j+1]]-P[r[j]],t=X[i]-P[r[j]];
  if((u.x*t.y-u.y*t.x).r<=0)continue;
  int m=n;
  for(int k=0;k<8;k++)if(k!=r[i]&&k!=r[i+1])low[m++]=norm(X[i]-P[k]);
  int candidates=0;
  for(int e=0;e<n0;e++)if(e!=i&&hit[e]){
    int q=m;
    for(int j=0;j<8;j++)if(j!=r[e]&&j!=r[e+1])low[q++]=norm(X[e]-P[j]);
    low[q++]=norm(X[e]-X[i]);
    if(!bad(low,q,A))candidates++;
  }
  if(candidates>=2)return true;
 }
 return false;
}
void go(I a,I b,I z,int d){
 if(!test(a,b,z,d)){leaves++;return;}
 if(d==14){opens++;return;}
 auto halves=[](I t){L m=(t.l+t.r)/2;return vector<I>{I(t.l,m),I(m,t.r)};};
 for(I x:halves(a))for(I y:halves(b))for(I h:(fan?mode==0:mode==6)?vector<I>{z}:halves(z))go(x,y,h,d+1);
}
int main(){
 for(bool f:{false,true})for(mode=0;mode<=6;mode++){
 fan=f;
 if(fan?mode>3:(mode>2&&mode!=6))continue;
 leaves=opens=0;I t(S/256,S);go(t,t,t,0);
 printf("%c%d leaves %lld open %lld\n",fan?'F':'P',mode,leaves,opens);fflush(stdout);assert(!opens);
 }
}
