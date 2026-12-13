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
namespace flip {
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,BW,FW,XW,YW,N,N2=N+6};
using Box=array<I,4>;
I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}

// S0: P,W,B,F,X,Y,Q in normal, B,W,P,F,X,Y,Q in front. C denotes K.
enum Mode{FULL,HALF,FRONT,EXTRA};
bool full,front,extra;
I diam;
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)+rot(w)*((front?1:-1)*r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if((i==(front?3:6)||(!extra&&i==2))&&!(z<1||1<z))z=q.M[BP]; // Optional low: duplicate BP if a unit is possible.
  else if(16384*z<1||1<z){return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(t.check(N2)){return false;}
 if(!d){
 // Complete the K assignment, then extend by its diameter partner O.
 int n=N2;
 V R{};
 if(!extra){
 int j=front?6:3;
 I z=rt(v[N+j-1]);z=I(max(z.l,S/128),min(z.r,S));
 V F=S0[j];R=(C+F)*I(S/2,S/2)+rot(F-C)*((front?-1:1)*l(z)/z);
 for(int i=0;i<7;i++)if(i!=j)t.M[n++]=norm(R-S0[i]);
 if(filter(t,n))return false;
 }
 auto ext=[&](auto&& recur,I u,int level)->bool{
  V O=C+((S0[1]-C)*(1-sq(u)/2)+rot(S0[1]-C)*(u*l(u)))*diam;
  Test h=t;int k=n;
  if(!extra)h.M[k++]=norm(O-R);
  for(int i=0;i<7;i++){
   I d=norm(O-S0[i]);
   if(extra&&i==0){
    if(!(d<1||1<d))continue; // OP may be marked.
    if(norm(C-S0[6])<1)return false; // KQ or OP must be marked.
   }
   if(!extra&&(i==0||i==2||i==3||i==6)&&!(d<1||1<d))continue;
   h.M[k++]=d;
  }
  assert(k<=::N);
  if(filter(h,k))return false;
  if(level==0)return true;
  L m=(u.l+u.r)/2;
  return recur(recur,I(u.l,m),level-1)||recur(recur,I(m,u.r),level-1);
 };
 if(!ext(ext,I(-S,S),12))return false;
 
 return true;
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;if(full&&u.r<S)return 1;if(full)u=1;if(8<25*a*b*u)return 1;
 diam=rt(1+a*b*u);
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 // B,P,F,Q run counterclockwise. K lies in PF, or in QB for front.
 V U=front?B:P; V W=X-(X-U)*(sq(w)/2)+rot(X-U)*((front?-1:1)*w*l(w));
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 v[QW]=norm(W);v[BW]=1-2*a*w*(l(a)*l(w)-a*w/4);v[FW]=norm(F-W);v[XW]=sq(w);v[YW]=norm(W-Y);
 if(full)v[PF]=v[BP]; // PF is marked, duplicate BP.
 if(int r=filter(q,N))return r;
 if(depth>=7){
 V sites[]={U,W,front?P:B,F,X,Y,Q};
 if(!possible(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(Mode mode){
 full=(mode==FULL||mode==EXTRA);front=mode==FRONT;extra=mode==EXTRA;
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,S)},0,16,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);assert(ct[0]==0);
}
}
int main(){using namespace flip;for(auto m:{FULL,HALF,FRONT,EXTRA})verify(m);}
