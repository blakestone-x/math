#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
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
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}



I half=I(1)/2,g=rt(3),r=g/3;
V spin(V x){return (rot(x)*g-x)*half;}
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;

V apply(int i,V z){if(i%2==0)z.y=-z.y;for(int k=0;k<i/2;k++)z=spin(z);return z;}
int i2;
bool split(I *low,int n,int *id){
 I more[6]; int k=0;
 for(auto p:{pair{2,5},pair{3,4},pair{0,3},pair{4,5}}){
  I a=low[id[p.first]],b=low[id[p.second]];
  more[k++]={min(a.l,b.l),max(a.r,b.r)};
 }
 L v[9];for(auto&t:v)t=S+1;v[0]=-1;
 for(int i=0;i<7;i++){
  for(int j=0;j<n;j++)if(low[j].l>v[i])v[i+1]=min(v[i+1],low[j].r);
  for(int j=0;j<k;j++)if(more[j].l>v[i])v[i+2]=min(v[i+2],more[j].r);
 }
 for(int j=0;j<n;j++)if(low[j].l>v[7])return true;
 return v[8]<=S;
}
bool possible(int k,I s,I h,I q){
 I c=rt(1-sq(s)),sy=(g*c-s)*half,cy=(c+g*s)*half;
 I D=c+r*s;if(sq(D).l*100>133*S)return false;
 V C[6],X[6];
 C[0]=V{r*c,-r*s},C[1]=V{r*c,r*s};
 I u=rt(1-sq(r*s))-r*c,v=rt(1-sq(r*sy))-r*cy;
 X[0]=V{-u,0};X[1]=V{-half*v,-half*g*v};
 for(int i=2;i<6;i++){C[i]=spin(C[i-2]);X[i]=spin(X[i-2]);}
 V Y=C[1]+turn(X[0]-C[1],h),Z=apply(i2,C[1]+turn(X[0]-C[1],q));
 auto lim=norm(X[0]-X[1]).r;
 if(sq(h).l>lim||sq(q).l>lim)return false;
 int id[6];I low[30];int n=0;
 low[n++]=sq(2*r*s);low[n++]=sq(2*r*sy);
 for(int i=0;i<6;i++){
  if(i!=1){id[i]=n;low[n++]=norm(C[i]-Y);}
  if(i!=i2)low[n++]=norm(C[i]-Z);
  if(i!=k&&i!=(k+1)%6)low[n++]=norm(C[i]-X[k]);
 }
 low[n++]=norm(Y-X[k]);low[n++]=norm(Z-X[k]);low[n++]=norm(Z-Y);
 I m(T,S);
 for(int i=0;i<n;i++)if(!clip(low[i],m.l,S))return false;
 return !ranktest(m,low,n)&&!split(low,n,id);
}
long long cases,unresolved;
void go(int k,I s,I h,I q,int d){
 if(!possible(k,s,h,q)){cases++;return;}
 if(!d){
  if(unresolved++<1)printf("open %d %.11f %.11f %.11f\n",k,s.l/double(S),h.l/double(S),q.l/double(S));
  return;
 }
 L a=(s.l+s.r)/2,b=(h.l+h.r)/2,e=(q.l+q.r)/2;
 for(I z:{I(s.l,a),I(a,s.r)})for(I u:{I(h.l,b),I(b,h.r)})for(I w:{I(q.l,e),I(e,q.r)})go(k,z,u,w,d-1);
}
int main(){
 int d=15;
 for(int i=0;i<6;i++)for(i2=0;i2<6;i2++){
  if(i!=0&&i!=3&&i2>=2)continue;
  cases=unresolved=0;go(i,I(S/256,S/2),I(0,S),I(0,S),d);
  assert(!unresolved);
  printf("mode %d %d rejected %lld open %lld\n",i,i2,cases,unresolved);
 }
}
