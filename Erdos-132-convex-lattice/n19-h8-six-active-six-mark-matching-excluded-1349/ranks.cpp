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
I clip(I x,L l,L r){return {max(x.l,l),min(x.r,r)};}
struct V{I x,y;};
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
constexpr int N=32;
static_assert(N<64);
struct Test{
 I M[N]{},m[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
 int l[N]{};
 bool check(int n){
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   if(M[i]<M[j])edge(i,j);
   if(M[j]<M[i])edge(j,i);
  }
  for(int r=0;r<8;r++){
   bool changed=false;
   for(int j=0;j<n;j++){
    auto bits=graph[j];while(bits){
     int i=__builtin_ctzll(bits);bits&=bits-1;
     int w=1;
     if(M[i].r>=0)while(w<7 && (LL(M[i].r)<<(2*w))<M[j].l)w++;
     if(l[j]<l[i]+w){l[j]=l[i]+w;changed=true;if(l[j]>=7)return true;}
    }
   }
   if(!changed)return false;
  }
  return false;
 }
};
using Box=array<I,4>;
I ell(I t){return rt(1-sq(t)/4);}
int test(Box box,int depth){
 auto [p,w,z,t0]=box;
 if(128*w<1||128*z<1)return 1;
 w=clip(w,S/128,S);z=clip(z,S/128,S);
 I D=rt(1+p),t=p/w,v=p/z;
 for(auto g:{t,v})if(g.l>2*S||g.r<S/128)return 1;
 t=clip(t,S/128,2*S);v=clip(v,S/128,2*S);
 auto M=[](I a,I r){return I(1)/4+sq((2*a-r)/(4*(ell(a)+ell(a-r))));};
 I y=t*rt(M(w,t)),c=v*rt(M(z,v));
 if(I(1)<y||I(1)<c)return 1;
 y=clip(y,0,S);c=clip(c,0,S);
 I fh=z*ell(w)+w*ell(z),bc=y*ell(c)+c*ell(y);
 if(I(1)<fh||I(1)<bc)return 1;
 V U{0,0},V0{1,0},W0{y/2,ell(y)},C0{-c/2,ell(c)},F0{w/2,ell(w)},H0{z/2,-ell(z)};
 V B=V0-W0*y,C=V0+C0*c,F=F0*w,H=H0*z;
 Test T;I *m=T.M;int i=0;
 auto bad=[&](I x){return I(1)<x||16384*x<1;};
 for(auto len:{sq(w),sq(z),sq(bc),sq(y),sq(c)}){
   m[i]=len;if(bad(m[i]))return 1;i++;
 }
 {if(bad(sq(fh)))return 1;m[i++]=sq(fh);}
 I nbh=2*(y/v)*(ell(y)*ell(z)-y*z/4),ncf=2*(c/t)*(ell(c)*ell(w)-c*w/4);
 I bh=1-p*nbh,fc=1-p*ncf;
 if(bad(bh)||bad(fc))return 1;
 T.compare(i,i+1,ncf-nbh);m[i++]=bh;m[i++]=fc;
 auto make=[](V A,V B,I k,I r,int sg){
  V E=(B-A)*(I(1)/k);
  E={I(max(-S,min(S,E.x.l)),max(-S,min(S,E.x.r))),I(max(-S,min(S,E.y.l)),max(-S,min(S,E.y.r)))};
  return A+E*((k+r)/2)+rot(E)*(sg*ell(k-r)); // radius sqrt(1+k*r) at A
 };
 I g=clip(rt(fc),S/128,S);
 V P=(F+C)*(I(1)/2)-rot(C-F)*(ell(g)/g);
 if(P.x.l>S||P.y.l>0||P.x.r<0||P.y.r< -S)return 1;P={clip(P.x,0,S),clip(P.y,-S,0)};
 I hp=norm(P-H);
 for(auto len:{norm(P),norm(P-V0),norm(P-B),hp}){
  if(bad(len))return 1;m[i++]=len;
 }
 if(T.check(i))return 2;
 I h=clip(rt(bh),S/128,S);
 V Q=make(H,B,h,0,1);
 if(Q.x.l>S||Q.y.l>S||Q.x.r<0||Q.y.r<0)return 1;Q={clip(Q.x,0,S),clip(Q.y,0,S)};
 I pq=norm(P-Q);if(pq<1+p||1+p<pq)return 1;
 for(auto len:{norm(Q),norm(Q-V0),norm(Q-C),norm(Q-F)}){
  if(bad(len))return 1;m[i++]=len;
 }
 if(T.check(i))return 2;
 I bp=norm(B-P),fq=norm(F-Q),cq=norm(C-Q);
 {
  I d=hp*cq;if(d<sq(p)||sq(p)<d)return 1;
 }
 {
  I d=bp*fq;if(d<sq(p)||sq(p)<d)return 1;
 }
 if(depth>4)return 0;
 auto charge=[&](V A,V O,array<V,6> others,int limit){
  V R=(O-A)*(I(1)/D);int count=0;
  auto dfs=[&](auto &self,I tau,int k)->void{
    V X=A+R*(1-sq(tau)/2)+rot(R)*(tau*ell(tau));
    Test T2=T;int l=i;
    I h=sq(D-1)+D*sq(tau);if(bad(h))return;
    T2.M[l++]=h;
    for(auto Z:others){
      I L=norm(X-Z);
      if(bad(L))return;
      if(L<1)T2.M[l++]=L;
    }
    if(T2.check(l))return;
    if(!k){count++;return;}
    L mid=(tau.l+tau.r)/2;
    self(self,I(tau.l,mid),k-1);
    if(count<limit)self(self,I(mid,tau.r),k-1);
  };
  dfs(dfs,I(-S,S),9);
  return count;
 };
 int need=11;
 need-=charge(B,F,{V0,P,Q,C,U,H},need);if(need<=0)return 0;
 need-=charge(F,B,{V0,P,Q,C,U,H},need);if(need<=0)return 0;
 need-=charge(C,H,{V0,P,Q,B,U,F},need);if(need<=0)return 0;
 need-=charge(H,C,{V0,P,Q,B,U,F},need);if(need<=0)return 0;
 need-=charge(P,Q,{V0,H,F,B,U,C},need);if(need<=0)return 0;
 need-=charge(Q,P,{V0,H,F,B,U,C},need);if(need<=0)return 0;
 return 2;
}
long long ct[3]{};
void run(Box box,int j,int depth){
 int r=test(box,depth);
 if(r||depth==0){ct[r]++;return;}
 const int dims=3;
 for(int mask=0;mask<(1<<dims);mask++){
  auto b=box;
  for(int k=0;k<dims;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("chart, open, bounds, other, leaves");
 for(int j:{5}){
  fill(begin(ct),end(ct),0);
  run({I(0,j==7?2*S:S),I(0,S),I(0,S),I(0,S)},j,19);
  printf("%d %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[0]+ct[1]+ct[2]);
  assert(ct[0]==0);
 }
}

