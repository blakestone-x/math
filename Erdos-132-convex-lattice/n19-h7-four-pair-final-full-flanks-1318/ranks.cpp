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
enum {BP,FQ,FX,PY,FA,AQ,AX,XY,AP,AY,U1,U2,U3,U4,U5,U6,U7,U8,U9,U10,U11,U12,N};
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
// t=0,1 use the first three coordinates only. X,Y are offsets.
using Box=array<I,4>;
int test(Box box,int j,int t){
 auto [x,y,h,w]=box;
 I A=j==0?I(1):x,B=j==1?I(1):y,G=j==2?I(1):j?y:x;
 I a=h*A,b=h*B,g=h*G,p=a*b,D=rt(1+p),L=rt(1-sq(a-b)/4);
 I la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4),R=la+lb-L;
 I K=(1+R)*(I(1)/2-p/(8*(1+la)*(1+lb)))/(L+la+lb-1);
 I R2=1-p*K;
 if(R2<sq(a)||R2<sq(b)||R2<sq(g))return 1;
 I H=(a+b)/(2*D),k=L/D,s=g/(2*D),c=rt(1-sq(s));
 I u=H*c+k*s,v=k*c-H*s;
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 V e{u,v},f{v,-u},X=e*(I(1)/2)+f*tx,Y=e*(I(1)/2)+f*ty;
 if(2*G*Y.y<K*B)return 1;
 Test q;I *n=q.m,*m=q.M;
 n[BP]=sq(A);n[FQ]=sq(B);n[FX]=sq(B)*(I(1)/4+sq(tx));n[PY]=sq(A)*(I(1)/4+sq(ty));
 n[FA]=sq(G);n[AQ]=sq(G)+sq(B)+2*G*B*v;n[AX]=sq(G)+n[FX]+2*G*B*X.y;
 n[XY]=A*B*K;
 n[AP]=2*A*G*v;n[AY]=2*A*G*Y.y;
 bool bad=false;
 for(int i=0;i<=AY;i++){
  m[i]=i<XY?sq(h)*n[i]:1-sq(h)*n[i];
  if(4096*m[i]<R2||R2<m[i]||(i>XY&&n[i]<n[XY]))bad=true;
  for(int l=0;l<i;l++)if((i<XY)==(l<XY))q.compare(i,l,i<XY?n[i]-n[l]:n[l]-n[i]);
 }
 if(bad)return 1;
 q.edge(FX,FQ);q.edge(PY,BP);
 q.compare(AP,AY,Y.y-v);
 q.compare(AX,AQ,B*(norm(X)-1)+2*G*(X.y-v));
 q.compare(FA,AX,-(B*(I(1)/4+sq(tx))+2*G*X.y));
 if(q.check(AY+1))return 2;
  // Each strict comparison gains a rank, or more if its ratio exceeds a power of two.
 int l[AY+1]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<=AY;i++)for(int j=0;j<=AY;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 2;}
  }
  if(!progress)break;
 }
 V p0=e*a,f0{D*c,-g/2},a0{D*c,g/2},q0=f0-e*b,x0=f0-X*b,y0=Y*a;
 V ct,d;
 int limit=U6;
 if(t==0){
  if(m[AP].l<=0)return 0;
  d=(a0+p0)*(I(1)/2)-rot(a0-p0)*rt(1/m[AP]-I(1)/4);
  m[U1]=norm(d);m[U2]=norm(d-x0);m[U3]=norm(d-q0);m[U4]=norm(d-f0);m[U5]=norm(d-y0);
 }else if(t==1){
  ct=(q0+rot(q0)*rt(3))*(I(1)/2);
  m[U1]=norm(ct-p0);m[U2]=norm(ct-a0);m[U3]=norm(ct-f0);m[U4]=norm(ct-x0);m[U5]=norm(ct-y0);
 }else{
  limit=N;
  if(4096*sq(w)<R2||R2<sq(w)||rt(m[AQ])+w<1)return 1;
  if(m[AQ].l<=0||w.l<=0)return 0;
  V U=q0-a0;
  I r=(m[AQ]+sq(w)-1)/(2*m[AQ]);
  I z2=sq(w)/m[AQ]-sq(r);
  if(z2<I(0))return 1;
  V z=U*r-rot(U)*rt(z2);
  I d1=(sq(w)-p)/(2*sq(w)),d2=I(1)/sq(w)-sq(d1);
  if(d2<I(0))return 1;
  d=a0+z*d1+rot(z)*rt(d2);ct=a0+z;
  m[U1]=norm(ct-p0);m[U2]=sq(w);m[U3]=norm(ct);
  m[U4]=norm(ct-x0);m[U5]=norm(ct-y0);m[U6]=norm(ct-f0);
  m[U7]=norm(d-p0);m[U8]=norm(d);m[U9]=norm(d-x0);
  m[U10]=norm(d-q0);m[U11]=norm(d-f0);m[U12]=norm(d-y0);
 }
 for(int i=U1;i<limit;i++)if(R2<m[i]||4096*m[i]<R2)return 1;
 if(q.check(limit))return 3;
 return 0;
}
long long ct[4]{};
void run(Box box,int j,int t,int depth){
 int r=test(box,j,t);
 if(r||depth==0){ct[r]++;return;}
 int d=t==2?4:3;
 for(int mask=0;mask<(1<<d);mask++){
  auto b=box;
  for(int k=0;k<d;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,j,t,depth-1);
 }
}
int main(){
 puts("case, chart, open, bounds, core, extended, leaves");
 for(int t:{0,1,2})for(int j:{0,1,2}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S)},j,t,12);
  printf("%d %d %lld %lld %lld %lld %lld\n",t,j,ct[0],ct[1],ct[2],ct[3],ct[0]+ct[1]+ct[2]+ct[3]);
  fflush(stdout);
  assert(!ct[0]);
 }
}
