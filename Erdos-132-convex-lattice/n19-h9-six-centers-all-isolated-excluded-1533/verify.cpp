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
int test(Box box,int st){
 auto [s,z,t,u]=box;

 I p=s*z,D=rt(1+p),m(S/128,S/2),m2=sq(m);

 V v[14];
 v[0]={0,0};v[2]={1,0};v[1]={t,-u};
 if(!trap(v[0],v[1],p,m,v[4],v[5])||!trap(v[1],v[2],p,m,v[6],v[7]))return 0;
 V f={(z-s)/2,rt(1-sq(z-s)/4)};
 v[3]=v[2]+f*s;v[8]=f*z;
 for(int i=3;i<=8;i++)if(!clip(v[i].y))return 0;

 I low[76];int masks[76],n=0;
 auto save=[&](I g,int bits){
   if(!clip(g,m2.l,S)){st&=bits;return;}
   assert(n<76);low[n]=g;masks[n++]=bits;
 };
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   int k=10*i+j;
   if(k==3||k==4||k==15||k==16||k==27||k==28)continue;
   I g=norm(v[i]-v[j]);
   if(k==2||k==5||k==14||k==17||k==26||k==38){
    if(!clip(g,S,S))return 0;
   }else{
    save(g,0);if(!st)return 0;
   }
 }
 if(ranktest(m2,low,n))return 0;
 for(int i=0;i<5;i++){
   if(st==(1<<i))continue;
   V A=v[3+i],B=v[4+i];V &X=v[9+i];
   if(!(i%2?junction(A,B,m,X):flank(A,B,v[i/2],D,m,X)))st&=1<<i;
   else for(int j=0;j<9+i;j++)if(j!=3+i&&j!=4+i){
    int bits=(1<<i)|(j<9?0:1<<(j-9));
    if(st&~bits)save(norm(v[j]-X),bits);
   }
   if(!st)return 0;
 }
 for(int b=1;b<=16;b*=2)if(st&b){
   I a[80];int k=0;
   for(int j=0;j<n;j++)if(!(masks[j]&b))a[k++]=low[j];
   if(ranktest(m2,a,k))st^=b;
 }
 return st;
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
 cap=8;I q(S/128,S),unit(0,S);
 go({q,q,unit,unit},0,31);
 printf("closed %lld open %lld\n",ct[0],ct[1]);assert(!ct[1]);
}
