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
constexpr int N=44;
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
struct Piece{V e,x;I m;};
Piece piece(I a,I ub,I D,int sg){
 I H=(a+ub)/(2*D),k=ell(a-ub)/D,r=(2*a-ub)/(4*(ell(a)+ell(a-ub)));
 V e={H,k*sg},f={k,-sg*H};
 return {e,e*(I(1)/2)+f*r,I(1)/4+sq(r)};
}
int test(Box box,int chart,int depth){
 auto [a,b,c,scratch]=box;
 if(128*a<1||128*b<1||128*c<1)return 1;
 a=clip(a,S/128,S);b=clip(b,S/128,S);c=clip(c,S/128,S);
 I p=a*c,z=p/b,D=rt(1+p);
 if(z.l>S||128*z<1)return 1;
 z=clip(z,S/128,S);
 V P{0,0},Q{D,0};
 auto [e,F0,mf]=piece(a,c,D,1);
 auto [ee,B0,mb]=piece(c,a,D,1);
 auto [h,C0,mc]=piece(b,z,D,-1);
 auto [hh,H0,mh]=piece(z,b,D,-1);
 V B=e*a,F=Q-e*c,H=h*b,C=Q-h*z;
 Test T;I *m=T.M;int i=0;
 auto bad=[&](I x){return I(1)<x||16384*x<1;};
 I bh=norm(B-H),fc=norm(F-C);
 I nbc,nfh;
 // BC=Q-ae-zh, |Q-ae|=|Q-zh|=1. Thus BC^2=1-p+2az(e·h).
 nbc=1-2*(z/c)*dot(e,h);nfh=1-2*(c/z)*dot(e,h);
 I bc=1-p*nbc,fh=1-p*nfh;
 T.compare(0,1,nfh-nbc);
 for(auto len:{bc,fh,sq(a),sq(b),sq(c),sq(z),bh,fc}){
   m[i]=len;if(bad(m[i]))return 1;i++;
 }
 if(T.check(i))return 2;
 array<V,4> X{Q-F0*c,B0*a,Q-C0*z,H0*b};
 array<I,4> ds{sq(c)*mf,sq(a)*mb,sq(z)*mc,sq(b)*mh};
 array<array<V,3>,4> other{{{F,H,C},{B,H,C},{C,B,F},{H,B,F}}};
 auto add=[&](Test &T,int &i,int j){
  I d=ds[j];if(bad(d))return false;T.M[i++]=d;
  for(auto V:other[j]){
   I l=norm(X[j]-V);if(bad(l))return false;
   T.M[i++]=l;
  }
  return !T.check(i);
 };
  auto allow=[&](Test T,int i,V U,V V0,initializer_list<V> anchors){
if((chart==4&&depth>9)||(chart==23&&depth>5))return true;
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
    for(V J:anchors){
      I f=norm(X-J);if(bad(f))return;T2.M[l++]=f;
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
 int need=chart==4?10:9;
 need-=charge(B,F,{V0,P,Q,C,U,H},need);if(need<=0)return true;
 need-=charge(F,B,{V0,P,Q,C,U,H},need);if(need<=0)return true;
 need-=charge(C,H,{V0,P,Q,B,U,F},need);if(need<=0)return true;
 need-=charge(H,C,{V0,P,Q,B,U,F},need);if(need<=0)return true;
 need-=charge(P,Q,{V0,H,F,B,U,C},need);if(need<=0)return true;
 need-=charge(Q,P,{V0,H,F,B,U,C},need);if(need<=0)return true;
 return false;
 };
 if(chart==4){
 I f0=clip(rt(fh),S/128,S);
 // counterclockwise B,P,H,U,F,Q,C,V; V lies to left of directed HF
 V V0=(H+F)*(I(1)/2)+rot(F-H)*(ell(f0)/f0);
 if(V0.x.l>S||V0.x.r<0||V0.y.l>S||V0.y.r<0)return 1;
 V0={clip(V0.x,0,S),clip(V0.y,0,S)};
 I bv=norm(B-V0);
 for(auto len:{bv,norm(P-V0),norm(Q-V0),norm(C-V0)}){
   if(bad(len))return 1;m[i++]=len;
 }
 if(T.check(i))return 2;
 I b0=clip(rt(bv),S/128,S);
 V U=(V0+B)*(I(1)/2)+rot(B-V0)*(ell(b0)/b0);
 if(U.x.l>S||U.x.r<0||U.y.l>0||U.y.r< -S)return 1;
 U={clip(U.x,0,S),clip(U.y,-S,0)};
 for(auto len:{norm(P-U),norm(H-U),norm(F-U),norm(Q-U),norm(C-U)}){
   if(bad(len))return 1;m[i++]=len;
 }
 if(T.check(i))return 2;
 for(int k=0;k<4;k++){
  Test T1=T;int i1=i;
  if(!add(T1,i1,k))continue;
  I u=norm(U-X[k]),v=norm(V0-X[k]);if(bad(u)||bad(v))continue;
  T1.M[i1++]=u;T1.M[i1++]=v;
  if(!T1.check(i1)&&allow(T1,i1,U,V0,{X[k]}))return 0;
 }
 return 2;
}
 auto fits=[&](Test T,int i,int k,int l){
  if(depth>9)return true;
  V R=(F-B)*(I(1)/D);
  auto search=[&](auto &self,I tau,int iter)->bool{
    V U=B+R*(1-sq(tau)/2)+rot(R)*(tau*ell(tau));
    Test T2=T;int n=i;
    I uf=sq(D-1)+D*sq(tau),uh=norm(U-H);
    for(auto L:{uf,uh,norm(U-P),norm(U-Q),norm(U-C),norm(U-X[k]),norm(U-X[l])}){
      if(bad(L))return false;T2.M[n++]=L;
    }
    if(T2.check(n))return false;
    if(!iter){
      for(int s:{-1,1}){
       I m=clip(rt(s<0?uh:uf),S/128,S);V S0=s<0?H:F;
       V Z=(U+S0)*(I(1)/2)+rot(U-S0)*(-s*ell(m)/m);
       Test T3=T2;int n0=n;
       for(auto L:{norm(Z-B),norm(Z-P),norm(Z-Q),norm(Z-C),norm(Z-(s<0?F:H)),norm(Z-X[k]),norm(Z-X[l])}){
        if(bad(L))break;T3.M[n0++]=L;
       }
       if(n0==n+7&&!T3.check(n0)&&allow(T3,n0,U,Z,{X[k],X[l]}))return true;
      }
      return false;
    }
    L mid=(tau.l+tau.r)/2;
    return self(self,I(tau.l,mid),iter-1)||self(self,I(mid,tau.r),iter-1);
  };
  return search(search,I(-S,S),12);
 };
 for(int k=0;k<4;k++){
  Test T1=T;int i1=i;
  if(!add(T1,i1,k))continue;

  for(int l=k+1;l<4;l++){
   Test T2=T1;int i2=i1;
   I L=norm(X[k]-X[l]);if(bad(L))continue;T2.M[i2++]=L;
   if(add(T2,i2,l)&&fits(T2,i2,k,l))return 0;
  }
 }
 return 2;
}
long long ct[3]{};
void run(Box box,int j,int depth){
 int r=test(box,j,depth);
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
 for(int j:{4,23}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S)},j,j==4?23:20);
  printf("%d %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[0]+ct[1]+ct[2]);
  fflush(stdout);assert(ct[0]==0);
 }
}

