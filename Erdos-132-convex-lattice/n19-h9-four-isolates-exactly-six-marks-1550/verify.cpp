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

bool junction(V U,V T,I m,V &X){
    V d=T-U;
    I d2=norm(d);
    if(!clip(d2,sq(m).l,S))return false;
    I len=rt(d2);if(!clip(len,m.l,S))return false;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return false;
    X=(U+T)*(I(1)/2)+p*rt(1-d2/4);
    return true;
}

bool trap(V A,V B,I p,I m,V &U,V &T){
 V d=B-A;
 I f=norm(d);if(!clip(f,sq(m).l,S))return false;
 I x=rt(f);if(!clip(x,m.l,S))return false;
 I y=p/x;if(!clip(y,m.l,S))return false;
 V F=d*(I(1)/x);if(!clip(F.x,0,S)||!clip(F.y,-S,S))return false;
 V mid=(A+B)*(I(1)/2)+rot(F)*rt(1-sq(x-y)/4);
 U=mid+F*(y/2);T=mid-F*(y/2);
 return true;
}

bool meet(V &U,V V1){
 return clip(U.x,V1.x.l,V1.x.r)&&clip(U.y,V1.y.l,V1.y.r);
}

bool left(V A,V B,I p,int sign,V &T){
 V d=B-A;
 I a=norm(d);if(!clip(a,S/16384,S))return false;
 I l=rt(a);if(!clip(l,S/128,S))return false;
 V F=d*(1/l);if(!clip(F.x,0,S)||!clip(F.y,-S,S))return false;
 I t=(a+sign*p)/(2*l),r=sign>0?1+p:I(1);
 T=A+F*t+rot(F)*rt(r-sq(t));return true;
}
int missing(Box box,int st){
 auto [s,z,t,u]=box;
 I p=mode==37?z:s*z,D2=1+p,D=rt(D2),m(S/128,S/2);
 if(3*p.l>S)return 0;
 I b=p/(rt(D2-I(1)/4)+rt(I(3)/4));
 if(!clip(m,b.l,S/2))return 0;I m2=sq(m);
 V v[11];v[0]={0,0};v[2]={1,0};v[1]={t,-u};
 I a=mode==37?(p-sq(s))/(2*s):(z-s)/2;
 if(!clip(a,-S,S))return 0;
 V f={a,rt(1-sq(a))};
 v[3]=v[2]+f*s;
 if(mode!=37)v[7]=f*z;
 if(mode==14){
  V U=(v[7]-v[2])*(1/D);
  I c=(sq(t)+p)/(2*t*D);if(!clip(c,0,S))return 0;
  v[1]=v[2]+(U*c+rot(U)*rt(1-sq(c)))*t;
  if(!clip(v[1].x)||!clip(v[1].y,-S,0))return 0;
  v[4]={rt(D2-sq(u)),u};
  if(!left(v[0],v[1],p,-1,v[5]))return 0;
 }else if(!trap(v[0],v[1],p,m,v[4],v[5]))return 0;
 if(mode==17){
  if(!left(v[1],v[2],p,1,v[6]))return 0;
 }else{
  V T;if(!trap(v[1],v[2],p,m,v[6],T))return 0;
  if(mode==37)v[7]=T;
  else if(!meet(v[7],T))return 0;
 }
 for(int i=3;i<=7;i++)if(!clip(v[i].y))return 0;
 I low[76];int n=0;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   int k=10*i+j;
   if(k==3||k==4||k==15||k==16||k==27)continue;
   I g=norm(v[i]-v[j]);
   if(k!=mode&&(k==2||k==5||k==14||k==17||k==26||k==37)){
    if(!clip(g,S,S))return 0;
   }else{
    if(!clip(g,m2.l,S))return 0;low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return 0;
 v[8]=(v[2]+v[3])*(I(1)/2)+rot(f)*rt(1-sq(s)/4);
 if(!junction(v[4],v[5],m,v[9])||!junction(v[6],v[7],m,v[10]))return 0;
 for(int i=8;i<11;i++)for(int j=0;j<i;j++){
  if(j==2*(i-7)||j==2*(i-7)+1)continue;
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 return st;
}
int matching(Box box,int st) {
 I w=box[0],p=sq(w),d2=1+p,D=rt(d2),m2(S/16384,S/4);
 I x[3],y[3],c[3],s[3],low[60];int n=0;
 for(int j=0;j<3;j++){
   I z=box[j+1],f=rt(p+sq(z));x[j]=f+z;y[j]=f-z;
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   if(z.l>=0)y[j]=p/x[j];else if(z.r<=0)x[j]=p/y[j];
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   low[n++]=sq(x[j]);low[n++]=sq(y[j]);
   s[j]=f/D;c[j]=rt(1-sq(z))/D;
 }
 if(ranktest(m2,low,n))return 0;
 V v[14];v[1]={0,0};v[5]={0,D};
 V F={c[0],-s[0]},G={c[1],s[1]};
 v[0]=v[1]-F*x[0];v[4]=v[5]+F*y[0];
 v[2]=v[1]+G*x[1];v[6]=v[5]-G*y[1];
 V K={1-2*sq(s[1]),2*c[1]*s[1]};
 V J=K*c[2]+rot(K)*s[2];
 if(!clip(J.x,-S,S)||!clip(J.y,0,S))return 0;
 v[3]=v[2]+J*x[2];v[7]=v[6]-J*y[2];
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
  if(j-i==1 && i!=3)continue;
  if(i<4&&j>=4&&j-i>=3&&j-i<=5)continue;
  I g=norm(v[i]-v[j]);
  if(i==0&&j==3){if(!clip(g,S,S))return 0;}
  else{if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 if(ranktest(m2,low,n))return 0;
 {
  V dirs[]={F,G,J};V X[8];
  int alive=0;I extra[8][6];
  for(int i=0;i<8;i++){
   V A=v[i],B=v[(i+1)%8],E;
   I h;
   if(i%4==3){
    h=norm(B-A);if(!clip(h,m2.l,S))continue;
    E=(B-A)*(1/rt(h));if(!clip(E.x,-S,S)||!clip(E.y,-S,S))continue;
   }else{
    E=dirs[i%4]*(i<4?1:-1);h=sq(i<4?x[i]:y[i-4]);
   }
   X[i]=(A+B)*(I(1)/2)+rot(E)*rt(1-h/4);
   int a=n;
   for(int j=0;j<8;j++)if(j!=i&&j!=(i+1)%8){
    I q=norm(v[j]-X[i]);if(!clip(q,m2.l,S))break;
    extra[i][a-n]=q;low[a++]=q;
   }
   if(a==n+6&&!ranktest(m2,low,a))alive|=1<<i;
  }
  for(int i=0;i<8;i++)if(alive>>i&1)
  for(int j=0;j<i;j++)if(alive>>j&1)
  for(int k=0;k<j;k++)if(alive>>k&1){
   int a=n;
   for(int l:{i,j,k})for(int f=0;f<6;f++)low[a++]=extra[l][f];
   bool ok=true;
   for(int l:{i,j,k})for(int r:{i,j,k})if(r<l){
    I q=norm(X[l]-X[r]);if(!clip(q,m2.l,S)){ok=false;break;}low[a++]=q;
   }
   if(ok&&!ranktest(m2,low,a))return st;
  }
 }
 return 0;
}
long long ct[2];
void go(Box box,int depth,int st){
 st=mode==0?matching(box,st):missing(box,st);
 if(!st){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}


int main(){
 cap=14;
 I q(S/128,S),unit(0,S),p(0,S/3+1),z(-S/2,S/2),w(S/128,578*S/1000);
 for(int a:{0,14,17,37}){
  mode=a;ct[0]=ct[1]=0;
  if(!mode)go({w,z,z,z},0,1);
  else go({q,mode==37?p:q,mode==14?q:unit,unit},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}
