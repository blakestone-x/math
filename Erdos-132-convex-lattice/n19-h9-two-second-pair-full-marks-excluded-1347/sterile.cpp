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
enum {BP,FQ,FX,FA,AQ,AX,AP,EB,EP,EF,EX,U1,U2,U3,U4,U5,U6,N};
static_assert(N<=32 && sizeof(unsigned)>=4);

// M: squared intervals. m: comparisons after cancelling common scales.
struct Test{
 I M[N]{},m[N]{};
 unsigned graph[N]{};
 void edge(int i,int j){graph[j]|=1u<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
 bool check(int n){
  unsigned bits=0;
  for(int i=0;i<n;i++){
   unsigned g=graph[i];
   for(int j=0;j<n;j++)if(M[j]<M[i])g|=(1u<<j);
   graph[i]=g;
   bits|=g;
  }
  // At least one edge already. Six more give eight ordered lengths.
  for(int k=0;k<6;k++){
   unsigned mask=0;
   while(bits){
    int i=__builtin_ctz(bits);
    mask|=graph[i];bits&=bits-1;
   }
   if(!mask)return false;
   bits=mask;
  }
  return bits;
 }
};
// Charts share the full trapezoid and the third diameter BA.
// X,Y are offsets, not the sites.
using Box=array<I,4>;
int test(Box box,int j){
 auto [x,y,h,w]=box;
 I A=j==0?I(1):x,B=j==1?I(1):y,G=j==2?I(1):j?y:x;
 I a=h*A,b=h*B,g=h*G,p=a*b,D=rt(1+p),L=rt(1-sq(a-b)/4);
 I la=rt(1-sq(a)/4);


 
 I H=(a+b)/(2*D),k=L/D,s=g/(2*D),c=rt(1-sq(s));
 I u=H*c+k*s,v=k*c-H*s;
 I tx=(2*a-b)/(4*(L+la));
 V e{u,v},f{v,-u},X=e*(I(1)/2)+f*tx;
 
 Test q;I *n=q.m,*m=q.M;
 n[BP]=sq(A);n[FQ]=sq(B);n[FX]=sq(B)*(I(1)/4+sq(tx));
 n[FA]=sq(G);n[AQ]=sq(G)+sq(B)+2*G*B*v;n[AX]=sq(G)+n[FX]+2*G*B*X.y;

 n[AP]=2*A*G*v;
 bool bad=false;
 for(int i=0;i<=AP;i++){
  m[i]=i<AP?sq(h)*n[i]:1-sq(h)*n[i];
  if(16384*m[i]<I(1)||I(1)<m[i])bad=true;
  for(int l=0;l<i;l++)if((i<AP)==(l<AP))q.compare(i,l,i<AP?n[i]-n[l]:n[l]-n[i]);
 }
 if(bad)return 1;
 q.edge(FX,FQ);

 q.compare(AX,AQ,B*(norm(X)-1)+2*G*(X.y-v));
 q.compare(FA,AX,-(B*(I(1)/4+sq(tx))+2*G*X.y));
 if(q.check(AP+1))return 2;
  // Each strict comparison gains a rank, or more if its ratio exceeds a power of two.
 int l[AP+1]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<=AP;i++)for(int j=0;j<=AP;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 2;}
  }
  if(!progress)break;
 }
 V p0=e*a,f0{D*c,-g/2},a0{D*c,g/2},q0=f0-e*b,x0=f0-X*b;
 if(m[AQ].r<S/16384)return 1;
 I aq=rt({max(S/16384,m[AQ].l),min(S,m[AQ].r)});
 I t0=aq/2,g0=p/(2*aq);
 g0.r=min(g0.r,a.r/2+1);
 if(g0.l>g0.r)return 1;
 I u0a=t0-g0,ell=rt(1-sq(t0)),tt=rt(1-sq(u0a));
 I bb=(t0+u0a)/(tt+ell),be2=sq(g0)*(1+sq(bb));
 V E=q0*(be2/2)+rot(q0)*(g0*(ell+t0*bb));
 m[EB]=be2;m[EP]=norm(E-p0);m[EF]=norm(E-f0);m[EX]=norm(E-x0);
 for(int i=EB;i<=EX;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(EX+1))return 2;
 V center=p0,point=x0;
 V u0=point-center;
 V z=point-u0*(sq(w)/2)-rot(u0)*(w*rt(1-sq(w)/4));
 m[U1]=sq(w);m[U2]=norm(z);m[U3]=norm(z-a0);m[U4]=norm(z-f0);m[U5]=norm(z-E);m[U6]=norm(z-q0);
 for(int i=U1;i<=U6;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(U6+1))return 3;
 return 0;
}
long long ct[4]{};
void run(Box box,int j,int depth){
 int r=test(box,j);
 if(r||depth==0){ct[r]++;return;}
 int d=4;
 for(int mask=0;mask<(1<<d);mask++){
  auto b=box;
  for(int k=0;k<d;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("sterile: chart, open, bounds, core, extended, leaves");
 for(int j:{0,1,2}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S)},j,14);
  printf("%d %lld %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[3],ct[0]+ct[1]+ct[2]+ct[3]);
  assert(!ct[0]);
 }
}
