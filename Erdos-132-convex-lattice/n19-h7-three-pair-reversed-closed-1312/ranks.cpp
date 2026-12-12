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
enum {BP,QV,BY,VZ,PY,QZ,PW,QX,BW,YW,XV,XZ,BV,BZ,YV,YZ,XW,XY, FQ,UP,FX,UW,BU,YU,FV,FZ,PF,QU,XU,FW,FU,N};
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
using Box=array<I,4>;
int test(Box box,int j){
 auto [x,y,h,t]=box;
 // c=hC, b=hB, a=h*x*C, d=hT, D^2=1+p, R stands for R^2.
 I c=j?h*y:h,s=(j?h:h*y)*6/5,b=2*t*s,a=x*c,d=x*b,p=a*b,D=rt(1+p),R=1-p*t;
 if(R<sq(c)||R<sq(b)||12*t<5*b||1<c)return 1;
 auto [e,X,Y,J]=vec(a,b,t,D,1);
 auto [f,W,Z,K]=vec(c,d,t,D,-1);
 Test q;
 I *n=q.m,*v=q.M;
 I C=j?y:1,L=(j?1:y)*6/5,A=x*C,B=2*t*L,T=x*B;
 I u=A*B;
 n[BP]=sq(A);n[QV]=sq(C);n[BY]=sq(A*t)*norm(J);n[VZ]=sq(C*t)*norm(K);
 n[PY]=sq(A)*norm(Y);n[QZ]=sq(C)*norm(Z);
 n[QX]=sq(B)*norm(X);n[PW]=sq(T)*norm(W);
 n[BW]=n[BP]+n[PW]-2*A*T*dot(e,W);n[YW]=n[PY]+n[PW]-2*A*T*dot(Y,W);
 n[XV]=n[QX]+n[QV]-2*B*C*dot(X,f);n[XZ]=n[QX]+n[QZ]-2*B*C*dot(X,Z);
 n[BV]=2*A*C*dot(e,f);n[BZ]=2*A*C*dot(e,Z);n[YV]=2*A*C*dot(Y,f);n[YZ]=2*A*C*dot(Y,Z);
 n[XW]=2*B*T*dot(X,W);n[XY]=u*(1-t);
 auto values=[&](int i,int k,int div){
  for(int r=i;r<k;r++){
   v[r]=r<div?n[r]*sq(h):r==XY?R:1-p+sq(h)*n[r];
   if(R<v[r]||(r>=div&&n[XY]<n[r]))return false;
   for(int l=i;l<r;l++)if((r<div)==(l<div))q.compare(r,l,n[r]-n[l]);
  }
  return true;
 };
 if(!values(0,XY+1,BV))return 1;
 q.edge(BY,PY);q.edge(PY,BP);q.edge(VZ,QZ);q.edge(QZ,QV);q.edge(YZ,XY);q.edge(XW,XY);
 if(x.r<S)q.edge(BP,QV);
 q.compare(BV,BZ,dot(e,K));q.compare(BV,YV,dot(J,f));
 q.compare(BZ,YZ,dot(J,Z));q.compare(YV,YZ,dot(Y,K));
 q.compare(YW,PW,C*norm(Y)-2*B*dot(Y,W));
 q.compare(XZ,QX,C*norm(Z)-2*B*dot(X,Z));
 q.edge(BP,BW);q.edge(QV,XV);q.edge(XZ,XV);q.edge(YW,BW);
 q.compare(YW,PY,B*norm(W)-2*C*dot(Y,W));
 q.compare(XZ,QZ,B*norm(X)-2*C*dot(Z,X));
 q.compare(QX,BY, 4*sq(L)*norm(X)-sq(A)*norm(J));
 q.compare(PW,VZ, 4*sq(x*L)*norm(W)-sq(C)*norm(K));
 I py=C*C*(2*dot(e,J)-t*norm(J))-4*t*sq(L)*norm(W)+4*C*L*dot(Y,W);
 I qz=C*C*(2*dot(f,K)-t*norm(K))-4*t*sq(L)*norm(X)+4*C*L*dot(Z,X);
 q.compare(BP,YW,py);q.compare(QV,XZ,qz);
 if((D-a*e.x-c*f.x).r<=0)return 1;
 // Four- and three-rank gap contradiction.
 I lo1=x*x*(4*t*sq(L)*norm(W)-4*C*L*dot(Y,W));
 I lo2=x*x*py;
 I lo3=x*x*(4*t*sq(L)*norm(W)-4*C*L*dot(e,W));
 I gg1=-2*A*C*dot(e,K),gg2=-2*A*C*dot(J,Z);
 if(v[QX]<v[PY]&&v[QX]<v[BV]&&v[BW]<v[XW]&&v[YZ]<v[XW]&&
   I(0)<lo1&&I(0)<lo2&&I(0)<lo3&&lo2<gg1&&lo2<gg2&&gg1<lo1+lo2&&gg2<lo2+lo3)return 2;
 if(q.check(XY+1))return 2;
 // Reconstruct the two other diameter endpoints.
 V F,U,G,H1;
 for(int side:{0,1}){
  I aa=side?c:a, bb=side?d:b;
  auto JJ=side?K:J;
  I M=rt(norm(JJ)); if(M.l<=0)return 0;
  I jj=t*M;
  if(2*jj<bb||I(1)<2*jj)return 1;
  I rad=aa*jj;
  I r=(side?x:1)*L/M;
  if(1<r*h)return 1;
  I m=rt(1-sq(rad)/4),k=rt(1-sq(r*h-rad/2));
  if(m.l<=0)return 0;
  I val=(r*h-rad)/(m+k);
  I K2=sq(r)*(1+sq(val));
  n[side?UP:FQ]=K2;
  if(K2<sq((side?T:B)*(1+t/2)))return 1;
  auto sum=V{2*D,0}-((side?f:e)+(side?Z:Y))*aa;
  V Pt0=(JJ*(I(1)/M)+sum*(val/(2*m)))*(I(1)/M);
  if(side)H1=Pt0;else G=Pt0;
  V Pt=Pt0*(side?x*L:L);
  if(side)U=Pt;else F=Pt;
 }
 n[FX]=norm(F-X*B);n[UW]=norm(U-W*T);
 n[BU]=norm(U-e*A);n[YU]=norm(U-Y*A);
 n[FV]=norm(F-f*C);n[FZ]=norm(F-Z*C);
 n[PF]=3*u-2*A*dot(e,F);n[QU]=3*u-2*C*dot(f,U);
 n[XU]=n[QU]-u+2*B*dot(X,U);n[FW]=n[PF]-u+2*T*dot(W,F);
 n[FU]=n[PF]+n[QU]-2*u+2*dot(F,U);
 if((D-(F.x+U.x)*h).r<=0)return 1;
 if(!values(FQ,N,PF))return 1;
 for(int i=0;i<=XY;i++)for(int k=FQ;k<N;k++)
   if((i<BV)==(k<PF))q.compare(i,k,n[i]-n[k]);
 q.edge(QX,FX);q.edge(PW,UW);
 q.compare(FX,FQ,t*norm(X)-dot(X,G));
 q.compare(UW,UP,t*norm(W)-dot(W,H1));
 q.compare(FW,PF,2*L*dot(W,G)-C);
 q.compare(FW,FU,C*dot(f,H1)-2*C*t+2*t*L*dot(W,G)-L*dot(G,H1));
 q.compare(XW,PF,C*dot(e,G)-3*C*t+4*sq(t)*L*dot(X,W));
 // One of F,U must be strictly on its near side of the midline.
 if(v[BY]<v[FX]&&v[BY]<v[UW]&&4*sq(L)*norm(X)<sq(A)*norm(J)&&
   t*norm(X)<dot(X,G)&&t*norm(W)<dot(W,H1)&&v[PF]<v[PY]&&v[QU]<v[PY])return 3;
 if(q.check(N))return 3;
 return 0;
}
long long ct[4]{};
void run(Box box,int j,int depth){
 int r=test(box,j);
 if(r||depth==0){ct[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("chart, open, constraints, core, reconstructed, leaves");
 for(int j:{0,1}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S/2)},j,10);
  printf("%d %lld %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[3],ct[0]+ct[1]+ct[2]+ct[3]);
  assert(!ct[0]);
 }
}
