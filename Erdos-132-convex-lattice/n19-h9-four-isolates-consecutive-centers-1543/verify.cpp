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
int test(Box box,int st){
 auto [s,z,t,u]=box;
 I p=s*z,D=rt(1+p),m(S/128,S/2),m2=sq(m);
 V v[13];
 v[0]={0,0};v[2]={1,0};v[1]={t,-u};
 V f={(z-s)/2,rt(1-sq(z-s)/4)};
 v[3]=v[2]+f*s;v[7]=f*z;
 V U,T;
 if(!trap(v[0],v[1],p,m,v[4],v[5])||!trap(v[1],v[2],p,m,U,T))return 0;
 if(mode){if(!meet(v[7],T))return 0;v[6]=U;}
 else {if(!meet(v[5],U))return 0;v[6]=T;}
 for(int i=3;i<=7;i++)if(!clip(v[i].y))return 0;
 I low[76];int n=0;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   int k=10*i+j;
   if(k==3||k==4||k==15||k==27||k==(mode?16:26))continue;
   I g=norm(v[i]-v[j]);
   if(k==2||k==5||k==14||k==(mode?17:16)||k==(mode?26:25)||k==37){
    if(!clip(g,S,S))return 0;
   }else{
    if(!clip(g,m2.l,S))return 0;low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return 0;
 if(!mode)return st;
 V X[3];
 X[0]=(v[2]+v[3])*(I(1)/2)+rot(f)*rt(1-sq(s)/4);
 bool ok[]={true,junction(v[4],v[5],m,X[1]),junction(v[6],v[7],m,X[2])};
 for(int i=0;i<3;i++)for(int j=0;j<i;j++)if(ok[i]&&ok[j]){
   int a=n;
   for(int k:{i,j})for(int l=0;l<8;l++){
     if(l==2*k+2||l==2*k+3)continue;
     I g=norm(v[l]-X[k]);if(!clip(g,m2.l,S))break;low[a++]=g;
   }
   if(a!=n+12)continue;
   I g=norm(X[i]-X[j]);if(!clip(g,m2.l,S))continue;low[a++]=g;
   if(!ranktest(m2,low,a))return st;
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


int main(){
 cap=18;I q(S/128,S),unit(0,S);
 for(mode=0;mode<2;mode++){
  ct[0]=ct[1]=0;go({q,q,unit,unit},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);assert(!ct[1]);
 }
}
