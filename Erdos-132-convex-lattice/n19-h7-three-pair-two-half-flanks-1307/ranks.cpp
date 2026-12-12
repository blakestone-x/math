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
I clip(I x,L l,L r){return {max(x.l,l),min(x.r,r)};}
struct V{I x,y;};
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
struct arm{V e,X,Y,J;};
arm vec(I a,I b,I t,I D,int sg){
 auto ll=[](I a){return rt(1-sq(a)/4);};
 I L=ll(a-b),k=L/D,H=(a+b)/(2*D),w=(2*a-b)/(4*(L+ll(a)));
 V e{H,k*sg},X{H/2+k*w,sg*(k/2-H*w)};
 I M=clip(rt(norm(X)),S/2,(S*578+999)/1000),z=b*M/2,l=a*t/(2*M);
 I g=(2*z+l)/(rt(1-sq(z))+rt(1-sq(z+l)));
 V J=(X+rot(X)*(sg*g))*(I(1)/(2*sq(M))),Y=e-J*t;
 return {e,X,Y,J};
}
enum {BP,PU,BY,UW,PY,PW,BU,YU,BW,YW,QX,QZ,XZ,XU,XW,BZ,YZ,XY,
  FQ,FX,FZ,PF,FU,FW,N};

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
using Box=array<I,4>;
int test(Box box,int j){
 auto [x,y,h,t]=box;
 // R denotes the squared third length. X,Y,Z,W below are offsets.
 I c=j?h*y:h,b=j?h:h*y,a=x*c,d=x*b,p=a*b,D=rt(1+p),R=1-p*t;
 if(R<sq(c)||R<sq(b)||12*t<5*d)return 1;
 auto [e,X,Y,J]=vec(a,b,t,D,1);
 auto [f,Z,W,K]=vec(c,d,t,D,-1);
 Test q;
 I *n=q.m,*v=q.M;
 n[BP]=sq(x);n[PU]=1;n[BY]=sq(x*t)*norm(J);n[UW]=sq(t)*norm(K);
 n[PY]=sq(x)*norm(Y);n[PW]=norm(W);
 n[BU]=sq(x)+1-2*x*dot(e,f);n[YU]=n[PY]+1-2*x*dot(Y,f);
 n[BW]=sq(x)+n[PW]-2*x*dot(e,W);
 n[YW]=n[PY]+n[PW]-2*x*dot(Y,W);
 n[QX]=norm(X);n[QZ]=sq(x)*norm(Z);n[XZ]=n[QX]+n[QZ]-2*x*dot(X,Z);
 n[XU]=2*dot(f,X);n[XW]=2*dot(W,X);n[BZ]=2*sq(x)*dot(e,Z);n[YZ]=2*sq(x)*dot(Y,Z);n[XY]=x*(1-t);
 for(int i=0;i<=XY;i++){
  v[i]=i<QX?n[i]*sq(c):i<XU?n[i]*sq(b):i<XY?1-p+c*b*n[i]:R;
  if(R<v[i]||(i>=XU&&n[XY]<n[i]))return 1;
 }
 for(int i=0;i<=XY;i++)for(int k=0;k<=XY;k++){
  if((i<QX)==(k<QX)&&(i<XU)==(k<XU)&&n[i]<n[k])q.edge(i,k);
 }
 for(int i:{BY,YW})q.edge(i,BW);
 for(int i:{UW,YW})q.edge(i,YU);
 q.edge(BW,BU);q.edge(YU,BU);
 q.edge(BZ,YZ);q.edge(YZ,XY);q.edge(XU,XW);q.edge(XW,XY);
 q.edge(PY,BP);q.edge(PW,PU);
 q.compare(YU,PU,x*norm(Y)-2*dot(Y,f));
 q.compare(BW,PW,x-2*dot(e,W));
 q.compare(XZ,QX,x*norm(Z)-2*dot(X,Z));
 q.compare(BY,PY,sq(t)*norm(J)-norm(Y));
 if(x.r<S)q.edge(BP,PU);
 if(q.check(XY+1))return 2;
 if(n[QX]<n[XZ] && v[XZ]<v[PY] && v[BP]<v[YW] && v[BP]<v[BZ] && I(0)<dot(J,V{D,0}-W*c+Z*d))return 4;
 // Try both assignments of the F side
 for(int side:{0,1}){
  I aa=side?c:a, bb=side?d:b;
  if(12*t<5*bb)continue;
  Test o=q; I *s=o.M;
  int low=side?UW:BY, high=side?PW:PY;
  // Local B,Y are swapped with U,W when side=1.
  auto JJ=side?K:J;
  I jj=t*rt(norm(JJ));
  if(2*jj<bb)continue;
  if(I(1)<2*jj)continue;
  o.edge(low,high);
  if(t.l==0||jj.l==0){
   if(o.check(XY+1))continue;
   return 0;
  }
  I rad=aa*jj;
  I r=bb/(2*jj);
  if(r.l>S)continue;
  r=clip(r,0,S);
  auto B=V{D,0}-(side?f:e)*aa, U=V{D,0}-(side?e:f)*(side?a:c);
  auto Y1=V{D,0}-(side?W:Y)*aa,W1=V{D,0}-(side?Y:W)*(side?a:c);
  V X1=(side?Z:X)*bb,Z1=(side?X:Z)*(side?b:d);
  I m=rt(1-sq(rad)/4),k=rt(1-sq(r-rad/2));
  if(!(1<m+k))return 0;
  I u=(r-rad)/(m+k);
  s[FQ]=sq(r)*(1+sq(u));
  if(s[FQ]<sq(bb*(1+t/2)))continue;
  o.edge(side?QZ:QX,FX);
  if(R<s[FQ])continue;
  auto F=(JJ*(I(1)/rt(norm(JJ)))+(B+Y1)*(u/(2*m)))*r;
  s[FX]=norm(F-X1);s[FZ]=norm(F-Z1);s[PF]=norm(F-V{D,0});s[FU]=norm(F-U);s[FW]=norm(F-W1);
  bool impossible=false;
  for(int i=FQ;i<N;i++)if(R<s[i])impossible=true;
  if(impossible)continue;
  if(!o.check(N))return 0;
 }
 return 3;
}
long long ct[5]{};
void run(Box box,int j,int h){
 int r=test(box,j);
 if(r||h==0){
 if(r==0){for(auto a:box)printf("%.5f ",double(a.l)/S);printf("%d\n",j);}
 ct[r]++;return;
 }
 for(int mask=0;mask<16;mask++){
  auto b=box;for(int k=0;k<4;k++){L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;}
  run(b,j,h-1);
 }
}
int main(){
 puts("chart open bound chain marked gap");
 for(int j:{0,1}){
 fill(begin(ct),end(ct),0);
 run({I(0,S),I(0,S),I(0,S),I(0,S/2)},j,10);
 printf("%d %lld %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 assert(ct[0]==0);
 }
}
