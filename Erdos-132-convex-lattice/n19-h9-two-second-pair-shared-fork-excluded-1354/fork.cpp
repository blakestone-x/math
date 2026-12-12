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
enum {BP,PU,BY,PY,BU,YU,QX,QZ,XZ,FQ,FX,FZ,XU,BZ,YZ,XY,PF,FU,N};
struct Test{
 I M[N]{},m[N]{};
 unsigned graph[N]{};
 void edge(int i,int j){graph[j]|=1u<<i;}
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
using Box=array<I,4>;
I l(I x){return rt(1-sq(x)/4);}
struct arm{V e,X;I M;};
arm vec(I a,I b,I D,int sg){
 I L=l(a-b),k=L/D,H=(a+b)/(2*D),w=(2*a-b)/(4*(L+l(a)));
 V e{H,k*sg},X{H/2+k*w,sg*(k/2-H*w)};
 return {e,X,I(1)/4+sq(w)};
}
int test(Box box){
 auto [x,u,c,b]=box;
 I a=x*c,j=u*b,d=x*j,p=a*j,D=rt(1+p);
 auto [e,X,L]=vec(a,j,D,1);auto [f,Z,R]=vec(c,d,D,-1);
 V B=V{D,0}-e*a;
 I A=(b-u*a)/2,k=rt(1-sq(A)),i=(a-u*b)/2,g=rt(1-sq(i));
 I t=(b/2+A)/(k+l(b)),M=(1+sq(t))/4;
 V J=rot(B)*((l(b)+b*t/2)/2)-B*(a*u*M/2);
 V F=B*A+rot(B)*k;
 V Y=e-J*u;
 Test q;I *m=q.m,*v=q.M;
 m[BP]=sq(x);m[PU]=1;m[BY]=sq(x*u)*M;m[PY]=sq(x)*norm(Y);
 m[BU]=sq(x)+1-2*x*dot(e,f);m[YU]=m[PY]+1-2*x*dot(Y,f);
 m[QX]=sq(u)*L;m[QZ]=sq(x*u)*R;m[XZ]=m[QX]+m[QZ]-2*sq(u)*x*dot(X,Z);
 m[FQ]=1;m[FX]=m[QX]+1-2*u*dot(X,F);m[FZ]=m[QZ]+1-2*u*x*dot(Z,F);
 m[XU]=u*(x-2*dot(f,X));m[BZ]=x*u*(1-2*x*dot(e,Z));m[YZ]=x*u*(1-2*x*dot(Y,Z));m[XY]=2*x*sq(u)*dot(J,X);
 m[PF]=2*x*(g*k-A*i-u);m[FU]=-x*u+2*dot(F,e*x-f);
 for(int i=0;i<N;i++){
 v[i]=i<QX?m[i]*sq(c):i<XU?m[i]*sq(b):1-m[i]*b*c;
 if(16384*v[i]<1||1<v[i])return 1;
 for(int j=0;j<i;j++)if((i<QX)==(j<QX)&&(i<XU)==(j<XU)){
  if(m[i]<m[j]){if(i<XU)q.edge(i,j);else q.edge(j,i);}
  if(m[j]<m[i]){if(i<XU)q.edge(j,i);else q.edge(i,j);}
 }
 }
 q.edge(QX,FX);
 q.edge(BY,PY);
 if(q.check(N))return 2;
 return 0;
}
long long ct[3]{};
void run(Box box,int h){
 int r=test(box);
 if(r||h==0){
 ct[r]++;return;
 }
 for(int mask=0;mask<16;mask++){
  auto b=box;for(int k=0;k<4;k++){L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;}
  run(b,h-1);
 }
}
int main(){
 run({I(0,S),I(0,S),I(0,S),I(0,S)},10);
 printf("leaves: open %lld bounds %lld chain %lld\n",ct[0],ct[1],ct[2]);
 assert(ct[0]==0);
}
