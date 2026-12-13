#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
#ifdef NDEBUG
#error Run with assertions enabled
#endif
// Integer intervals, chain filter and circle cells adapted from public 1832.
// One selected full jump with a marked terminal three-edge path.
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

int depth0;I D2;
bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r==q.M[b].r?a<b:q.M[a].r<q.M[b].r;});
 I known[9];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(known[k-1]<q.M[t])) continue;
    if(k==7)return false;
    known[k++]=q.M[t];
 }
 if(k<6||known[0].l<=0)return true;
 if(k==6){ if(depth0<10)return true;known[6]=1;known[7]=D2;
  int n=1; V cells[12]; // All three missing: allow the circumcenter.
  V A[]={X,Y,*Z};
  for(int i=0;i<3;i++){
   V P=A[i],Q=A[(i+1)%3],R=A[(i+2)%3];
   I t=norm(Q-P),d=rt(t);
   if(d.l<S/256)return true;
   V dir=(Q-P)*(I(1)/d);
   auto test=[&](V W,int mask){
    W={cap(W.x),cap(W.y)};
    L lo=S/16384,hi=S;
    auto check=[&](I r,bool miss){
     if(!miss){
      for(int j=0;j<8;j++)if(!(r<known[j]||known[j]<r))return;
     }
     lo=max(lo,r.l);hi=min(hi,r.r);
    };
    check(norm(W-P),mask&1);check(norm(W-Q),mask&2);
    check(norm(W-R),mask&4);
    for(int j=0;j<nH;j++)check(norm(W-hulls[j]),false);
    if(lo<=hi&&n<12){
     for(int i=1;i<n;i++){
      auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
      V m{join(cells[i].x,W.x),join(cells[i].y,W.y)};
      if(sq(I(0,m.x.r-m.x.l))+sq(I(0,m.y.r-m.y.l))<I(S/16384,S/16384)){cells[i]=m;return;}
     }
     cells[n++]=W;
    }
   };
   for(int a=0;a<8;a++){
    I x=dot(R-(P+Q)*I(S/2,S/2),dir),z=known[a]-sq(x);
    if(z.r>=0)for(int sig:{-1,1})test(R-dir*x+rot(dir)*(sig*rt(z)),3);
    for(int b=0;b<8;b++){
     I h=(t+known[a]-known[b])/(2*d),r=known[a]-sq(h);
     if(r.r>=0)for(int sig:{-1,1})test(P+dir*h+rot(dir)*(sig*rt(r)),i?4:0);
    }

   }
  }
  return n>=12;
 }
 known[7]=1;known[8]=D2;
 auto viable=[&](I a){
    for(I x:known)if(!(a<x||x<a))return true;
    return false;
 };
 int n=0;
 I base=rt(norm(Y-X));
 if(base.l<S/256)return true;
 for(int j=0;j<9;j++)for(int k=0;k<9;k++){
    I r=known[j],t=known[k];
    I h=(r-t+norm(Y-X))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(Y-X)*(I(1)/base);V W=X+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};
       bool ok=true;
       if(!viable(norm(W-*Z)))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i])))ok=false;
       if(!ok)continue;
       if(++n>=12)return true;
    }
 }
 return false;
}


using Box=array<I,3>;
constexpr int capD=20;
I F(I x){return rt(1-sq(x)/4);}

int mode;
long long shown;
int test(Box b,int depth){
 depth0=depth;
 auto [x,y,z]=b;
 D2=1+x*y;
 if(I(2)<D2)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,mode?h-g:f};
 I k=z/(2*D2),s=F(z/d)/d;
 V dir{a*k-h*s,h*k+a*s};
 V offset=dir*z;
 V Z=W+offset;
 I q0=(sq(z)-x*y)/(2*z);
 if(q0<(-1)||1<q0)return 1;
 q0=I(max(-S,q0.l),min(S,q0.r));
 V T=W+dir*q0-rot(dir)*rt(1-sq(q0));
 Test q;I *v=q.M;
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(z);
 v[3]=mode?(sq(x)/4+sq(h-g)):(sq(y)/4+sq(h-f));
 v[4]=norm(X-Z);v[5]=norm(X-T);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=norm(T-N);
 v[9]=norm(T-S0);
 v[10]=norm(T-R);
 if(depth<0){
    V cycle[]={W,N,T,R,S0,Z};
    auto cross=[](V a,V b){return a.x*b.y-a.y*b.x;};
    for(int i=0;i<6;i++)for(int j=0;j<6;j++){
        int k=(i+1)%6;
        if(j!=i&&j!=k)assert(I(0)<cross(cycle[k]-cycle[i],cycle[j]-cycle[i]));
    }
    for(int i=0;i<11;i++)assert(16384*v[i].l>S && v[i].r<S);
    auto covers=[](I p,I t){assert(!(p<t||t<p));};
    for(V d:{R-W,S0-N,Z-R,T-Z})covers(norm(d),D2);
    for(V d:{S0-W,R-N,T-W,X-(mode?R:W),X-(mode?S0:N)})covers(norm(d),1);
    return filter(q,11);
 }
 if(int r=filter(q,11))return r;
 if(depth>=8){
    V hulls[]={W,N,R,S0};
    if(!outside(q,11,X,T,hulls,4,&Z))return 4;
 }
 if(depth==capD&&++shown<=5)printf("%.7f %.7f %.7f\n",double(x.l)/S,double(y.l)/S,double(z.l)/S);
 return 0;
}
int main(){
 for(mode=0;mode<=1;mode++){
 long long ct[5]{};
 I half(S/2,S/2);assert(test({half,half,half},-1)==2);
 printf("mode %d control: convex, measured ranks checked, eight-low chain\n",mode);
 shown=0;I arg(S/128,S);
 run(Box{arg,arg,arg},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(!ct[0]);fflush(stdout);
 }
}
