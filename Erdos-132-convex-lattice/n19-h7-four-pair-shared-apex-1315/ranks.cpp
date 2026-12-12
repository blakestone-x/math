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
enum {BP,FQ,FX,PY,FA,AQ,AX,FC,FW,QW,CX,XW,PZ,Yd,YZ,XY,AP,AY,Fd,FZ,PW,dX,YW,XZ,CY,QZ,N};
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
// Charts with h=max(a,b,g) and A=a/h, B=b/h, G=g/h.
// X,Y,W,Z in vector expressions are normalized offsets, not sites.
using Box=array<I,3>;
int test(Box box,int j){
 auto [x,y,h]=box;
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
 auto flip=[](V z){return V{z.x,-z.y};}; V E=flip(e);
 if(2*G*Y.y<K*B)return 1;
 for(int sw:{0,1}){
  I T=sw?B:A,C=sw?A:B;V W=flip(sw?Y:X),Z=flip(sw?X:Y);
  if(-2*G*Z.y<K*C)continue;
  Test q;I *n=q.m,*m=q.M; V J{0,G};
  // First block n=length^2/h^2.
  n[BP]=sq(A);n[FQ]=sq(B);n[FX]=sq(B)*(I(1)/4+sq(tx));n[PY]=sq(A)*(I(1)/4+sq(ty));
  n[FA]=sq(G);n[AQ]=sq(G)+sq(B)+2*G*B*v;n[AX]=sq(G)+n[FX]+2*G*B*X.y;
  n[FC]=sq(G)+sq(C)+2*G*C*v;n[FW]=sq(G)+(sw?n[PY]:n[FX])-2*G*C*W.y;
  n[QW]=norm(J+e*B-W*C);n[CX]=norm(J+X*B-E*C);n[XW]=norm(J+X*B-W*C);
  n[PZ]=norm(e*A-Z*T);n[Yd]=norm(Y*A-E*T);n[YZ]=norm(Y*A-Z*T);
  // Second block n=(1-length^2)/h^2.
  n[XY]=A*B*K;
  n[AP]=2*A*G*v;n[AY]=2*A*G*Y.y;n[Fd]=2*T*G*v;n[FZ]=-2*T*G*Z.y;
  n[PW]=A*B+n[AP]-2*A*C*dot(e,W);n[dX]=A*B+n[Fd]-2*T*B*dot(E,X);
  n[YW]=A*B+n[AY]-2*A*C*dot(Y,W);n[XZ]=A*B+n[FZ]-2*T*B*dot(X,Z);
  n[CY]=A*B+n[AY]-2*A*C*dot(Y,E);n[QZ]=A*B+n[FZ]-2*T*B*dot(Z,e);
  bool bad=false;
  for(int i=0;i<N;i++){
   m[i]=i<XY?sq(h)*n[i]:1-sq(h)*n[i];
   if(R2<m[i]||(i>XY&&n[i]<n[XY]))bad=true;
   for(int l=0;l<i;l++)if((i<XY)==(l<XY))q.compare(i,l,i<XY?n[i]-n[l]:n[l]-n[i]);
  }
  if(bad)continue;
  q.edge(FX,FQ);q.edge(PY,BP);
  q.compare(AP,AY,Y.y-v);
  q.compare(AX,AQ,B*(norm(X)-1)+2*G*(X.y-v));
  q.compare(FA,AX,-(B*(I(1)/4+sq(tx))+2*G*X.y));
  q.compare(QW,XW,2*dot(J-W*C,e-X)+B*(1-norm(X)));
  q.compare(AX,XW,2*dot(J+X*B,W)-C*norm(W));
  if(I(0)<X.y)q.edge(FX,AX);
  if(W.y<I(0)&&dot(X,W)<I(0))q.edge(AX,XW);
  if(X.y<v && I(0)<1-norm(X)&&dot(W,e-X)<I(0))q.edge(XW,QW);
  if(dot(e,Z)<I(0))q.edge(BP,PZ);
  // QC²−QW² > p(1+K) implies QW<XY
  if(T*(1+K)<2*G*(W.y+v)+2*B*dot(e,W-E)+C*(1-norm(W)))q.edge(QW,XY);
  // Boundary near a=g=1, b=0: certify X.y>b/4 by rationalization.
  if(b<a&& !sw){
   I m2=I(1)/4+sq(tx), L4=4-sq(a-b);
   I top=K*a*(4-sq(a))+2*g*v+4*a-2*a*sq(a)-L4*(2*a*m2+b*sq(m2));
   I mx=(a+b*m2)/(2*D),my=k/2-H*tx;
   if(L4*sq(D)*(c*my+s*mx)<top){
    q.edge(FA,AX);
    if(2*dot(X,W)-norm(W)<g/2)q.edge(AX,XW);
   }
  }
  if(q.check(N))continue;
  return 0;
 }
 return 2;
}
long long ct[3]{};
void run(Box box,int j,int depth){
 int r=test(box,j);
 if(r||depth==0){ct[r]++;return;}
 for(int mask=0;mask<8;mask++){
  auto b=box;
  for(int k=0;k<3;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("chart, open, common bounds, both assignments rejected, leaves");
 for(int j:{0,1,2}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S)},j,10);
  printf("%d %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[0]+ct[1]+ct[2]);
  assert(!ct[0]);
 }
}
