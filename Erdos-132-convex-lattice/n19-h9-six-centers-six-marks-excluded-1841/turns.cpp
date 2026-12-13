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
 for(int i=0;i<N0;i++)if(m[i].r<S/16384||I(1)<m[i])return 1;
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
 if(k<7||lows[0].l<=0)return true;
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
       if(Z&&!viable(norm(W-*Z),false))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=(Z?7:8))return true;
    }
 }
 return false;
}

I l(I x){return rt(1-sq(x)/4);}

namespace adjacent {
int mode;using Box=array<I,4>;
int test(Box box,int depth){
 auto [a,b,w,r]=box; I p=a*b;
 if(21<100*p)return 1;
 I L=l(a-b),D=rt(1+p),u=(2*a-b)/(4*(L+l(a)));
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-l(a)};
 I c=l(a)*l(w)-a*w/4,f=(l(a)*w+a*l(w))/2;
 V W=X+V{-c,f}*w,H{a/2+w*c,l(a)-w*f};
 V d=H*(-r/2)-rot(H)*l(r), K=P+d*r;
 I m=p/(rt(I(3)/4+p)+rt(I(3)/4));
 Test q; I *v=q.M;
 v[0]=sq(a);v[1]=sq(b);v[2]=sq(w);v[3]=sq(r);
 v[4]=sq(b)*(I(1)/4+sq(u));
 v[5]=v[4]+sq(w)+b*w*(c+2*u*f);
 v[6]=v[4]+sq(w)+b*w*(-c+2*u*f);
 v[7]=1-2*a*w*c;
 v[8]=1-2*r*w*(l(r)*l(w)-r*w/4);
 v[9]=sq(a)+sq(r)+2*a*r*d.x;
 v[10]=1+sq(r)+r*((a-b)*d.x+2*L*d.y);
 I z=1+p+sq(r)+r*((a+b)*d.x+2*L*d.y);
 if(mode&1){if(z<1||1<z)return 1;z=v[0];}
 v[11]=z;
 for(int i=0;i<12;i++)if(v[i]<sq(m))return 1;
 q.graph[1]|=1<<4;
 if(int e=filter(q,12))return e;
 if(depth>=7){
 auto ext=[&](auto&& recur,I z,int level)->bool{
   V base=W-K;
   V R=K+(base*(1-sq(z)/2)+rot(base)*(z*l(z)))*D;
   Test h=q; int k=12;
   h.M[k++]=norm(R-B);h.M[k++]=norm(R-F);h.M[k++]=norm(R-Q);h.M[k++]=norm(R-X);
   h.M[k++]=sq(p/(1+D))+D*sq(z);
   I x=norm(R-P);
   if(mode&2){if(x<1||1<x)return false;}
   else h.M[k++]=x;
   if(filter(h,k))return false;
   if(!level){
     V T[]={B,P,K,F,Q,R};
     if(mode)return outside(h,k,X,W,T,6,nullptr);
     I d=rt(norm(R-Q)); if(d.r<S/128||d.l>S)return false;
     d=I(max(d.l,S/128),min(d.r,S));
     V Z=(R+Q)*I(S/2,S/2)-rot(R-Q)*(l(d)/d);
     for(V V0:{B,P,K,F,X,W})h.M[k++]=norm(Z-V0);
     if(filter(h,k))return false;
     return outside(h,k,X,W,T,6,&Z);
    }
   auto mid=(z.l+z.r)/2;
   return recur(recur,I(z.l,mid),level-1)||recur(recur,I(mid,z.r),level-1);
 };
 if(!ext(ext,I(-S,S),depth+1))return 4;
 }
 return 0;
}
void verify(){
 for(mode=0;mode<3;mode++){
 long long ct[5]{};
 run(Box{I(S/128,S),I(S/128,S),I(S/128,S),I(S/128,S)},0,14,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}

}
namespace offset_pair {
int mode;using Box=array<I,4>;
V turn(V v,I q){return v*(1-sq(q)/2)+rot(v)*(q*l(q));}
int test(Box box,int depth){
 auto [a,b,u,w]=box; I p=a*b;
 if(172<1000*p)return 1;
 I L=l(a-b),D=rt(1+p),s=(2*a-b)/(4*(L+l(a)));
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-l(a)};
 V U=mode?F:B,H=mode?B:F;
 V T=U+turn(H-U,u)*(I(1)/D);
 V V0=T+turn(U-T,w)*D;
 V Y=mode?V0:T,A=mode?T:V0;
 I m=p/(rt(I(3)/4+p)+rt(I(3)/4));
 Test q; I *v=q.M;int n=0;
 v[n++]=sq(a);v[n++]=sq(b);v[n++]=sq(b)*(I(1)/4+sq(s));
 v[n++]=sq(p/(1+D))+D*sq(u); // TH
 v[n++]=sq(p/(1+D))+D*sq(w); // V0U
 v[n++]=norm(V0-H);
 for(V R:{P,Q,X}){v[n++]=norm(T-R);v[n++]=norm(V0-R);}
 I z=rt(mode?v[4]:v[3]);if(z.r<S/128||z.l>S)return 1;
 z=I(max(S/128,z.l),min(S,z.r));
 V d=mode?(T-F)*(D*sq(w)/2-p/(D+1))-rot(T-F)*(D*w*l(w)):(B-F)*((p/(D+1)+sq(u)/2)/D)+rot(F-B)*(u*l(u)/D);
 V Z=F+d*I(S/2,S/2)+rot(d)*(l(z)/z);
 Z={cap(Z.x),cap(Z.y)};
 for(V R:{B,P,Q,X,A})v[n++]=norm(Z-R);
 for(int i=0;i<n;i++)if(v[i]<sq(m))return 1;
 q.graph[1]|=1<<2;
 if(int e=filter(q,n))return e;
 if(depth>=8){
  auto ext=[&](auto&&self,I v,int level)->bool{
    V W=Y+turn(Z-Y,v);
    Test h=q;int k=n;
    h.M[k++]=sq(v);
    h.M[k++]=1-2*z*v*(l(z)*l(v)-z*v/4);
    for(V R:{B,P,Q,X,A})h.M[k++]=norm(W-R);
    if(filter(h,k))return false;
    if(!level){V T[]={B,P,Y,F,Q,A};return outside(h,k,X,Z,T,6,&W);}
    auto mid=(v.l+v.r)/2;
    return self(self,I(v.l,mid),level-1)||self(self,I(mid,v.r),level-1);
  };
  if(!ext(ext,I(S/128,S),depth))return 4;
 }
 return 0;
}
void verify(){
 for(mode=0;mode<2;mode++){
 long long ct[5]{};
 run(Box{I(S/128,S),I(S/128,S),I(0,S),I(0,S)},0,13,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode+3,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}

}
int main(){adjacent::verify();offset_pair::verify();}
