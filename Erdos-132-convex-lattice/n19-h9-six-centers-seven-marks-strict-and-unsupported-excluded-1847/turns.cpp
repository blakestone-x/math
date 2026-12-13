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
 for(int i=0;i<N0;i++)if(m[i].r<S/16384||I(1)<m[i])return 1;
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
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}

I l(I x){return rt(1-sq(x)/4);}


int mode;using Box=array<I,3>;
int test(Box box,int depth){
 auto [a,b,u]=box;I p=a*b;
 if(44<100*p)return 1;
 I L=l(a-b),D=rt(1+p),h=p/(1+D),s=(2*a-b)/(4*(L+l(a)));
 V B{},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-l(a)};
 Test q; I *v=q.M;int k=0;
 v[k++]=sq(a);v[k++]=sq(b);v[k++]=sq(b)*(I(1)/4+sq(s));
 q.graph[1]|=1<<2;
 V K,R;I r;
 if(mode==0){
   R=(P+F)*I(S/2,S/2)-rot(F-P)*l(1);
   K=R+((P-R)*(1-sq(u)/2)-rot(P-R)*(u*l(u)))*D;
   v[k++]=norm(K-Q);
   v[k++]=sq(h)+D*sq(u);
 }else{
   V e=(Q-P)*(I(1)/D);
   K=P+e*(h+sq(u)/2)+rot(e)*(u*l(u));
   v[k++]=sq(h)+D*sq(u);
 }
 r=rt(v[k-1]);if(r.r<S/128||r.l>S)return 1;
 r=I(max(S/128,r.l),min(S,r.r));
 V d=(K-P)*(I(1)/r);
 d={cap(d.x),cap(d.y)};
 I kf=rt(norm(K-F));if(kf.r<S/128||kf.l>S)return 1;
 kf=I(max(S/128,kf.l),min(S,kf.r));
 if(mode==1 || mode==2){
    I y=p/r;
    if(y.r<S/128||y.l>S)return 1;
    R=Q-d*y;
    if(mode==1){I t=norm(R-F);if(t<1||1<t)return 1;}
    else v[k++]=norm(R-F);
 }else if(mode==3){
    I z=(sq(kf)-p)/(2*kf);
    if(z.l>S||z.r< -S)return 1;
    V e=(K-F)*(I(1)/kf);e={cap(e.x),cap(e.y)};
    R=F+e*z+rot(e)*rt(1-sq(z));
    v[k++]=norm(R-P);
 }
 R={cap(R.x),cap(R.y)};
 V W=P+d*(r/2)-rot(d)*l(r);
 W={cap(W.x),cap(W.y)};
 for(V Z:{B,F,Q,R,X})v[k++]=norm(Z-W);
 for(V Z:{B,F,X})v[k++]=norm(Z-K);
 for(V Z:{B,Q,X})v[k++]=norm(Z-R);
 if(int z=filter(q,k))return z;
 if(depth>=6){
  auto ext=[&](auto&&self,I t,int side,int step)->bool{
    V C=side?K:B,O=side?R:F;
    I y=(side?-t:t)/D;
    V f=C-O;
    V z=f*(1-sq(y)/2)+rot(f)*(y*l(y));
    V A=O+z;
    I vv=rt(1+p-sq(t)/4),ww=p/(vv+l(t));
    V Y=O+(f+z)*(ww/(2*vv));
    int n=k;Test h=q;I*v=h.M;
    v[n++]=sq(t);v[n++]=sq(ww);
    for(V E:{P,Q,X,W}){v[n++]=norm(E-A);v[n++]=norm(E-Y);}
    v[n++]=norm((side?F:R)-A);
    v[n++]=norm((side?B:K)-Y);
    v[n++]=norm((side?F:R)-Y);
    assert(n<=N);
    if(filter(h,n))return false;
    if(step==0)return true;
    auto b=(t.l+t.r)/2;
    return self(self,I(t.l,b),side,step-1)||self(self,I(b,t.r),side,step-1);
  };
  for(int side=0;side<=1;side++)if(ext(ext,I(S/128,S),side,depth-1))return 0;
  return 4;
 }
 return 0;
}
int main(){
 for(mode=0;mode<4;mode++){
 long long ct[5]{};
 run(Box{I(S/128,S),I(S/128,S),I(0,S)},0,16,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}
