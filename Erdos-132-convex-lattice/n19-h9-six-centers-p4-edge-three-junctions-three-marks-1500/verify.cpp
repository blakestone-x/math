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

bool bridge;
constexpr int cap=14;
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

bool apex(V A,V B,I D,int sign,V &P){
 V d=B-A;I dd=norm(d);
 if(!clip(dd,S/16384,S))return false;
 I len=rt(dd);
 V u=d*(I(1)/len);
 if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
 I h=(sq(D)+dd-1)/(2*len);if(!clip(h,0,D.r))return false;
 I f=sq(D)-sq(h);if(f.r<0)return false;
 P=A+u*h+rot(u)*(sign*rt(f));
 return true;
}
int fir,sec,mask;
bool is(int key){return key==fir||key==sec;}
int mirrorTest(Box box){

 auto [D,a,b,w]=box;
 if(is(24)){w=b;b=(rt(1-sq(a))-a*rt(3))/2;if(!clip(b,0,S/2))return 1;}
 else if(b.l>((rt(1-sq(a))-a*rt(3))/2).r)return 1;
 I m(S/128,S/2),m2=sq(m),p=sq(D)-1,r2=sq(D-1),x2=r2+4*D*sq(a),y2=r2+4*D*sq(b);
 if(!clip(x2,m2.l,S)||!clip(y2,m2.l,S))return 1;
 I x=rt(x2),y=rt(y2);
 V v[13];
 v[3]={D,0};v[2]=dir(-a);v[4]=dir(b);
 V U={D-1+2*sq(a),-v[2].y},W={D-1+2*sq(b),-v[4].y};
 v[0]=(v[2]+v[3])*(I(1)/2)+rot(U)*(rt(sq(D)-x2/4)/x);
 if(!clip(v[0].x)||!clip(v[0].y))return 1;
 V t=dir(w);
 if(is(35)){
  I d=p/x;if(!clip(d,m.l,S))return 1;
  v[5]=U*(d/x);
 }
 if(is(13)){
  I d=p/y;if(!clip(d,m.l,S))return 1;
  v[1]=W*(d/y);
 }else if(is(15)&&is(35)){
  if(!apex(v[4],v[5],D,1,v[1]))return 1;
 }else{
  assert(is(24));V u=v[6]-v[4];v[1]=v[4]+(u*t.x+rot(u)*t.y)*D;
 }
 if(!is(35)){
  if(is(15)){if(!apex(v[2],v[1],D,-1,v[5]))return 1;}
  else{
   assert(is(13)&&is(24));
   V u=v[0]-v[2];v[5]=v[2]+u*t.x-rot(u)*t.y;
  }
 }
 if(!clip(v[1].x)||!clip(v[1].y,-S,0)||!clip(v[5].x)||!clip(v[5].y))return 1;
 I lows[52];int n=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
  int k=i*10+j;
  if(k==2||k==3||k==14||k==25||k==36||k==26||k==46||is(k))continue;
  I g=k==23?x2:k==34?y2:k==16&&is(13)?sq(p/y):k==56&&is(35)?sq(p/x):norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 if(ranktest(m2,lows,n))return 2;
 for(int i=0;i<6;i++)if(mask>>i&1){
  V &X=v[7+i];
  if(i==2||i==5){if(!flank(v[i],v[(i+1)%6],v[i==2?0:2],D,m,X))return 1;}
  else if(!junction(v[i],v[(i+1)%6],m,X))return 1;
  for(int j=0;j<7+i;j++)if(j!=i&&j!=(i+1)%6&&(j<7||(mask>>(j-7)&1))){
    I g=norm(X-v[j]);if(!clip(g,m2.l,S))return 1;
    lows[n++]=g;
  }
 }
 if(ranktest(m2,lows,n))return 2;
 return 0;
}

int bridgeTest(Box box){

 auto [D,a,b,w]=box;

 if(b.l>((rt(1-sq(a))-a*rt(3))/2).r)return 1;
 I m(S/128,S/2),m2=sq(m),r2=sq(D-1),x2=r2+4*D*sq(a),y2=r2+4*D*sq(b);
 if(!clip(x2,m2.l,S)||!clip(y2,m2.l,S))return 1;
 I x=rt(x2),y=rt(y2);
 V v[14];
 v[0]={D,0};v[6]=dir(a);v[5]=dir(-b);
 V U={D-1+2*sq(a),-v[6].y},W={D-1+2*sq(b),-v[5].y};
 v[3]=(v[6]+v[0])*(I(1)/2)-rot(U)*(rt(sq(D)-x2/4)/x);
 v[2]=(v[5]+v[0])*(I(1)/2)+rot(W)*(rt(sq(D)-y2/4)/y);
 if(!clip(v[2].x)||!clip(v[2].y)||!clip(v[3].x)||!clip(v[3].y,-S,0))return 1;
 if(is(24)){
  if(!junction(v[6],v[2],m,v[4]))return 1;
  if(is(13)){if(!apex(v[4],v[3],D,-1,v[1]))return 1;}
  else if(!apex(v[4],v[5],D,1,v[1]))return 1;
 }else{
  if(!junction(v[3],v[5],m,v[1]))return 1;
  if(!apex(v[1],v[6],D,-1,v[4]))return 1;
 }
 if(!clip(v[1].x)||!clip(v[1].y)||!clip(v[4].x)||!clip(v[4].y,-S,0))return 1;
 I lows[52];int n=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
  int k=i*10+j;
  if(k==2||k==3||k==14||k==25||k==36||k==46||is(k))continue;
  I g=k==6?x2:k==5?y2:norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 for(int i=1;i<=4;i++){I g=norm(v[i]);if(!clip(g,m2.l,S))return 1;lows[n++]=g;}
 if(ranktest(m2,lows,n))return 2;
 for(int i=0;i<6;i++)if(mask>>i&1){
  V &X=v[7+i];
  if(i==2||i==5){if(!flank(v[i],v[(i+1)%6],v[i==2?0:2],D,m,X))return 1;}
  else if(!junction(v[i],v[(i+1)%6],m,X))return 1;
  I d=norm(X);if(!clip(d,m2.l,S))return 1;lows[n++]=d;
  for(int j=0;j<7+i;j++)if(j!=i&&j!=(i+1)%6&&(j<7||(mask>>(j-7)&1))){
    I g=norm(X-v[j]);if(!clip(g,m2.l,S))return 1;
    lows[n++]=g;
  }
 }
 if(ranktest(m2,lows,n))return 2;
 return 0;
}

long long ct[4];
void go(Box box,int depth){
 int t=bridge?bridgeTest(box):mirrorTest(box);
 if(t||depth>=cap){ct[t]++;return;}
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
 for(bool kind:{false,true})for(int a:{13,15,24})for(int b:{15,24,35})if(a<b)for(int c:{24,36}){
  bridge=kind;fir=a;sec=b;mask=c;
  if(bridge&&(c!=24||b==35))continue;
  if(c==36&&(a!=13||b==24))continue;
  for(auto&v:ct)v=0;
  go({I(S,(S*6+4)/5),I(0,S/2),I(0,S/2),I(0)},0);
  printf("%s %d %d mask %d bounds %lld rank %lld open %lld\n",bridge?"bridge":"mirror",fir,sec,mask,ct[1],ct[2],ct[0]);fflush(stdout);
  total+=ct[1]+ct[2];
 }
 printf("total leaves %lld\n",total);
}
