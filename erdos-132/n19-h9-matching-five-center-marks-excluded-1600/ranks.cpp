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



I half=I(1)/2,g=rt(3);
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;



bool split(I *low,int n){
 int w[40]={};
 for(int i=0;i<n;i++)w[i]=1;
 for(int j=0;j<7;j++){
  for(int i=0;i<n;i++)for(int r=0;r<n;r++)if(low[i].r<low[r].l)w[r]=max(w[r],w[i]+1);
  for(auto a:{pair{1,3},pair{3,5},pair{6,4},pair{4,2},pair{1,0},pair{6,0}})w[a.second]=max(w[a.second],w[a.first]+1);
  
  for(int i=0;i<n;i++)if(w[i]>7)return true;
 }
 return false;
}
int yy;int arcs;bool checked=false;
bool possible(int k,I p,I s,I h){
 I D=rt(1+p),c=rt(1-sq(s));
 if((4*sq(s)+3*p).l>S)return false;
 V C[6],B=V{D,0};
 C[0]={0,0};C[3]=B;
 C[2]={(g*c+s)*half,(c-g*s)*half};
 C[4]={(g*c-s)*half,-(c+g*s)*half};
 I a[6],b[6];
 for(int i:{2,4}){
   I z=norm(B-C[i]);if(!clip(z,T,S))return false;
   b[i]=rt(z);a[i]=p/b[i];if(!clip(a[i],S/128,S))return false;
   V E=(B-C[i])*(I(1)/b[i]);
   if(!clip(E.x,0,S)||!clip(E.y,-S,S))return false;
   C[(i+3)%6]=E*a[i];
 }
 I t=p/(b[2]*b[4]);if(!clip(t,S/128,S))return false;
 I low[30];int n=0;
 auto dd=[&](int i,int j){return norm(C[i]-C[j]);};
 if(sq(t).r<T)return false;
 low[n++]=sq(t);
 for(int i=0;i<6;i++){
  int j=(i+1)%6;
  I z=dd(i,j);
  if(i==0)z=sq(a[4]);if(i==5)z=sq(a[2]);if(i==2)z=sq(b[2]);if(i==3)z=sq(b[4]);
  if(!clip(z,T,S))return false;
  low[n++]=z;
 }
 if(k<0){
  for(int i:{0,1}){
   V U[3];
   for(int m=0;m<3;m++){
    int a=i+2*m,b=(a+1)%6;
    V E=(C[b]-C[a])*(I(1)/rt(low[a+1]));
    U[m]=(C[a]+C[b])*half-rot(E)*rt(1+p-low[a+1]*half*half);
   }
   I w=norm(U[0]-U[1]);
   assert(w.l>S && w.r<S+p.l);
  }
  checked=true;
  return false;
 }
 auto junction=[&](int k){
 int j=(k+1)%6;
 V E=(C[j]-C[k])*(I(1)/rt(low[k+1]));
 return (C[k]+C[j])*half-rot(E)*rt(1-low[k+1]*half*half);

 };
 V X=junction(k);for(int i=0;i<6;i++)if(i!=k&&i!=(k+1)%6)low[n++]=norm(C[i]-X);
 I m0(T,S);
 for(int i=0;i<n;i++)if(!clip(low[i],m0.l,S))return false;
 if(ranktest(m0,low,n)||split(low,n))return false;
 int l=(yy+k)%6;
 V Y=junction(l);
 if(arcs){
  V U=junction((l+5)%6);
  if(sq(h).l>norm(Y-U).r)return false;
  Y=C[l]+turn(Y-C[l],h);
 }
 for(int i=0;i<6;i++)if(i!=l&&(arcs||i!=(l+1)%6))low[n++]=norm(C[i]-Y);
 low[n++]=norm(Y-X);
 
 I m(T,S);
 for(int i=0;i<n;i++)if(!clip(low[i],m.l,S))return false;
 return !ranktest(m,low,n)&&!split(low,n);
}
long long cases,unresolved;
void go(int k,I p,I s,I h,int d){
 if(!possible(k,p,s,h)){cases++;return;}
 if(!d){
  if(unresolved++<1)printf("open %d %.11f %.11f %.11f\n",k,p.l/double(S),s.l/double(S),h.l/double(S));
  return;
 }
 L a=(p.l+p.r)/2,b=(s.l+s.r)/2,c=(h.l+h.r)/2;
 for(I z:{I(p.l,a),I(a,p.r)})for(I u:{I(s.l,b),I(b,s.r)}){
  if(arcs)for(I t:{I(h.l,c),I(c,h.r)})go(k,z,u,t,d-1);
  else go(k,z,u,h,d-1);
 }
}
int main(){
 int d=24;
 L cut=333333*S/1000000;
 possible(-1,I(cut,S/3+1),I(0,S/2000+1),0);
 assert(checked);
 puts("both alternating pivot triples rejected near packing");
 for(arcs=0;arcs<=1;arcs++)
 for(int i=0;i<6;i++)for(yy=arcs?0:1;yy<6;yy++){
 int i3=(i==0||i==1||i==5)?3:1;
  int l=(i+yy)%6; if(arcs?(l!=i3):((l!=i3&&l!=i3-1)||(l==1&&i==4)))continue;
  cases=unresolved=0;go(i,I(S/256,cut+1),I(0,S/2),I(0,2*S),d);
  printf("%s %d %d rejected %lld open %lld\n",arcs?"single":"double",i,l,cases,unresolved);fflush(stdout);assert(!unresolved);
 }
}
