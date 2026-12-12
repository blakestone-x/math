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
enum{BP,FQ,FX,PY,XY,U1,U2,U3,U4,U5,V1,V2,V3,V4,V5,WV,N0,N=31};
static_assert(N<=32 && sizeof(unsigned)>=4);
struct Test{
 I M[N]{};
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
long long ctr[5]{},ct[6]{};
bool center(Test &q,V *sites,I r,int depth,int i,int depth2,I D2){
 V P=sites[1+i*2],W=sites[6+i],d=W-P;
 V C=P+d*(sq(r)/2)+rot(d)*(r*rt(1-sq(r)/4));
 Test t=q; int n=N0+i*7;
 for(int j=0;j<8;j++)if(j!=6+i){
  I z=j==1+i*2?sq(r):norm(C-sites[j]);
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(i==1){
  I e=norm(sites[8]-C);
  if(e<D2||D2<e){ctr[1]++;return false;}
 }
 if(t.check(n)){ctr[2]++;return false;}
 if(depth==0){ctr[3+i]++;if(i)return true;sites[8]=C;return center(t,sites,I(S/128,S),depth2,1,depth2,D2);}
 L m=(r.l+r.r)/2;
 return center(q,sites,I(r.l,m),depth-1,i,depth2,D2)||center(q,sites,I(m,r.r),depth-1,i,depth2,D2);
}
int test(Box box,int depth){
 auto [a,b,w,v]=box;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4),R=la+lb-L;
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));m[PY]=sq(a)*(I(1)/4+sq(ty));m[XY]=sq(R);
 q.edge(FX,FQ);q.edge(PY,BP);
 I lw=rt(1-sq(w)/4),lv=rt(1-sq(v)/4);
 I cw=la*lw-a*w/4,sw=(la*w+a*lw)/2;
 I cv=lb*lv-b*v/4,sv=(lb*v+b*lv)/2;
 m[U1]=sq(w);m[U2]=1-2*a*w*cw;m[U3]=m[FX]+sq(w)+b*w*(cw+2*tx*sw);m[U4]=m[FX]+sq(w)+b*w*(-cw+2*tx*sw);m[U5]=m[XY]-w*(2*R*sw-w);
 m[V1]=sq(v);m[V2]=1-2*b*v*cv;m[V3]=m[PY]+sq(v)+a*v*(cv+2*ty*sv);m[V4]=m[PY]+sq(v)+a*v*(-cv+2*ty*sv);m[V5]=m[XY]-v*(2*R*sv-v);
 m[WV]=sq(w*cw+v*cv)+sq(R-w*sw-v*sv);
 q.edge(U4,U3);q.edge(V4,V3);
 q.edge(U1,U3);q.edge(V1,V3);
 q.compare(U5,XY,w-2*R*sw);q.compare(V5,XY,v-2*R*sv);
 if(b<a || I(43)/250<a*b)return 1;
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
 if(depth>=7){
 V X{a/2,-la},Y{a/2,lb-L},W=X+V{-w*cw,w*sw},V0=Y+V{v*cv,-v*sv};
 V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y,W,V0,{}};
 if(!center(q,sites,I(S/128,S),depth+2,0,depth+2,1+a*b))return 4;
 }
 return 0;
}
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==17){ct[r]++;return;}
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
 run({I(0,S),I(0,S),I(0,S),I(0,S)},0);
 printf("opposite: open %lld bounds/order %lld chain %lld gap %lld extension %lld\n",
        ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld diameter %lld chain %lld C %lld T %lld\n",ctr[0],ctr[1],ctr[2],ctr[3],ctr[4]);
 assert(ct[0]==0);
}

