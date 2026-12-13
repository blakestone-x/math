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


using Box=array<I,3>;int mode;
int test(Box box,int depth){
 auto [a,b,c]=box;I p=a*b;
 if((mode==0?7<25*p:mode<3?1<6*p:21<100*p))return 1;
 I d=p/c;if(d< I(S/128,S/128)||1<d)return 1;
 d=I(max(S/128,d.l),min(S,d.r));
 I L=l(a-b),h=p/(rt(I(3*S/4,3*S/4)+p)+l(1));
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L};
 V X{a/2,-l(a)};
 V v=(F*((c+d)/2)-rot(F)*l(c-d))*(I(1)/(1+p));
 V K=F-v*c,R=v*d;
 V W=F-v*(c/2)-rot(v)*l(c);
 Test t;int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(c));add(sq(d));
 I u=(2*a-b)/(4*(L+l(a))),w=(2*c-d)/(4*(l(c-d)+l(c)));
 add(sq(b)*(I(S/4,S/4)+sq(u)));
 add(1-p+2*a*c*v.x);add(sq(b)+sq(c)-2*b*c*v.x);add(1-p+2*b*d*v.x);add(sq(a)+sq(d)-2*a*d*v.x);
 add(sq(b)*(I(S/4,S/4)+sq(u))+sq(c)+b*c*(-v.x+2*u*v.y));add(1+sq(d)-d*(a*v.x-2*l(a)*v.y));
 if(mode==0){add(sq(d)*(I(S/4,S/4)+sq(w)));add(norm(W-P));add(norm(W-Q));add(norm(X-W));}
 for(int i=0;i<n;i++)if(t.M[i]<sq(h))return 1;
 if(int r=filter(t,n))return r;
 if(mode>=3&&depth>=7){
   V E=mode==3?P:Q,G=mode==3?Q:P,C=mode==3?R:K,O=mode==3?K:R;
   I D=rt(1+p);
   auto rec=[&](auto&& self,I z,int dep)->bool{
     V A=E+(G-E)*(1-sq(z)/2)-rot(G-E)*(z*l(z));
     I y=rt(norm(A-C));
     if(y.r<S/128||y.l>S)return false;
     y=I(max(y.l,S/128),min(y.r,S));
     Test q=t;int r=n;
     q.M[r++]=sq(D*z);
     q.M[r++]=sq(y);
     for(V U:{B,F,X})q.M[r++]=norm(A-U);
     I opt=norm(A-O);
     if(1<opt)return false;if(opt<1)q.M[r++]=opt;
     if(filter(q,r))return false;
     V Y=(A+C)*I(S/2,S/2)-rot(C-A)*(l(y)/y);
     Y={cap(Y.x),cap(Y.y)};for(V U:{B,P,F,Q,X,O})q.M[r++]=norm(Y-U);
     for(int i=n;i<r;i++)if(q.M[i]<sq(h))return false;
     if(filter(q,r))return false;
     if(!dep){V hull[]={B,K,F,Q,R,A};return outside(q,r,X,Y,hull,6,&P);}
     auto w=(z.l+z.r)/2;
     return self(self,I(z.l,w),dep-1)||self(self,I(w,z.r),dep-1);
   };
   depth0=depth+3;
   if(!rec(rec,I(0,S),depth+1))return 4;
 }
 if(mode>0&&mode<3&&depth>=7){
  depth0=depth+3;
  V E=mode==1?R:Q,F1=mode==1?K:P;
  V G1=mode==1?Q:R,G2=mode==1?P:K;
  I D=rt(1+p);
  V v=(F1-E)*(I(1)/D);
  auto rec=[&](auto&& self,I z,int dep)->bool{
   V T=E+v*(1-sq(z)/2)+rot(v)*(z*l(z));
   Test q=t; int r=n;
   q.M[r++]=sq(p/(D+1))+D*sq(z);
   for(V U:{X,B,F,G1,G2})q.M[r++]=norm(T-U);
   for(int i=n;i<r;i++)if(q.M[i]<sq(h))return false;
   if(filter(q,r))return false;
   if(!dep){V hull[]={B,K,F,Q,R};return outside(q,r,X,T,hull,5,&P);}
   auto w=(z.l+z.r)/2;
   return self(self,I(z.l,w),dep-1)||self(self,I(w,z.r),dep-1);
  };
  if(!rec(rec,I(-S,S),depth+1))return 4;
 }
 if(mode==0&&depth>=8){
  depth0=depth+5;
  V hull[]={B,K,F,Q,R};
  if(!outside(t,n,X,W,hull,5,&P))return 4;
 }
 return 0;
}
int main(){
 for(mode=0;mode<5;++mode){
  long long ct[5]{};I unit(S/128,S);
  run(Box{unit,unit,unit},0,17,test,ct);
  printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}
