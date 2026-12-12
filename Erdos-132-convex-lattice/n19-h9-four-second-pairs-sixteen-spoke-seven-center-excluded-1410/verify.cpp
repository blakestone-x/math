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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
constexpr int N=24;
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
 assert(N0<=N);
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

using Box=array<I,3>;
enum {A02,A56,A45,A01,A14,A24,A46,A0X,A1X,A2X,A6X,N0};
V move(V P,V X,I w){V v=X-P;return X-v*(sq(w)/2)-rot(v)*(w*rt(1-sq(w)/4));}
// Index 7 in v denotes junction X, not hull label 7.
using Seq=array<V,8>;
long long ct[5]{},ex[8]{};
bool add3(Test q,Seq v,V Z,int n,I u,int depth){
 assert(n==N0+6);
 V C=move(Z,v[4],u);
 for(int i:{0,1,2,5,6,7})q.M[n++]=norm(C-v[i]);
 q.M[n++]=sq(u);
 int out=filter(q,n);
 ex[4+out]++;
 if(out)return false;
 if(depth==0)return true;
 L m=(u.l+u.r)/2;
 return add3(q,v,Z,n-7,{u.l,m},depth-1)||add3(q,v,Z,n-7,{m,u.r},depth-1);
}
bool more(Test q,Seq v,I w,int depth){
 V Z=move(v[4],v[7],w);
 int n=N0;
 for(int i:{0,1,2,5,6})q.M[n++]=norm(Z-v[i]);
 q.M[n++]=sq(w);
 int out=filter(q,n);
 ex[out]++;
 if(out)return false;
 if(depth==0)return add3(q,v,Z,n,{S/128,S},12);
 L m=(w.l+w.r)/2;
 return more(q,v,{w.l,m},depth-1)||more(q,v,{m,w.r},depth-1);
}
int test(Box box,int depth){
 auto [a,b,r]=box;
 I p=a*b;
 if(43<250*p)return 1;
 I t=p/r;
 if(3<t)return 1;
 t.r=min(t.r,3*S);
 I d2=1+p,E=(a+b)/2,H=rt(1-sq(a-b)/4),L=rt(d2-sq(b)/4),T=(a+2*b)/(4*(L+H));
 I u=(r+t)/2;
 if(d2<sq(u))return 1;
 I h=rt(1-sq(r-t)/4);
 I x=(h*H-u*E)/d2,y=-(h*E+u*H)/d2;
 I k=(2*r-t)/(4*(h+rt(1-sq(r)/4)));
 V g{x/2+k*y,y/2-k*x};
 Seq v{};v[0]={-a/2,0};v[1]={0,-a*T};v[2]={a/2,0};
 v[5]={b/2,H};v[6]={-b/2,H};v[4]=v[5]+V{x,y}*r;v[7]=v[0]-g*t;
 Test q;I *f=q.M;
 f[A02]=sq(a);f[A56]=sq(b);f[A45]=sq(r);
 f[A01]=norm(v[0]-v[1]);
 f[A14]=norm(v[1]-v[4]);f[A24]=norm(v[2]-v[4]);
 f[A46]=norm(v[4]-v[6]);f[A0X]=norm(v[0]-v[7]);
 f[A1X]=norm(v[1]-v[7]);f[A2X]=norm(v[2]-v[7]);f[A6X]=norm(v[6]-v[7]);
 int out=filter(q,N0);
 if(out)return out;
 if(depth>=6){
  if(!more(q,v,{S/128,S},depth+1))return 4;
 }
 return 0;
}
int main(){
 I h(S/128,S);
 run(Box{h,h,h},0,14,test,ct);
 printf("primary leaves %lld: bounds %lld chain %lld rank %lld extensions %lld unresolved %lld\n",
        ct[0]+ct[1]+ct[2]+ct[3]+ct[4],ct[1],ct[2],ct[3],ct[4],ct[0]);
 for(int k:{0,4}){
  printf("%s trials: continue %lld bounds %lld chain %lld rank %lld\n",
         k?"center 3":"junction Z",ex[k],ex[k+1],ex[k+2],ex[k+3]);
 }
 assert(ct[0]==0);
}
