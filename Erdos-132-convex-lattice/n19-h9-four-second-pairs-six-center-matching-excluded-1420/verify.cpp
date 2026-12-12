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
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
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
void report(const char *name,long long *ct,long long *ext,long long *ctr){
 printf("%s: open %lld bounds %lld chain %lld gap %lld extension %lld\n",name,ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld reached depth %lld\n",ext[0],ext[1],ext[2]);
 printf("last: bounds %lld chain %lld reached depth %lld\n",ctr[0],ctr[1],ctr[2]);
 assert(ct[0]==0);
}
namespace opposed {
enum {BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,YZ,N0};
using Box=array<I,3>;
long long ext[3]{};
long long ctr[3]{};
bool inner(Test &q,V *sites,I r,int d,int i,int n){
 int z=i==7?6:i==1?4:5;
 V T=sites[i],Z=sites[z],v=Z-T,H=Z-v*(sq(r)/2)+rot(v)*((i==1||i==3?-r:r)*rt(1-sq(r)/4));
 Test t=q;int k=n;
 for(int j=0;j<8;j++)if(j!=i){
  I a=j==z?sq(r):norm(H-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(t.check(k)){ctr[1]++;return false;}
 if(d==0){ctr[2]++;return true;}
 L m=(r.l+r.r)/2;
 return inner(q,sites,I(r.l,m),d-1,i,n)||inner(q,sites,I(m,r.r),d-1,i,n);
}
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==2&&!(z<1||1<z))continue;
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 for(int i:{7,1,2,3})if(inner(t,sites,I(S/128,S),12,i,n))return true;
 return false;}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h]=box;if(33<100*a*b)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));m[PY]=sq(a)*(I(1)/4+sq(ty));
 m[XY]=sq(R);
 q.edge(FX,FQ);q.edge(PY,BP);
 I be=rt(1-sq(h)/4);
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[XZ]=sq(h);m[PZ]=1-2*a*h*ch;m[FZ]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[QZ]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);
 m[YZ]=sq(R)+sq(h)-2*h*sh*R;
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=6){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V sites[8]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,{a/2,-L+lb},Z,{}};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S)},0,15,test,ct);
 report("opposed",ct,ext,ctr);
}
}
int main(){opposed::verify();}
