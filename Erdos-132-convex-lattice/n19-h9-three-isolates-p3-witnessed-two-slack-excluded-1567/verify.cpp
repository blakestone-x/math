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

using Box=array<I,3>;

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

int test(Box box,int st){
 auto [m,x,z]=box;
 if(x.r<m.l)return 0;
 I d=rt(1-sq(x)/4),p=sq(m)+2*m*d,D2=1+p;
 if(3*p.l>S)return 0;
 I c=1-sq(x)/(2*D2),s=x*(d+m)/D2;
 I u=c,t=s;
 if(mode>=2){u=1-sq(m)/(2*D2);t=m*rt(D2-sq(m)/4)/D2;}
 V v[9];
 if(mode%2==0){
   I r=z;if(r.r<m.l)return 0;
   I a=(sq(r)-p)/(2*r);if(!clip(a,-S,S))return 0;
   I h=rt(1-sq(a));v[0]={0,0};v[1]={r,0};v[4]={a,h};v[3]={r-a,h};if(mode==0)v[8]={r/2,h-rt(1-sq(p/r)/4)};
   v[2]=v[3]*c-rot(v[3])*s;
   v[5]=v[1]+(v[4]-v[1])*u+rot(v[4]-v[1])*t;
 }else{
   I f=rt(p+sq(z)),g=rt(1-sq(z)),y=f+z,l=f-z;
   if(!clip(y,m.l,S)||!clip(l,m.l,S))return 0;
   if(z.l>=0)l=p/y;else if(z.r<=0)y=p/l;
   if(!clip(y,m.l,S)||!clip(l,m.l,S))return 0;
   v[0]={0,0};v[1]={g,z};v[2]={g,f};v[5]={0,y};if(mode==1)v[8]={rt(1-sq(y)/4),y/2};
   v[3]=v[2]*c+rot(v[2])*s;
   v[4]=v[1]+(v[5]-v[1])*u-rot(v[5]-v[1])*t;
 }
 v[6]=(v[2]+v[3])*(m/(2*(d+m)));
 if(mode<2)v[7]=v[1]+(v[4]+v[5]-v[1]*2)*(m/(2*(d+m)));
 I low[35];int n=0;
 low[n++]=sq(m);low[n++]=sq(x);
 int count=mode<2?9:7;
 for(int i=0;i<count;i++)for(int j=i+1;j<count;j++){
   int k=10*i+j;
   if((mode==0&&(k==38||k==48))||(mode==1&&(k==8||k==58)))continue;
   if(k==2||k==3||k==14||k==15||k==23||k==45)continue;
   if(k==26||k==36||k==6||k==17||k==47||k==57)continue;
   if(mode%2==0&&(k==4||k==13))continue;
   if(mode%2==1&&(k==1||k==25))continue;
   I g=norm(v[i]-v[j]);if(!clip(g,sq(m).l,S))return 0;low[n++]=g;
 }
 if(ranktest(sq(m),low,n))return 0;
 return st;
}
long long ct[2];
void go(Box box,int depth,int st){
 st=test(box,st);
 if(!st){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 int dim=3;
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
 cap=14;I q(S/128,S),unit(-S/2,S/2),m(S/128,S/5);
 for(mode=0;mode<4;mode++){
  ct[0]=ct[1]=0;go({m,q,mode%2==0?q:unit},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}
