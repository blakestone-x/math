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
 auto [m,r,a]=box;
 I d=rt(1-sq(m)/4),p=sq(m)+2*m*d,D2=1+p;
 if(r.r<m.l||3*p.l>S)return 0;
 I c=1-sq(m)/(2*D2),s=m*(d+m)/D2;
 V v[9];
 bool triple=(mode>=5);
 int q=(mode>=5?mode-5:mode);
 I u=triple?1-2*sq(s):c,vv=triple?2*c*s:s;
 if(q==0||q==4){
   I x=(sq(r)-p)/(2*r);if(!clip(x,-S,S))return 0;
   I h=rt(1-sq(x));v[0]={0,0};v[1]={r,0};v[4]={x,h};if(q==0)v[3]={r-x,h};else{
    if(a.r<(r-x).l)return 0;
    v[3]={a,rt(D2-sq(a))};
   }
   v[2]=v[3]*u-rot(v[3])*vv;
   v[5]=v[1]+(v[4]-v[1])*c+rot(v[4]-v[1])*s;
 }else{
   if(q==1||q==2){
    v[0]={0,0};v[1]={1,0};
    v[2]={r,rt(D2-sq(r))};v[5]={1-a,rt(D2-sq(a))};
    if(q==1){I g=norm(v[2]-v[5]);if(!clip(g,S,S))return 0;}
   }else{
    v[2]={1,0};v[5]={0,0};
    v[0]={1-r,-rt(D2-sq(r))};v[1]={a,-rt(D2-sq(a))};
   }
   v[3]=v[0]+(v[2]-v[0])*u+rot(v[2]-v[0])*vv;
   v[4]=v[1]+(v[5]-v[1])*c-rot(v[5]-v[1])*s;
 }
 v[6]=v[0]+(v[2]+v[3]-v[0]*2)*(m/(2*(d+m)));
 if(triple){
   I H=c*rt(D2),h=rt(1-D2*sq(s));
   v[6]=v[0]+(v[2]+v[3]-v[0]*2)*(p/(2*H*(H+h)));
 }
 v[8]=v[1]+(v[4]+v[5]-v[1]*2)*(m/(2*(d+m)));
 I low[45];int n=0;
 low[n++]=sq(m);
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   int k=10*i+j;
   if(i==7||j==7)continue;
   if(k==2||k==3||k==14||k==15||(!triple&&k==23)||k==45)continue;
   if(k==26||k==36||k==48||k==58)continue;
   if((!triple&&k==6)||k==18)continue;
   if((q==0&&(k==4||k==13))||(q==4&&k==4))continue;
   if((q==1||q==2)&&k==1)continue;
   if((q==1||q==3)&&k==25)continue;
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
 int dim=(mode==0||mode==5)?2:3;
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
 cap=14;I q(S/128,S),unit(S/2,6*S/5),m(S/128,S/6+1);
 for(mode=0;mode<7;mode++){
  ct[0]=ct[1]=0;go({m,mode==0||mode==4||mode==5?q:unit,mode==4?I(0,6*S/5):unit},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}
