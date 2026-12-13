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
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 bool check(int n){
  unsigned long long bits=0;
  for(int i=0;i<n;i++){
   unsigned long long g=graph[i];
   for(int j=0;j<n;j++)if(M[j]<M[i])g|=(1ull<<j);
   graph[i]=g;
   bits|=g;
  }
  // At least one edge already. Six more give eight ordered lengths.
  for(int k=0;k<6;k++){
   unsigned long long mask=0;
   while(bits){
    int i=__builtin_ctzll(bits);
    mask|=graph[i];bits&=bits-1;
   }
   if(!mask)return false;
   bits=mask;
  }
  return bits;
 }
};

int filter(Test &q,int N0){
 I *m=q.M;
 for(int i=0;i<N0;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(N0))return 2;
 int l[N]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<N0;i++)for(int j=0;j<N0;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 3;}
  }
  if(!progress)break;
 }

 return 0;
}
template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}

int depth0;
bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r==q.M[b].r?a<b:q.M[a].r<q.M[b].r;});
 I lows[7];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<6||lows[0].l<=0)return true;
 if(k==6){ if(depth0<13)return true;
  lows[6]=1; int n=1; V cells[9]; // All three missing: allow the circumcenter.
  V A[]={X,Y,*Z};
  for(int i=0;i<3;i++){
   V P=A[i],Q=A[(i+1)%3],R=A[(i+2)%3];
   I t=norm(Q-P),d=rt(t);
   if(d.l<S/256)return true;
   V dir=(Q-P)*(I(1)/d);
   auto test=[&](V W,int mask){
    W={cap(W.x),cap(W.y)};
    L lo=S/16384,hi=S;
    auto check=[&](I r,bool high,bool miss){
     if(!miss){
      if(high&&!(r<1||1<r))return;
      for(int j=0;j<6;j++)if(!(r<lows[j]||lows[j]<r))return;
     }
     lo=max(lo,r.l);hi=min(hi,r.r);
    };
    check(norm(W-P),i==2,mask&1);check(norm(W-Q),i==1,mask&2);
    check(norm(W-R),i==0,mask&4);
    for(int j=0;j<nH;j++)check(norm(W-hulls[j]),true,false);
    if(lo<=hi&&n<8){
     for(int i=1;i<n;i++){
      auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
      V m{join(cells[i].x,W.x),join(cells[i].y,W.y)};
      if(sq(I(0,m.x.r-m.x.l))+sq(I(0,m.y.r-m.y.l))<I(S/16384,S/16384)){cells[i]=m;return;}
     }
     cells[n++]=W;
    }
   };
   for(int a=0;a<7;a++){
    I x=dot(R-(P+Q)*I(S/2,S/2),dir),z=lows[a]-sq(x);
    if(z.r>=0)for(int sig:{-1,1})test(R-dir*x+rot(dir)*(sig*rt(z)),3);
    for(int b=0;b<7;b++){
     I h=(t+lows[a]-lows[b])/(2*d),r=lows[a]-sq(h);
     if(r.r>=0)for(int sig:{-1,1})test(P+dir*h+rot(dir)*(sig*rt(r)),i?4:0);
    }
    
   }
  }
  return n>=8;
 }
 auto viable=[&](I a,bool high){
    for(I x:lows)if(!(a<x||x<a))return true;
    return high&&!(a<1||1<a);
 };
 int n=0;
 I base=rt(norm(Y-X));
 if(base.l<S/256)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(Y-X))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(Y-X)*(I(1)/base);V W=X+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};
       bool ok=true;
       if(!viable(norm(W-*Z),true))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i]),true))ok=false;
       if(!ok)continue;
       if(++n>=8)return true;
    }
 }
 return false;
}


I l(I x){return rt(1-sq(x)/4);}


namespace wing {
using Box=array<I,3>;int mode;
int test(Box box,int depth){
 auto [a,b,u]=box;I p=a*b;
 if(mode==0?21<100*p:7<25*p)return 1;
 I L=l(a-b),h=p/(rt(I(3*S/4,3*S/4)+p)+l(1));
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L};
 V X{a/2,-l(a)};
 I D=rt(1+p);
 V K=mode?Q*I(S/2,S/2)+rot(Q)*l(1):(F*(1-sq(u)/2)+rot(F)*(u*l(u)))*(I(1)/D);
 I c=mode?rt(norm(K-F)):rt(sq(p/(D+1))+D*sq(u));if(c< I(S/128,S/128)||1<c)return 1;
 c=I(max(S/128,c.l),min(S,c.r));
 V W=(F+K)*I(S/2,S/2)-rot(F-K)*(l(c)/c);W={cap(W.x),cap(W.y)};
 Test t;int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(c));
 I j=(2*a-b)/(4*(L+l(a)));
 add(sq(b)*(I(S/4,S/4)+sq(j)));
 add(norm(P-K));add(norm(X-K));
 I x=norm(K-Q);
 if(mode==0)add(x);else if(x<1||1<x)return 1;
 for(V U:{B,P,Q,X})add(norm(W-U));
 for(int i=0;i<n;i++)if(t.M[i]<sq(h))return 1;
 if(int r=filter(t,n))return r;
 if(depth>=7){
  depth0=depth+3;
  auto rec=[&](auto&& self,I z,int dep)->bool{
   V R=K-(K*(1-sq(z)/2)+rot(K)*(z*l(z)))*D;
   Test q=t;int r=n;
   q.M[r++]=sq(p/(D+1))+D*sq(z);
   I y=norm(R-P);q.M[r++]=y;
   for(V U:{X,W,F,Q})q.M[r++]=norm(R-U);
   for(int i=n;i<r;i++)if(q.M[i]<sq(h))return false;
   if(filter(q,r))return false;
   if(!dep){V hull[]={B,K,F,Q,R};return outside(q,r,X,W,hull,5,&P);}
   auto w=(z.l+z.r)/2;
   return self(self,I(z.l,w),dep-1)||self(self,I(w,z.r),dep-1);
  };
  if(!rec(rec,I(0,S),depth+2))return 4;
 }
 return 0;
}
int small(array<I,2> x,int d){return test({x[0],x[1],I(0)},d);}
void verify(){
 for(mode=0;mode<2;++mode){
  long long ct[5]{};I unit(S/128,S);
  if(!mode)run(Box{unit,unit,I(0,S)},0,14,test,ct);
  else run(array<I,2>{unit,unit},0,15,small,ct);
  printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}
}
namespace paired {
using Box=array<I,4>;
int test(Box box,int depth){
 auto [a,b,u,z]=box;I p=a*b;
 if(21<100*p)return 1;
 I L=l(a-b),h=p/(rt(I(3*S/4,3*S/4)+p)+l(1));
 V K{},F{a,0},R{(a+b)/2,-L},B{(a-b)/2,-L};
 I D=rt(1+p),dd=p/(D+1);
 I c=rt(sq(dd)+D*sq(u)),r=rt(sq(dd)+D*sq(z));
 if(c.r<S/128||1<c||r.r<S/128||1<r)return 1;
 c=I(max(S/128,c.l),min(S,c.r));r=I(max(S/128,r.l),min(S,r.r));
 V e=(B-F)*(I(1)/D);
 V delta=e*(dd+sq(u)/2)+rot(e)*(u*l(u));
 V Q=F+delta;
 V f=e*(1-sq(u)/2)-rot(e)*(u*l(u));
 V eps=f*(dd-D*sq(z)/2)-rot(f)*(D*z*l(z));
 V P=B+eps;
 V X=B+eps*I(S/2,S/2)-rot(eps)*(l(r)/r);
 V Y=F+delta*I(S/2,S/2)-rot(delta)*(l(c)/c);
 X={cap(X.x),cap(X.y)};Y={cap(Y.x),cap(Y.y)};
 if(dot(rot(K-B),eps)<0||dot(rot(R-F),delta)<0)return 1;
 Test t;int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(c));add(sq(r));
 add(1+2*dot(B,eps)+sq(r));
 add(1+p+2*dot(B-F,eps)+sq(r));
 add(sq(b)-2*b*eps.x+sq(r));
 add(sq(a)+2*a*delta.x+sq(c));
 add(1-2*dot(R-F,delta)+sq(c));
 for(V U:{K,F,Q,R})add(norm(U-X));
 for(V U:{B,K,P,R})add(norm(U-Y));
 add(norm(X-Y));
 for(int i=0;i<n;i++)if(t.M[i]<sq(h))return 1;
 if(int j=filter(t,n))return j;
 if(depth>=8){V hull[]={B,K,F,Q,R};depth0=depth+4;if(!outside(t,n,X,Y,hull,5,&P))return 4;}
 return 0;
}
void verify(){
 long long ct[5]{};I unit(S/128,S);
 run(Box{unit,unit,I(0,S),I(0,S)},0,14,test,ct);
 printf("mode 2: open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
}
}
int main(){wing::verify();paired::verify();}

