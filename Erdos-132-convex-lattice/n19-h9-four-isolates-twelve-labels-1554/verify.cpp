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
long long cmpct;
bool refine(I a,V *v,V *X,I D,I m2,I *low,int n,int mask,int dep){
 int k=n;V U=v[0]-v[3];
 V Y=v[3]+(U*(1-2*sq(a))-rot(U)*(2*a*rt(1-sq(a))))*D;
 for(int i=0;i<7;i++)if(i!=3){
   I g=norm(Y-v[i]);if(!clip(g,m2.l,S))return false;
   low[n++]=g;
 }
 for(int i=0;i<6;i++)if(mask>>i&1){
   I g=norm(Y-X[i]);if(!clip(g,m2.l,S))return false;
   low[n++]=g;
 }
 if(ranktest(m2,low,n))return false;
 if(mask&192){
  bool last=(mask&128)!=0;
  V A=last?Y:v[6],B=last?v[0]:Y,E;
  I h=norm(B-A);if(!clip(h,m2.l,S)||!unit(B-A,E,m2))return false;
  V P=(A+B)*(I(1)/2)+rot(E)*rt(1-h/4);
  for(int i=0;i<7;i++)if(i!=(last?0:6)){
    I g=norm(v[i]-P);if(!clip(g,m2.l,S))return false;low[n++]=g;
  }
  for(int i=0;i<6;i++)if(mask>>i&1){
    I g=norm(X[i]-P);if(!clip(g,m2.l,S))return false;low[n++]=g;
  }
  if(ranktest(m2,low,n))return false;
 }
 if(!dep)return true;
 L mid=(a.l+a.r)/2;cmpct++;
 return refine({a.l,mid},v,X,D,m2,low,k,mask,dep-1)||refine({mid,a.r},v,X,D,m2,low,k,mask,dep-1);
}
int test(Box box,int dep){
 I w=box[0],p=sq(w),d2=1+p,D=rt(d2),m2(S/16384,S/4);
 I b=p/(rt(d2-I(1)/4)+rt(I(3)/4));
 m2.l=max(m2.l,sq(b).l);
 I x[3],y[3],c[3],s[3],low[60];int n=0;
 for(int j=0;j<2;j++){
   I z=box[j+1],f=rt(p+sq(z));x[j]=f+z;y[j]=f-z;
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   if(z.l>=0)y[j]=p/x[j];else if(z.r<=0)x[j]=p/y[j];
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   low[n++]=sq(x[j]);low[n++]=sq(y[j]);
   s[j]=f/D;c[j]=rt(1-sq(z))/D;
 }
 if(ranktest(m2,low,n))return 0;
 V v[8];v[1]={0,0};v[5]={0,D};
 V F={c[0],-s[0]},G={c[1],s[1]};
 v[0]=v[1]-F*x[0];v[4]=v[5]+F*y[0];
 {v[2]=v[1]+G*x[1];v[6]=v[5]-G*y[1];}
 I t=box[3],C=1-2*sq(t),S1=2*t*rt(1-sq(t));
 {
   V E={2*c[0]*s[0],1-2*sq(s[0])};
   v[3]=v[0]+E*C-rot(E)*S1;

 }
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   if(j-i==4)continue;
   int k=10*i+j;
   I g=norm(v[i]-v[j]);
   bool mark=k==5||k==14||k==16||k==25||k==3;
   if(mark){if(!clip(g,S,S))return 0;}
   else {if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 if(ranktest(m2,low,n))return 0;
 {
  V X[8];int alive=0;I extra[8][6];
  for(int i=0;i<6;i++){
   V A=v[i],B=v[i+1],E;
   I h=norm(B-A);if(!clip(h,m2.l,S))continue;
   if(i%4==0)E=F;
   else if(i%4==1)E=G;
   else if(!unit((B-A),E,m2))continue;
   if(i>=4)E=E*(-1);
   X[i]=(A+B)*(I(1)/2)+rot(E)*rt(1-h/4);
   int a=n;
   for(int j=0;j<7;j++)if(j!=i&&j!=i+1){
    I q=norm(v[j]-X[i]);if(!clip(q,m2.l,S))break;
    extra[i][a-n]=q;low[a++]=q;
   }
   if(a==n+5&&!ranktest(m2,low,a))alive|=1<<i;
  }
  for(int whole:{131,161,11,176,22,26,52,56,112}){
   int mask=whole&63;if((mask&alive)!=mask)continue;
   int a=n;bool ok=true;
   for(int i=0;i<6;i++)if(mask>>i&1){
    for(int f=0;f<5;f++)low[a++]=extra[i][f];
    for(int j=0;j<i;j++)if(mask>>j&1){
      I q=norm(X[i]-X[j]);if(!clip(q,m2.l,S)){ok=false;break;}low[a++]=q;
    }
   }
   if(ok&&!ranktest(m2,low,a)&&(dep<9||refine({0,S/2},v,X,D,m2,low,a,whole,dep+1)))return 1;
  }
 }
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

long long extra;
bool refine(I a,V *v,I D,I m2,I *low,int n,int r,int dep){
 int k=n;V U=(v[6-r]-v[r])*(1/D);
 V Y=v[r]+U*(1-2*sq(a))+rot(U)*(2*a*rt(1-sq(a)));
 for(int i=0;i<9;i++)if(i!=r){
   I g=norm(Y-v[i]);if(!clip(g,m2.l,S))return false;
   if(i==(r==1?2:6)&&g.r>=S)continue;
   low[n++]=g;
 }
 if(ranktest(m2,low,n))return false;
 if(!dep)return true;
 L mid=(a.l+a.r)/2;extra++;
 return refine({a.l,mid},v,D,m2,low,k,r,dep-1)||refine({mid,a.r},v,D,m2,low,k,r,dep-1);
}
int second(Box box,int dep){
 auto [s,z,t,u]=box;
 I p=s*z,D=rt(1+p),m(S/128,S/2),m2=sq(m);
 V v[13];
 v[0]={0,0};v[2]={1,0};v[1]={t,-u};
 V f={(z-s)/2,rt(1-sq(z-s)/4)};

 v[3]=v[2]+f*s;v[6]=f*z;
 if(!trap(v[0],v[1],p,m,v[4],v[5]))return 0;
 for(int i=3;i<=6;i++)if(!clip(v[i].y))return 0;
 I low[76];int n=0;
 I weak=p/(rt(D*D-I(1)/4)+rt(I(3)/4));
 m2.l=max(m2.l,sq(weak).l);
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   int k=10*i+j;
   if(k==3||k==4||k==15||k==26)continue;
   I g=norm(v[i]-v[j]);
   if(k==2||k==5||k==14||k==36){
    if(!clip(g,S,S))return 0;
   }else{
    if(!clip(g,m2.l,S))return 0;low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return 0;
 v[7]=(v[2]+v[3])*(I(1)/2)+rot(f)*rt(1-sq(s)/4);
 if(!junction(v[4],v[5],m,v[8]))return 0;
 for(int i=7;i<9;i++)for(int j=0;j<i;j++){
   if(j==2*(i-6)||j==2*(i-6)+1)continue;
   I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 if(dep<9)return 1;
 for(int r:{1,5})if(refine({0,S/2},v,D,m2,low,n,r,dep+1))return 1;
 return 0;
}

long long ct[2];int mode;
void go(Box box,int depth){
 if(!(mode?second(box,depth):test(box,depth))){ct[0]++;return;}
 if(depth>=14){ct[1]++;return;}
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
 I z(-S/2,S/2),w(S/128,578*S/1000),t(0,S/2),q(S/128,S),u(0,S);
 for(mode=0;mode<2;mode++){
  ct[0]=ct[1]=0;
  if(!mode)go({w,z,z,t},0);else go({q,q,u,u},0);
  printf("mode %d closed %lld open %lld additional bisections %lld\n",mode,ct[0],ct[1],mode?extra:cmpct);
  fflush(stdout);assert(!ct[1]);
 }
}
