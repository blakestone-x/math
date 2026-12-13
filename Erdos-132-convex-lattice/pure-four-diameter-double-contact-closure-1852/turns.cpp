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

bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH){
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
 auto viable=[&](I a){
    for(I x:lows)if(!(a<x||x<a))return true;
    return !(a<1||1<a);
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
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i])))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=8)return true;
    }
 }
 return false;
}

I l(I x){return rt(1-sq(x)/4);}

int mode;using Box=array<I,4>;
V turn(V v,I q){return v*(1-sq(q)/2)+rot(v)*(q*l(q));}
int test(Box box,int depth){
 auto [a,b,u,w]=box; I p=a*b;
 if(172<1000*p)return 1;
 I L=l(a-b),D=rt(1+p),h=p/(D+1);
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L};
 V A=F*((h+sq(u)/2)/D)-rot(F)*(u*l(u)/D);
 V d=(A-F)*(D*sq(w)/2-h)-rot(A-F)*(D*w*l(w)),Y=F+d;
 I m=p/(rt(I(3)/4+p)+rt(I(3)/4));
 Test q; I *v=q.M;int n=0;
 v[n++]=sq(a);v[n++]=sq(b);
 v[n++]=sq(h)+D*sq(u);v[n++]=sq(h)+D*sq(w);
 v[n++]=norm(Y-B);
 for(V R:{P,Q}){v[n++]=norm(A-R);v[n++]=norm(Y-R);}
 I x=rt(v[2]),z=rt(v[3]);
 if(x.r<S/128||x.l>S||z.r<S/128||z.l>S)return 1;
 x=I(max(S/128,x.l),min(S,x.r));
 z=I(max(S/128,z.l),min(S,z.r));
 V X=A*I(S/2,S/2)+rot(A)*(l(x)/x);
 V Z=mode?V{a/2,-L+l(b)}:F+d*I(S/2,S/2)+rot(d)*(l(z)/z);
 X={cap(X.x),cap(X.y)};
 Z={cap(Z.x),cap(Z.y)};
 for(V R:{P,Y,F,Q})v[n++]=norm(X-R);
 for(V R:{B,P,mode?Y:Q,A,X})v[n++]=norm(Z-R);
 for(int i=0;i<n;i++)if(v[i]<sq(m))return 1;
 if(int e=filter(q,n))return e;
 if(depth>=8){
   V T[]={B,P,Y,F,Q,A};
   if(!mode){
     if(!outside(q,n,X,Z,T,6))return 4;
   }else{
     auto ext=[&](auto&&self,I t,int level)->bool{
       V W=A+turn(Y-A,t)*(I(1)/D);
       Test v0=q;int k=n;
       v0.M[k++]=sq(h)+D*sq(t);
       for(V R:{B,P,F,Q,X,Z})v0.M[k++]=norm(W-R);
       if(filter(v0,k))return false;
       if(!level)return outside(v0,k,X,Z,T,6);
       auto mid=(t.l+t.r)/2;
       return self(self,I(t.l,mid),level-1)||self(self,I(mid,t.r),level-1);
     };
     if(!ext(ext,I(0,S),depth))return 4;
   }
 }
 return 0;
}
int main(){
 for(mode=0;mode<2;mode++){
 long long ct[5]{};
 run(Box{I(S/128,S),I(S/128,S),I(0,S),I(0,S)},0,14,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}
