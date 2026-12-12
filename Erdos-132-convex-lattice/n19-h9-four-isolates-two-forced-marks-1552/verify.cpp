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



bool unit(V U,V &E,I m2){
 I q=norm(U);if(!clip(q,m2.l,S))return false;
 E=U*(1/rt(q));return clip(E.x,-S,S)&&clip(E.y,-S,S);
}
int test(Box box,int st){
 I w=box[0],p=sq(w),d2=1+p,D=rt(d2),m2(S/16384,S/4);
 I b=p/(rt(d2-I(1)/4)+rt(I(3)/4));
 m2.l=max(m2.l,sq(b).l);
 I x[3],y[3],c[3],s[3],low[60];int n=0;
 for(int j=0;j<(mode==3?3:2);j++){
   I z=box[j+1],f=rt(p+sq(z));x[j]=f+z;y[j]=f-z;
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   if(z.l>=0)y[j]=p/x[j];else if(z.r<=0)x[j]=p/y[j];
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   low[n++]=sq(x[j]);low[n++]=sq(y[j]);
   s[j]=f/D;c[j]=rt(1-sq(z))/D;
 }
 if(ranktest(m2,low,n))return 0;
 V v[8];v[1]={0,0};v[5]={0,D};
 V F={c[0],-s[0]},G={c[1],s[1]},J;
 v[0]=v[1]-F*x[0];v[4]=v[5]+F*y[0];
 if(mode!=4){v[2]=v[1]+G*x[1];v[6]=v[5]-G*y[1];}
 I t=box[3],C=1-2*sq(t),S1=2*t*rt(1-sq(t));
 if(mode==3){
   V K={1-2*sq(s[1]),2*c[1]*s[1]};
   J=K*c[2]+rot(K)*s[2];
   if(!clip(J.x,-S,S)||!clip(J.y,0,S))return 0;
   v[3]=v[2]+J*x[2];v[7]=v[6]-J*y[2];
 }else if(mode==1){
   V E={2*c[0]*s[0],1-2*sq(s[0])};
   v[3]=v[0]+E*C-rot(E)*S1;
   V L=v[3]-v[2],U;if(!unit(L,U,m2))return 0;
   I z=norm(L);if(!clip(z,m2.l,S))return 0;
   I a=(z-p)/(2*rt(z));if(!clip(a,-S,S))return 0;
   v[7]=v[2]+U*a+rot(U)*rt(1-sq(a));
 }else{
   if(mode==4)v[6]={-S1,C};
   V L=v[6]-v[0],U;if(!unit(L,U,m2))return 0;
   I z=norm(L);if(!clip(z,m2.l,S))return 0;
   v[3]=(v[0]+v[6])*(I(1)/2)-rot(U)*rt(1-z/4);
   V E=v[6]-v[3];if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return 0;
   if(mode==2)v[7]=v[3]+(E*C+rot(E)*S1)*D;
   else{
     J=E*(-box[2])-rot(E)*rt(1-sq(box[2]));
     if(!clip(J.x,-S,S)||!clip(J.y,-S,S))return 0;
     v[2]=v[3]-J*x[1];v[7]=v[6]-J*y[1];
   }
 }
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   if(j-i==4)continue;
   int k=10*i+j;
   I g=norm(v[i]-v[j]);
   bool mark=k==5||k==14||k==16||(k==25&&mode!=4)||(k==27&&mode!=2)||(k==36&&mode!=1)||(k==3&&mode!=3);
   if(mark){if(!clip(g,S,S))return 0;}
   else {if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 if(ranktest(m2,low,n))return 0;
 {
  V X[8];int alive=0;I extra[8][6];
  for(int i=0;i<8;i++){
   V A=v[i],B=v[(i+1)%8],E;
   I h=norm(B-A);if(!clip(h,m2.l,S))continue;
   if(i%4==0)E=F;
   else if(i%4==1&&mode!=4)E=G;
   else if(i%4==2&&mode>=3)E=J;
   else if(!unit((B-A)*(i<4?1:-1),E,m2))continue;
   if(i>=4)E=E*(-1);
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
   int mask=(1<<i)|(1<<j)|(1<<k);
   constexpr int live[][5]={{0},{161,11,97,176,56},{131,161,11,22,0},{7,67,0,0,0},{133,13,208,28,52}};
   if(find(live[mode],live[mode]+5,mask)==live[mode]+5)continue;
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
 st=test(box,st);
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

#include <cstdlib>


int main(){
 cap=14;I z(-S/2,S/2),w(S/128,578*S/1000),t(0,S/2);
 for(mode=1;mode<=4;mode++){
  ct[0]=ct[1]=0;
  go({w,z,z,mode==3?z:t},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);
 }
}
