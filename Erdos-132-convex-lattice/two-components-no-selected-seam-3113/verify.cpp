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
// 3113. Paired cut arms next to a full double, with no minimum band.
// Based on 2400 Direct (8a35690df1f5c0a9b739195faa91324ded533f3b).
// Only the dyadic spatial cover is used; no rank-nine circle enumeration.
// Auxiliary contacts to X,Y (indices 4,5) must be low; no others restricted.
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
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I norm(V a){return sq(a.x)+sq(a.y);}

template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   assert((b[k].r-b[k].l)%2==0);
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}

I D2;
constexpr int na=8,need=15;
// Intervals for forced low squared distances, factor 3.733 to rank two, then four.
// The final advance to the required top low may use all remaining stabs.
bool fit(I *m,int n){
 assert(n>=1&&n<=26);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(num==2?(3733*c+999)/1000:4*c,b):b;
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[16],A[8];
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[26];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d||((i==4||i==5)&&S<d.l))return false;
    // At anchors other than X,Y allow a free high contact if d meets 1 or D2.
    if(i==4||i==5||d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>5000)return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return false;}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     assert(n<16);found[n++]=B;
     return n>=need;
    }
   }
   L w=B.x.r-B.x.l;
   assert(w>0 && w%2==0 && w==B.y.r-B.y.l);
   L h=w/2;
   for(L dx:{L(0),h})for(L dy:{L(0),h})
    if(run({I(B.x.l+dx,B.x.l+dx+h),I(B.y.l+dy,B.y.l+dy+h)},m,nb))return true;
   return false;
  }
};

V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,3>;

long long visits;

L minsep(){return S/262144;}

// Returns true unless this parameter box is certified impossible.
// vals has already been sorted and checked by fit.
bool population(V* A,I* vals,int nb,int depth){
 if(depth<9)return true;

 L mi=minsep();
 I known[16];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));

 Cover c;
 copy(A,A+na,c.A);c.minSq=mi;
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits+=c.visits;
 return ok;
}

int direct(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;
 D2=1+p;
 I low(minsep(),S),v=p/z;
 // WZ=z >= D-1, so p/z <= D+1 < 3.
 if(!cut(v,I(0,3*S)))return 1;
 I D=rt(D2),f=F(x),g=F(y),h=F(x-y),zh=F(z-v);
 I half(S/2,S/2),c=(y-2*x)/(4*(f+h));
 V W{0,0},R{D,0},e{(x+y)/(2*D),-h/D},r{(z+v)/(2*D),zh/D};
 V N=x*e,C=-y*e,B=y*(-half*e+c*J(e));
 V S0=R+C,X=R+B,Y=(x/2)*e+(x*(2*y-x)/(4*(h+g)))*J(e);
 // ZT=WT=1 and T is below WR. Here J means rotation by pi/2.
 V Z=z*r,T=half*Z-F(z)*J(r);
 if(T.y.l>0)return 1;
 I vals[16]={sq(x),sq(y),sq(z),norm(B),norm(Y),1-p-2*dot(B,Y),
     norm(Z-N),1-p-2*dot(C,Z),1-p-2*dot(B,Z),norm(Y-Z),
     I(2*S-D2.r,S),norm(T-R),norm(T-N),norm(T-S0),norm(T-X),norm(T-Y)};
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,16))return 2;
 V sites[8]={W,R,N,S0,X,Y,Z,T};
 if(!population(sites,vals,16,depth))return 3;

 return 0;
}

int main(){
   long long ct[4]{};
   I a(S/512,S);
   run(Box{a,a,a},0,16,direct,ct);
   printf("paired open %lld bounds %lld stabs %lld population %lld visits %lld\n",ct[0],ct[1],ct[2],ct[3],visits);
   fflush(stdout);assert(!ct[0]);
}
