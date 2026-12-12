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


int outer(Box box,int st) {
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
  if(i==0&&j==3&&mode!=0){if(!clip(g,S,S))return 0;}

  else{if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 if(ranktest(m2,low,n))return 0;
 {
   int alive=0;int pos[]={1,2,4,5,6};
   V dirs[]={F,G,J};I extras[5][8];
   for(int i=0;i<5;i++){
    int j=pos[i];int l=j%4;
    V A=v[j],B=v[j+1];
    V X=(A+B)*(I(1)/2)+rot(dirs[l])*((j<4?1:-1)*rt(1-sq(j<4?x[l]:y[l])/4));
    v[9+i]=X;int a=n;
    for(int k=0;k<8;k++)if(k!=j&&k!=j+1){
     I g=norm(v[k]-X);if(!clip(g,m2.l,S))break;low[a]=g;extras[i][a-n]=g;a++;
    }
    if(a<n+6||ranktest(m2,low,a))continue;
    alive|=1<<i;
   }
   bool ok=false;
   for(int i=0;i<5&&!ok;i++)if(alive>>i&1){
    for(int k=0;k<6;k++)low[n+k]=extras[i][k];
    for(int j=0;j<i;j++)if(alive>>j&1){
     for(int k=0;k<6;k++)low[n+6+k]=extras[j][k];
     I g=norm(v[9+i]-v[9+j]);if(!clip(g,m2.l,S))continue;low[n+12]=g;
     if(!ranktest(m2,low,n+13)){ok=true;break;}
    }
   }
   if(!ok&&!(mode==2&&alive))return 0;
 }
 {
   V A=v[4]-v[0], B=v[7]-v[0];I z=A.x*B.y-A.y*B.x;
   I g=norm(v[7]-v[4]);if(mode==1&&(g+z*I(3)/256).l>S)return 0;
   if(mode!=1){
     I b=norm(B);if(!clip(b,S/16384,S))return 0;
     I len=rt(b),t=(p+b)/(2*len);
     if(!clip(t,0,D.r))return 0;
     V E=B*(1/len);
     if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return 0;
     v[8]=v[0]+E*t-rot(E)*rt(d2-sq(t));
     for(int j=1;j<=6;j++){
       I g=norm(v[8]-v[j]);if(!clip(g,m2.l,S))return 0;low[n++]=g;
     }
     if(ranktest(m2,low,n))return 0;
     if(mode==2){
      int pos[]={1,2,4,5,6};bool ok=false;
      for(int i=0;i<5;i++){
       int a=n;
       for(int j=0;j<=8;j++)if(j!=pos[i]&&j!=pos[i]+1){
         I g=norm(v[9+i]-v[j]);if(!clip(g,m2.l,S))break;low[a++]=g;
       }
       if(a==n+7&&!ranktest(m2,low,a)){ok=true;break;}
      }
      if(!ok)return 0;
     }
   }
 }
 return st;
}
int inner(Box box,int st) {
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
 V v[9];v[1]={0,0};v[5]={0,D};
 V F={c[0],-s[0]},G={c[1],s[1]};
 v[0]=v[1]-F*x[0];v[4]=v[5]+F*y[0];
 v[2]=v[1]+G*x[1];v[6]=v[5]-G*y[1];

 I dt=c[0]*c[1]-s[0]*s[1];
 I t2=sq(x[0])+sq(x[1])+2*x[0]*x[1]*dt;
 I q2=1+sq(x[0])-2*x[0]*(c[0]*c[1]*y[1]+s[0]*(D-s[1]*y[1]));
 if(!clip(t2,m2.l,S)||!clip(q2,m2.l,S))return 0;
 low[n++]=t2;low[n++]=q2;
 I a2=sq(y[0])+sq(y[1])+2*y[0]*y[1]*dt;
 if(!clip(a2,m2.l,S))return 0;low[n++]=a2;
 I b2=1+sq(y[0])-2*y[0]*(c[0]*c[1]*x[1]+s[0]*(D-s[1]*x[1]));
 if(!clip(b2,m2.l,S))return 0;
 low[n++]=b2;
 if(ranktest(m2,low,n))return 0;
 V A=v[2]-v[0],B=v[6]-v[0];I z=box[3],g=rt(1-sq(z));
 auto cr=[](V a,V b){return a.x*b.y-b.x*a.y;};
 if(cr(A,B).r<=0||cr(v[1]-v[0],B).r<=0||cr(B,v[4]-v[0]).l>=0)return 0;
 V U=mode==4?B:A;I h=mode==4?q2:t2,len;
 I hl=norm(U);
 if(!clip(h,hl.l,hl.r))return 0;
 if(!clip(h,S/16384,S))return 0;
 len=rt(h);if(!clip(len,S/128,S))return 0;
 V E=U*(1/len);if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return 0;
 V W,T;
 if(mode==4) {
   T=E*(len/2)-rot(E)*rt(1-h/4);
   W=rot(T)*g-T*z;
 } else {
   I c=(h+sq(y[2])-1)/(len*2*y[2]);if(!clip(c,-S,S))return 0;
   W=E*c+rot(E)*rt(1-sq(c));T=W*(-z)-rot(W)*g;
 }
 if(!clip(W.x,-S,S)||!clip(W.y,-S,S)||!clip(T.x,-S,S)||!clip(T.y,-S,S))return 0;
 v[3]=v[0]+T;v[7]=v[0]+W*y[2];v[8]=v[3]+W*x[2];
 if(cr(A,T).r<=0||cr(T,v[4]-v[0]).r<=0||cr(B,W).r<=0||cr(v[8]-v[0],v[4]-v[0]).r<=0)return 0;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
  int k=10*i+j;
  if(k==1||k==12||k==38||k==45||k==56||k==7)continue;
  if(k==4||k==15||k==26||k==37||k==8)continue;
  if(k==5||k==14||k==16||k==25||k==3||k==78)continue;
  if(mode==4?k==36:k==27)continue;
  I a=norm(v[i]-v[j]);if(!clip(a,m2.l,S))return 0;low[n++]=a;
 }
 if(ranktest(m2,low,n))return 0;
 int pos[]={0,1,3,4,5,7},end[]={1,2,8,5,6,0};
 V dirs[]={F,G,W};
 for(int i=0;i<6;i++){
   V A=v[pos[i]],B=v[end[i]],J=dirs[i%3];
   V X=(A+B)*(I(1)/2)+rot(J)*((i<3?1:-1)*rt(1-sq(i<3?x[i]:y[i-3])/4));
   int a=n;
   for(int j=0;j<=8;j++)if(j!=pos[i]&&j!=end[i]){
      I g=norm(v[j]-X);if(!clip(g,m2.l,S))break;low[a++]=g;
   }
   if(a==n+7&&!ranktest(m2,low,a))return st;
 }
 return 0;
}
bool build(V A,V B,I r,I q,V &T){
 V d=B-A;I h=norm(d);
 if(!clip(h,S/16384,S))return false;
 I l=rt(h);if(!clip(l,S/128,S))return false;
 I u=(h+r-q)/(2*l);
 V F=d*(1/l);
 if(!clip(F.x,-S,S)||!clip(F.y,-S,S))return false;
 T=A+F*u+rot(F)*rt(r-sq(u));return true;
}
int corner(Box box,int st){
 I p=sq(box[0]),d2=1+p,D=rt(d2),m2(S/16384,S/4);
 V v[9];v[2]={0,0};v[7]={0,D};
 I low[50];int n=0;
 for(int i:{1,3}){
   I z=box[i==1?1:2],f=rt(p+sq(z)),x=f+z,y=f-z;
   if(!clip(x,S/128,S)||!clip(y,S/128,S))return 0;
   if(z.l>=0)y=p/x;else if(z.r<=0)x=p/y;
   if(!clip(x,S/128,S)||!clip(y,S/128,S))return 0;
   low[n++]=sq(x);low[n++]=sq(y);
   V F={(i-2)*rt(1-sq(z))/D,f/D};
   v[i]=v[2]+F*x;v[i+5]=v[7]-F*y;
 }
 if(!build(v[8],v[1],1,1,v[4]))return 0;
 if(!build(v[3],v[4],mode==6?I(1):d2,d2,v[0]))return 0;
 if(!build(v[0],v[1],mode==6?d2:I(1),d2,v[5]))return 0;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++) {
   int k=10*i+j;
   if(k==3||k==4||k==5||k==14||k==15||k==16||k==17||k==26||k==27||k==28||k==37||k==38||k==48)continue;
   I a=norm(v[i]-v[j]);if(mode==6&&k==6){if(!clip(a,S,S))return 0;continue;}
   if(!clip(a,m2.l,S))return 0;low[n++]=a;
 }
 if(ranktest(m2,low,n))return 0;
 if(mode==5)return st;
 for(int i:{6,7}){
   V X;if(!build(v[i],v[i+1],1,1,X))continue;
   int a=n;
   for(int j=0;j<=8;j++)if(j!=i&&j!=i+1){
    I g=norm(X-v[j]);if(!clip(g,m2.l,S))break;low[a++]=g;
   }
   if(a==n+7&&!ranktest(m2,low,a))return st;
 }
 return 0;
}
long long ct[2];
void go(Box box,int depth,int st){
 st=mode<3?outer(box,st):mode<5?inner(box,st):corner(box,st);
 if(!st){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 int dim=mode<5?4:3;
 for(int i=0;i<(1<<dim);i++){
  Box c=box;
  for(int j=0;j<dim;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}


int main(){
 cap=17;I z(-S/2,S/2),w(S/128,578*S/1000);
 for(mode=0;mode<=6;mode++){
   ct[0]=ct[1]=0;
   go({w,z,z,z},0,1);printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);
   fflush(stdout);assert(!ct[1]);
 }
}
