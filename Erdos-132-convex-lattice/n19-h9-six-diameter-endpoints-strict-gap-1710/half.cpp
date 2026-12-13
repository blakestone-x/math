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
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,PW,FW,XW,YW,N,N2=N+6,N3=N2+7};
static_assert(N3==26);
struct Test{
 I M[N3]{};
 unsigned graph[N3]{};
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
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}

// mode 0: sites B,W,P,F,X,Y,Q,A. mode 1: P,W,B,F,X,Y,Q,U.
int mode;
long long tr[3],tr2[3];
I D;constexpr L tiny=S/16384;
bool inner(Test &q,V *S0,I r,int d,V G){
 // Final added center: U in mode 0 and A in mode 1.
 V U=S0[7]+G*(1-sq(r)/2)+rot(G)*((mode?-r:r)*l(r));
 Test t=q;int n=N2;
 for(int i=0;i<7;i++){
  I a=norm(U-S0[i]);
  if((i==0||i==(mode?3:6))&&(!(a<1||1<a)||!(a<sq(D)||sq(D)<a)))a=q.M[BP];
  else if(a.r<tiny||1<a){tr2[0]++;return false;}
  t.M[n++]=a;
 }
 if(t.check(N3)){tr2[1]++;return false;}
 if(!d){tr2[2]++;return true;}
 L m=(r.l+r.r)/2;
 return inner(q,S0,I(r.l,m),d-1,G)||inner(q,S0,I(m,r.r),d-1,G);
}

bool possible(Test &q,V *S0,I r,int d){
 // B,A locally stand for O,L (P,U in mode 1).
 V B=S0[0],w=S0[1]-B,A=B+w*(sq(r)/2)+rot(w)*((mode?-r:r)*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(A-S0[i]);
  if((i==(mode?6:3)||i==2)&&(!(z<1||1<z)||!(z<sq(D)||sq(D)<z)))z=q.M[BP];
  else if(z.r<tiny||1<z){tr[0]++;return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(t.check(N2)){tr[1]++;return false;}
 if(!d){
 tr[2]++;S0[7]=A;
 V G=(w*(-r/2)+rot(w)*((mode?1:-1)*l(r)))*D;return inner(t,S0,I(0,3*S/2),12,G);
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;
 I p=u*a*b;
 D=rt(1+p);
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 // Counterclockwise centers A,B,P,U,F,Q. Scalar A here is the cosine at Q.
 V O=mode?P:B; V W=X-(X-O)*(sq(w)/2)+rot(X-O)*((mode?w:-w)*l(w));
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 // PW denotes BW instead in mode 1.
 v[QW]=norm(Q-W);v[PW]=norm((mode?B:P)-W);v[FW]=norm(F-W);v[XW]=sq(w);v[YW]=norm(Y-W);
 for(int i=0;i<N;i++)if(v[i].r<tiny||1<v[i])return 1;
 q.edge(QX,FX);q.edge(BY,PY);
 if(q.check(N))return 2;
 int rank[N]{};
 for(int step=0;step<8;step++){
 bool ok=true;
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if((q.graph[j]>>i)&1){
 int gap=1;
 while(gap<7&&(LL(v[i].r)<<(2*gap))<v[j].l)gap++;
 if(rank[j]<rank[i]+gap){rank[j]=rank[i]+gap;ok=false;if(rank[j]>6)return 3;}
 }
 if(ok)break;
 }
 if(depth>=7){
 V sites[]={O,W,mode?B:P,F,X,Y,Q,{}};
 if(!possible(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
long long ct[5]{};
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==13){ct[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){
 for(mode=0;mode<=1;mode++){
 for(auto &i:ct)i=0;for(auto &i:tr)i=0;for(auto &i:tr2)i=0;
 printf("mode %d\n",mode);
 run({I(0,S),I(0,S),I(0,S),I(0,S)},0);
 printf("primary: open %lld bounds %lld chain %lld gap %lld extension %lld\n",
        ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld sent to inner %lld\n",tr[0],tr[1],tr[2]);
 printf("inner: bounds %lld chain %lld reached depth %lld\n",tr2[0],tr2[1],tr2[2]);
 assert(!ct[0]);
 }
}
