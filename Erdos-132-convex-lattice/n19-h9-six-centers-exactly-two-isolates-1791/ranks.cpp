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
 assert(n>0&&n<=40);
 L upper=d2.r;
 L tiny=max(T,d2.l/16384);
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





int marked;
constexpr int lim=18;
int test(Box box,int depth){
 auto [u,y,b]=box;
 I p=u*y;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<b)return 1;
 I z=p/b;
 I h=(u+y)/2,k=(b+z)/2;
 if(h.l>S||k.l>S)return 1;
 h.r=min(h.r,S);k.r=min(k.r,S);
 I L1=rt(1-sq(h)),L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2},F{1,0},E=F-D*u,Q=F-G*b;
 I iq=rt(1-sq(u)/4),ib=rt(d2-sq(b)/4);
 I g=(-p/2-sq(y)/4)/(L1+iq),w=(p/2-sq(z)/4)/(L2+ib);
 V B=D*(y/2)+rot(D)*g;
 V H=G*(z/2)-rot(G)*w;
 I C=h*k-L1*L2;
 I low[40]={sq(u),sq(b),sq(y)/4+sq(g),sq(z)/4+sq(w),norm(B-H),norm(E-H),norm(Q-B),sq(u)+sq(b)-2*u*b*C};
 if(bad(low,8,d2))return 1;
 if(depth<3)return 0;
 auto side=[&](auto&& rec,I t,int step)->bool{
 V P=marked?G*z:Q*((d-1+sq(t)/2)/d)+rot(Q)*(t*l(t)/d);
 if(P.y.r<0)return false;
 low[8]=marked?sq(z):sq(d-1)+d*sq(t);low[9]=norm(P-E);low[10]=norm(P-H);low[11]=norm(P-B);
 int a1=12;if(!marked)low[a1++]=norm(P-F);
 if(bad(low,a1,d2))return false;
 if(!marked&&step<depth+1){
  L s=(t.l+t.r)/2;return rec(rec,I(t.l,s),step+1)||rec(rec,I(s,t.r),step+1);
 }
 for(int mode=2;mode<4;mode++){
   V C[]={P,E,Q,B};
   V M=C[mode],N=C[mode^2];
   int sign=mode==2?-1:1;
   auto arc=[&](auto&& pass,I r,int dep)->bool{
     V A=M+((N-M)*(1-sq(r)/2)+rot(N-M)*(sign*r*l(r)))*d;
     if(A.y.r<0)return false;
     int n=a1;
     low[n++]=sq(1-d)+d*sq(r);low[n++]=norm(A-C[mode^3]);
     I a=norm(A-C[mode^1]);
     if(d2<a)return false; if(a<d2)low[n++]=a;
     for(V T:{F,H,V{0,0}})low[n++]=norm(A-T);
     if(bad(low,n,d2))return false;
     if(!dep){
       auto fin=[&](auto&& walk,I s,int level)->bool{
         V T=A+((M-A)*(1-sq(s)/2)+rot(M-A)*(sign*s*l(s)))*(1/d);
         int l0=n;
         low[l0++]=sq(1-d)+d*sq(s);
         for(V Y:{H,F,V{0,0},C[mode^1]})low[l0++]=norm(T-Y);
         for(I v:{norm(T-P),norm(T-E)}){
           if(d2<v)return false;
           if(v<d2)low[l0++]=v;
         }
         if(norm(T-E)<d2&&a<d2)return false;
         if(!marked&&norm(T-P)<d2)return false;
         if(bad(low,l0,d2))return false;
         if(!level){
           I h=norm(T-Q);if(h.r<S/65536)return false;h.l=max(h.l,S/65536);
           V v=rot(T-Q)*(1/rt(h));
           auto clip=[](I x){return I(max(-S,min(S,x.l)),max(-S,min(S,x.r)));};
           v.x=clip(v.x);v.y=clip(v.y);
           V Z=(T+Q)*(I(1)/2)-v*rt(d2-h/4);
           for(V Y:{H,F,V{0,0},A,P,E,B})low[l0++]=norm(Z-Y);
           return !bad(low,l0,d2);
         }
         L j=(s.l+s.r)/2;
         return walk(walk,I(s.l,j),level-1)||walk(walk,I(j,s.r),level-1);
       };
       return fin(fin,I(0,S),depth+1);
     }
     L j=(r.l+r.r)/2;
     return pass(pass,I(r.l,j),dep-1)||pass(pass,I(j,r.r),dep-1);
   };
   if(arc(arc,I(0,S),depth+1))return true;
 }
 return false;
 };
 return side(side,I(0,S),0)?0:3;
}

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

int main(){
 for(marked=1;marked>=0;marked--){
   fill(totals,totals+5,0);
   I a(S/256,S);run({a,I(0,2*S),a},0);
   printf("marked %d open %lld bounds %lld extra %lld\n",marked,totals[0],totals[1],totals[3]); fflush(stdout);assert(!totals[0]);
 }
}