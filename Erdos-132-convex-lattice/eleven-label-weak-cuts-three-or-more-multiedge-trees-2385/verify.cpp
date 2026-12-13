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
// Nine anchors. Stabbing adapted from 2341 and 2359.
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
// Intervals for forced low squared distances, factor four to the next stab.
// A final advance to 1 can use all remaining intermediate palette labels.
bool fit(I *m,int n){
 assert(n>=1&&n<=22);
 sort(m,m+n,[](I a,I b){return a.r==b.r?a.l>b.l:a.r<b.r;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(4*c,b):b;
  }while(c<a);
 }
 return (LL(c)<<(2*(10-num)))>=S;
}

V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,3>;
long long tcalls=0;
int test(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;
 D2=1+p;
 L mi=S/262144;
 I low(mi,S),f=F(x),g=F(y),h=F(x-y);
 V N{x,0},R{(x+y)/2,h},C{-y,0};
 V B{-y/2,y*(y-2*x)/(4*(f+h))},Y{x/2,x*(2*y-x)/(4*(h+g))};
 I inv=I(1)/D2;
 V Z=z*((z*inv/2)*R+rt(inv-sq(z*inv/2))*J(R)),RZ=R-Z;
 I slots[22]={sq(x),sq(y),sq(z),norm(B),norm(Y),1-p-2*dot(B,Y),
    norm(Z-N),1+2*y*Z.x,1-2*dot(B,Z),norm(Y-Z)};
 for(int j=0;j<10;j++)if(!cut(slots[j],low))return 1;
 if(!fit(slots,10))return 2;
 if(depth<3)return 0;

 auto extra=[&](auto &self,I t,int l)->bool{
   ++tcalls;
   I d=p/t;if(!cut(d,I(0,2*S)))return false;
   I tf=F(t),th=F(t-d),A=(d-2*t)/(4*(tf+th));
   V e=inv*(((t+d)/2)*RZ+th*J(RZ));
   V U=Z+t*e,E=d*(-I(S/2,S/2)*e-A*J(e));
   I val[22];copy(slots,slots+10,val);
   val[10]=sq(t);val[11]=sq(d)*(I(S/4,S/4)+sq(A));
   val[12]=norm(U);val[13]=1+2*dot(Z,E);
   val[14]=norm(U-N);val[15]=1-p+2*dot(Z-N,E);
   val[16]=1-p+2*y*U.x;val[17]=norm(C-E);
   val[18]=1-p-2*dot(B,U);val[19]=norm(B-E);
   val[20]=norm(Y-U);val[21]=1-p+2*dot(Z-Y,E);
   for(int i=10;i<22;i++)if(!cut(val[i],low))return false;
   if(!fit(val,22))return false;
   if(l>=depth)return true;
   L m=(t.l+t.r)/2;return self(self,I(t.l,m),l+1)||self(self,I(m,t.r),l+1);
 };
 return extra(extra,I(S/512,S),0)?0:3;
}
int main(){
 long long ct[4]{};tcalls=0;
 I a(S/512,S);
 run(Box{a,a,a},0,15,test,ct);
 printf("chart open %lld bounds %lld stabbing %lld extension %lld tcalls %lld\n",ct[0],ct[1],ct[2],ct[3],tcalls);
 assert(!ct[0]);
}
