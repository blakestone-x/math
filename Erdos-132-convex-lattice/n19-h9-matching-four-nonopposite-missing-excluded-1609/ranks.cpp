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

I half=I(1)/2;
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;

int step,sym;
bool split(I *low,int n){
 int w[40]={};
 for(int i=0;i<n;i++)w[i]=1;
 for(int j=0;j<7;j++){
  bool change=false;
  auto push=[&](int i,int j,int k=1){if(w[i]+k>w[j]){change=true;w[j]=w[i]+k;}};
  for(int i=0;i<n;i++)for(int r=0;r<n;r++)if(low[i].r<low[r].l)push(i,r);
  
  if(step==1){
   push(0,4,1-sym);push(3,1,1-sym);push(7,6,1-sym);
   push(2,0);push(2,7);push(1,6);push(3,7);
  }else{
   push(5,2,1-sym);push(3,4,1-sym);push(5,3);push(2,4);
   push(0,7);push(5,7);push(1,6);
  }
  for(int i=0;i<n;i++)if(w[i]>7)return true;
  if(!change)break;
 }
 return false;
}

I g=rt(3)*half;
int yy;
constexpr int depth=18;
long long scans;
bool possible(int k,I a,I b,I x,int d){

 if(step==2){
  if(sym)a=b;else if(a.l>=b.r)return false;
 }
 I p=a*b;
 if((sq(a)+sq(b)+p).l>=S)return false;
 I s=(a-b)*half,c=rt(1-sq(s)),t0=(a+b)*half;
 V C[6],U;
 if(step==1){
 if(2*sq(x).l>S)return false;
 I w=rt(1-sq(x)),v=(a*w+rt(1+p-sq(a*x)))*half;
 if(!clip(v))return false;
 I h=rt(1-sq(v));
 if(x.l>h.r)return false;
 I A=v*w+h*x,B=v*w-h*x,P=h*w-v*x,Q=h*w+v*x;
 if(!clip(A,t0.l)||!clip(B,t0.l)||!clip(P)||!clip(Q))return false;
 U={1,0};
 C[0]={0,0};C[2]={s,c};C[3]={t0,c};C[4]={B,Q};C[5]={a,0};C[1]={a-A,P};
 }else{
 I z=rt(1+p-sq(x-half))-g;
 if(!clip(z))return false;
 U={s,-c};
 C[0]={0,0};C[1]={x,z};C[2]={1,0};C[3]=C[2]+U*b;C[4]={half,-g};C[5]=U*a;
 }
 I low[30];int n=0;
 for(int i=0;i<6;i++)low[n++]=i==2?sq(b):i==5?sq(a):norm(C[i]-C[(i+1)%6]);
 low[n++]=norm(C[1]-C[3]);low[n++]=step==1?norm(C[2]-C[4]):norm(C[1]-C[5]);
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return false;
 if(ranktest(I(T,S),low,n)||split(low,n))return false;
 bool valid=true;
 auto junction=[&](int k){
 int j=(k+1)%6;
 V E=k==2?U:k==5?U*(-1):(C[j]-C[k])*(I(1)/rt(low[k]));
 if(!clip(E.x,-S,S)||!clip(E.y,-S,S)){valid=false;return V{};}
 return (C[k]+C[j])*half-rot(E)*rt(1-low[k]*half*half);
 };
 V X=junction(k),Y=junction(yy);
 if(!valid)return false;
 for(int i=0;i<6;i++)if(i!=k&&i!=(k+1)%6)low[n++]=norm(C[i]-X);
 for(int i=0;i<6;i++)if(i!=yy&&i!=(yy+1)%6)low[n++]=norm(C[i]-Y);
 I t=norm(X-Y);if(t.l>S||t.r<T)return false;
 if(t.r<S)low[n++]=t;
 for(int i=8;i<n;i++)if(!clip(low[i],T,S))return false;
 if(ranktest(I(T,S),low,n)||split(low,n))return false;
 if(d<(step==1?11:9))return true;
 V J[6];for(int i=0;i<6;i++)J[i]=junction(i);
 if(!valid)return false;
 for(int l=0;l<6;l++){
  auto can=[&](auto&&self,I h,int deep)->bool{
   scans++;
   if(h.r<S/256||sq(h).l>norm(J[l]-J[(l+5)%6]).r)return false;
   V Z=C[l]+turn(J[l]-C[l],h);
   for(int i=0;i<6;i++)if(norm(Z-J[i]).r<T/4)return false;
   int r=n;
   for(int i=0;i<6;i++)if(i!=l)low[r++]=norm(C[i]-Z);
   low[r++]=norm(X-Z);low[r++]=norm(Y-Z);
   for(int j=n;j<r;j++)if(!clip(low[j],T,S))return false;
   if(ranktest(I(T,S),low,r)||split(low,r))return false;
   if(deep>=d)return true;
   L v=(h.l+h.r)/2;
   return self(self,I(h.l,v),deep+1)||self(self,I(v,h.r),deep+1);
  };
  if(can(can,I(0,2*S),0))return true;
 }
 return false;
}
long long cases,unresolved;
void go(int k,I p,I s,I h,int d){
 if(!possible(k,p,s,h,depth-d)){cases++;return;}
 if(!d){
  if(unresolved++<1)printf("open %d %.11f %.11f %.11f\n",k,p.l/double(S),s.l/double(S),h.l/double(S));
  return;
 }
 L a=(p.l+p.r)/2,b=(s.l+s.r)/2,c=(h.l+h.r)/2;
 for(int i=0;i<2-(step==2&&sym);i++)for(int j=0;j<2;j++){
  I z=i?I(a,p.r):I(p.l,a),u=j?I(b,s.r):I(s.l,b);
  if(step==2||!sym)for(I t:{I(h.l,c),I(c,h.r)})go(k,z,u,t,d-1);
  else go(k,z,u,h,d-1);
 }
}
int main(){
 for(step=1;step<=2;step++)for(sym=0;sym<=1;sym++)
 for(yy=1;yy<6;yy++)for(int i=0;i<yy;i++){
   if(step==1&&sym){
    int u=(10-i)%6,v=(10-yy)%6;
    if(pair{min(u,v),max(u,v)}<pair{i,yy})continue;
   }
   scans=cases=unresolved=0;
   go(i,I(S/128,S),I(S/128,S),I(0,(step==1&&sym)?0:S),depth);
   printf("step %d sym %d junctions %d %d primary %lld open %lld chords %lld\n",step,sym,i,yy,cases,unresolved,scans);fflush(stdout);
   assert(!unresolved);
 }
}
