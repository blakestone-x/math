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
bool operator<(I x,I y){return x.r<y.l;}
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
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
using Box=array<I,3>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 assert(n>0&&n<=50);
 L upper=d2.r;
 L tiny=max(max(T,d2.l/16384),sq((1-d2)/(rt(1-d2/4)+rt(3*d2/4))).l);
 for(int i=0;i<n;i++){
  low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,d2.r);
  if(low[i].l>low[i].r)return true;
  upper=min(upper,low[i].r);
 }
 for(int j=1;j<7;j++){
  L u=min(d2.r,4*upper);
  for(int i=0;i<n;i++)if(low[i].l>upper)u=min(u,low[i].r);
  upper=u;
 }
 if(upper*4<d2.l)return true;
 for(int i=0;i<n;i++)if(low[i].l>upper)return true;
 return false;
}



int mode;
int test(Box box,int depth){
 auto [u,v,b]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<b)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(b+p/b)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2};
 V W{0,0},A{1,0},Q=A-D*u,P=D*v;
 I z=rt(d2-sq(u)/4),w=rt(d2-sq(b)/4);
 V Z=D*(v/2)+rot(D)*((p/2-sq(v)/4)/(L1+z));
 if(mode<=1){

 V B=A-G*b;
 V U=A-G*(b/2)+rot(G)*w;
 if(mode==1){
   I a=rt(norm(B-P)); if(a.r<S/256)return 1;
   a.l=max(a.l,S/256);
   U=(B+P)*(I(1)/2)+rot(B-P)*(rt(d2-sq(a)/4)/a);
 }
 I low[32]={sq(v),sq(u),sq(b),norm(B-P),norm(B-Q),norm(U),norm(Z),norm(U-Q),norm(Z-B),norm(U-(mode==0?P:A)),norm(U-Z)};
 if(bad(low,11,d2))return 1;
 if(depth<4)return 0;
 I mm=sq(p/(rt(1-d2/4)+rt(3*d2/4)));
 auto check=[&](auto &&rec,I t,int j)->bool{
    I k=1-sq(t)/2;
    if((2*d*k)<1)return false;
    V F=B*((d-k)/d)+rot(B)*(t*l(t)/d);
    I r=norm(F-Q);
    low[11]=r;low[12]=sq(1-d)+d*sq(t);
    int n=13;
    for(V X:{P,A,Z,U})low[n++]=norm(F-X);
    if(bad(low,n,d2))return false;
    if(d2<low[14]+b*mm&&(mode==1||d2<low[13]+rt(low[11])*mm))return false;
    if(j>=3||j==depth+2){
      V Y=(F+Q)*(I(1)/2)+rot(F-Q)*(rt(d2-low[11]/4)/rt(low[11]));
      for(V X:{B,P,W,A,Z,U})low[n++]=norm(Y-X);
      if(bad(low,n,d2))return false;
      if(j==depth+2 && depth>=8){
       I val[7];int num=0;
       for(;num<7;num++){
        int t=-1;
        for(int i=0;i<n;i++)if(!num||val[num-1]<low[i])if(t<0||low[i].r<low[t].r)t=i;
        if(t<0)return true;
        val[num]=low[t];
       }
       I r=rt(norm(Y));
       if(!r.l)return true;
       V e=Y*(1/r);
       int count=0;
       for(I a:val)for(I b:val){
         I z=(a-b+sq(r))/(2*r),x2=a-sq(z);
         if(x2.r<0)continue;
         for(int sign:{-1,1}){
          V H=e*z+rot(e)*(rt(x2)*sign);
          auto ok=[&](V T,bool high){
            I r1=norm(H-T);
            for(I v:val)if(!(r1<v)&&!(v<r1))return true;
            return high&&!(r1<d2)&&!(d2<r1);
          };
          if(!ok(U,false)||!ok(Z,false)||!ok(B,true)||!ok(P,true)||!ok(A,true)||!ok(F,true)||!ok(Q,true))continue;
          if(norm(H-H).r>=val[0].l||++count>=7)return true;
         }
       }
       return false;
      }
    }
    if(j==depth+2)return true;
    L m=(t.l+t.r)/2;
    return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(0,S),0)?0:2;
}
 I y=p/b;
 if(d<y)return 1;
 if(mode==2){
 I low[48]={sq(v),sq(u),sq(b),sq(y),norm(Z),sq(y)/4+sq((sq(y)/4-p/2)/(w+L2))};
 if(bad(low,6,d2))return 1;
 if(depth<3)return 0;
 auto check=[&](auto &&rec,I t,int j)->bool{
   I x=1-sq(t)/2,r=t*l(t);
   V T{sq(t)/2,r},H=G*x-rot(G)*r;
   if(H.y.r<0)return false;
   V B=A-H*b,E=T+H*y,U=T+H*(y/2)+rot(H)*((sq(y)/4-p/2)/(w+L2));
   int n=6;
   low[n++]=sq(t);
   for(V M:{T,B,E,U})for(V N:{W,Q,P,Z}){
    low[n++]=norm(M-N);
   }
   if(bad(low,n,d2))return false;
   if(j>=3){
    I i=rt(norm(B-P));
    if(i.r<S/256)return false;
    i.l=max(i.l,S/256);
    V X=(B+P)*(I(1)/2)+rot(B-P)*(rt(d2-sq(i)/4)/i);
    for(V M:{W,T,A,Q,E,U,Z})low[n++]=norm(M-X);
    if(bad(low,n,d2))return false;
   }
   if(j==depth+1)return true;
   L m=(t.l+t.r)/2;
   return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(S/256,S),0)?0:2;
}
 V E=G*y,T=A-G*b;
 I low[48]={sq(v),sq(u),sq(b),sq(y),norm(Z),norm(T-Z),norm(E-Z),norm(E-Q),norm(E-P),norm(T-Q),norm(T-P)};
 if(bad(low,11,d2))return 1;
 if(depth<3)return 0;
 auto check=[&](auto &&rec,I t,int j)->bool{
   V o=T-E,H=o*(t/2)+rot(o)*l(t);
   V B=T-H*t;
   int n=11;
   low[n++]=sq(t);
   low[n++]=norm(B-P);
   for(V N:{W,A,Q,Z})low[n++]=norm(B-N);
   if(bad(low,n,d2))return false;
   I k=(t+p/t)/2;if(k.l>S)return false;k.r=min(k.r,S);
   V F=B+H*k+rot(H)*rt(1-sq(k));
   low[n++]=norm(F-Q);
   for(V N:{W,P,A,E,Z})low[n++]=norm(F-N);
   if(bad(low,n,d2))return false;
   if(j>=3){
    I i=rt(low[12]),g=rt(low[17]);
    V X=(B+P)*(I(1)/2)+rot(B-P)*(rt(d2-sq(i)/4)/i);
    V Y=(F+Q)*(I(1)/2)+rot(F-Q)*(rt(d2-sq(g)/4)/g);
    for(V M:{W,T,A,Q,E,F,Z})low[n++]=norm(M-X);
    for(V M:{W,T,A,P,E,B,Z,X})low[n++]=norm(M-Y);
    if(bad(low,n,d2))return false;
   }
   if(j==depth+1)return true;
   L m=(t.l+t.r)/2;
   return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(S/256,S),0)?0:2;
}
constexpr int lim=17;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<8;mask++){
  auto b=box;
  for(int k=0;k<3;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){for(mode=0;mode<=3;mode++){
 fill(totals,totals+5,0);
 I a(S/256,S);run({a,a,a},0);
 printf("mode %d open %lld core %lld extra %lld\n",mode,totals[0],totals[1],totals[2]); assert(!totals[0]);
 }
}
