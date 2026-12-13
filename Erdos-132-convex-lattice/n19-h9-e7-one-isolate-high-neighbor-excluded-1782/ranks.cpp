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



int mode,marked;
int test(Box box,int depth){
 auto [u,y,b]=box;
 I p=u*y;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<b)return 1;
 I z=mode==2?I(0):p/b, x=mode==1?I(0):y;
 I h=(u+x)/2,k=(b+z)/2;
 if(h.l>S||k.l>S)return 1;
 h.r=min(h.r,S);k.r=min(k.r,S);
 I L1=rt(1-sq(h)),L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2},A{1,0},Q=A-D*u,B=A-G*b;
 I iq=rt(d2-sq(u)/4),ib=rt(d2-sq(b)/4);
 V U=D*(x/2)+rot(D)*((p-(mode==1?I(0):p/2+sq(x)/4))/(L1+iq));
 V Z=G*(z/2)-rot(G)*((p-(mode==2?I(0):p/2+sq(z)/4))/(L2+ib));
 if(d2<norm(B-Q))return 1;
 I low[40]={sq(u),sq(b),norm(U),norm(Z),norm(U-Z),norm(U-B),norm(Z-Q)};
 int a0=7;if(norm(B-Q)<d2)low[a0++]=norm(B-Q);
 if(bad(low,a0,d2))return 1;
 if(depth<4)return 0;
 auto side=[&](auto&& rec,I t,int step)->bool{
 I dq=mode==1?I(1):d;
 V P=Q*((dq-1+sq(t)/2)/dq)-rot(Q)*(t*l(t)/dq);
 if(marked){
   P=D*y;
   if(mode==1){
     I j=(u-y)/2,r=rt(d2-sq(j));
     P=D*(y/2)+rot(D)*((p/2+sq(y)/4)/(L1+r));
   }
 }
 if(P.y.l>0)return false;
 low[7]=marked?norm(P):sq(dq-1)+dq*sq(t);low[8]=norm(P-U);low[9]=norm(P-Z);low[10]=norm(P-B);
 int a1=11;if(!marked)low[a1++]=norm(P-A);if(norm(B-Q)<d2)low[a1++]=norm(B-Q);
 if(bad(low,a1,d2))return false;
 if(!marked&&step<depth+1){
  L s=(t.l+t.r)/2;return rec(rec,I(t.l,s),step+1)||rec(rec,I(s,t.r),step+1);
 }
 I d0=mode==2?I(1):d;
 auto ext=[&](auto&& walk,I r,int dep)->bool{
  V E=B*((d0-1+sq(r)/2)/d0)+rot(B)*(r*l(r)/d0);
  if(E.y.r<0||d2<norm(A-E)||d2<norm(E-P))return false;
  low[11]=sq(1-d0)+d0*sq(r);low[12]=norm(E-Z);low[13]=norm(E-U);low[14]=norm(E-Q);
  int a2=15;if(!marked)low[a2++]=norm(P-A);
  for(I h:{norm(B-Q),norm(A-E),norm(P-E)})if(h<d2)low[a2++]=h;
  if(bad(low,a2,d2))return false;
  if(dep==depth+1){
   if(depth<8)return true;
   for(int variant=0;variant<4;variant++){
     V O[]={B,P,Q,E},K[]={E,Q,P,B};
     V a=O[variant],b=K[variant],c=K[variant^1],f=O[variant^1];int sign=(variant==0||variant==3)?-1:1;
     auto tri=[&](auto&& sub,I t,int level)->bool{
       V X=b+(a-b)*(sq(t)/2)+rot(b-a)*(sign*t*l(t));
       int n=a2;low[n++]=sq(t);
       for(V T:{U,Z,A,c})low[n++]=norm(X-T);
       I g=norm(X-f);
       if(d2<g)return false;
       if(g<d2)low[n++]=g;
       if(bad(low,n,d2))return false;
       if(!level)return true;
       L j=(t.l+t.r)/2;
       return sub(sub,I(t.l,j),level-1)||sub(sub,I(j,t.r),level-1);
     };
     if(tri(tri,I(S/256,S),depth+1))return true;
   }
   return false;
  }
  L j=(r.l+r.r)/2;
  return walk(walk,I(r.l,j),dep+1)||walk(walk,I(j,r.r),dep+1);
 };
 return ext(ext,I(0,S),0);
 };
 return side(side,I(0,S),0)?0:3;
}
constexpr int lim=16;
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
 for(marked=0;marked<2;marked++)for(mode=0;mode<3;mode++){
   fill(totals,totals+5,0);
   I a(S/256,S);run({a,I(0,2*S),a},0);
   printf("marked %d mode %d open %lld bounds %lld extra %lld\n",marked,mode,totals[0],totals[1],totals[3]); fflush(stdout);assert(!totals[0]);
 }
}
