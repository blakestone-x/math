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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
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
namespace wing {
enum {BP,FQ,PY,FA,AQ,AP,AY,YZ,BZ,AZ,FZ,PZ,N0};
using Box=array<I,4>;
long long ctr[4],ctr2[4];
bool extension(Test &q,V* sites,I r,int d,int n){
 V P=sites[7],Z=sites[6],v=Z-P;
 V W=Z-v*(sq(r)/2)-rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int c=n;
 for(int j=0;j<=6;j++){
  I z=j==6?sq(r):norm(W-sites[j]);
  if(16384*z<1||1<z){ctr2[0]++;return false;}
  t.M[c++]=z;
 }
 if(t.check(c)){ctr2[1]++;return false;}
 if(d==0){ctr2[2]++;return true;}
 L m=(r.l+r.r)/2;
 return extension(q,sites,I(r.l,m),d-1,n)||extension(q,sites,I(m,r.r),d-1,n);
}
bool center(Test &q,V* sites,I r,int d,int mark){
 V Q=sites[3],Z=sites[6],v=Z-Q;
 V S0=Q+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<=5;j++){
  I z=j==3?sq(r):norm(S0-sites[j]);
  if(mark&&j==1){if(z<1||1<z)return false;continue;}
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ctr[1]++;return false;}
 if(d==0){ctr[2]++;sites[7]=S0;return extension(t,sites,I(S/128,S),14,n);}
 L m=(r.l+r.r)/2;
 return center(q,sites,I(r.l,m),d-1,mark)||center(q,sites,I(m,r.r),d-1,mark);
}
int test(Box box,int depth){
 auto [a,b,g,w]=box;
 I p=a*b,D=rt(1+p),L=rt(1-sq(a-b)/4);
 I lb=rt(1-sq(b)/4);
 I H=(a+b)/(2*D),k=L/D,s=g/(2*D),c=rt(1-sq(s));
 I u=H*c+k*s,v=k*c-H*s;
 I ty=(2*b-a)/(4*(L+lb));
 V e{u,v},f{v,-u},Y=e*(I(1)/2)+f*ty;
 V p0=e*a,f0{D*c,-g/2},a0{D*c,g/2},q0=f0-e*b,y0=Y*a;
 V z=y0-(y0-q0)*(sq(w)/2)-rot(y0-q0)*(w*rt(1-sq(w)/4));
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[PY]=sq(a)*(I(1)/4+sq(ty));
 m[FA]=sq(g);m[AQ]=sq(g)+sq(b)+2*g*b*v;
 m[AP]=1-2*a*g*v;m[AY]=1-2*a*g*Y.y;
 m[YZ]=sq(w);m[BZ]=norm(z);m[AZ]=norm(z-a0);m[FZ]=norm(z-f0);m[PZ]=norm(z-p0);
 q.edge(PY,BP);q.compare(AP,AY,Y.y-v);
 if(v.r<=0||Y.y.r<=0)return 1;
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
 V sites[8]={{0,0},p0,f0,q0,a0,y0,z,{}};
 if(!center(q,sites,I(S/128,S),depth+2,0)&&!center(q,sites,I(S/128,S),depth+2,1))return 4;
 }
 return 0;
}



long long ct[5]{};
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==11){ct[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
void verify(){
 run({I(0,S),I(0,S),I(0,S),I(0,S)},0);
 printf("wing: open %lld bounds/order %lld chain %lld gap %lld extension %lld\n",
        ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld reached depth %lld\n",ctr[0],ctr[1],ctr[2]);
 printf("last junction: bounds %lld chain %lld reached depth %lld\n",ctr2[0],ctr2[1],ctr2[2]);
 assert(ct[0]==0);
}
}
namespace joint {
enum {BP,FQ,FX,U1,U2,U3,U4,V1,V2,V3,V4,ZW,N0};
using Box=array<I,4>;
long long ctr[4]{};
long long ctr2[4]{};
bool extra(Test &q,V *sites,I r,int depth,int i,int n){
 V P=sites[7+i],W=sites[5+i],d=W-P;
 V T=W-d*(sq(r)/2)+rot(d)*((i?r:-r)*rt(1-sq(r)/4));
 Test t=q;int count=n;
 assert(n+8<=N);
 for(int j=0;j<9;j++)if(j!=7+i){
  I z=j==5+i?sq(r):norm(T-sites[j]);
  if(16384*z<1||1<z){ctr2[0]++;return false;}
  t.M[count++]=z;
 }
 if(t.check(count)){ctr2[1]++;return false;}
 if(depth==0){ctr2[2]++;return true;}
 L m=(r.l+r.r)/2;
 return extra(q,sites,I(r.l,m),depth-1,i,n)||extra(q,sites,I(m,r.r),depth-1,i,n);
}
bool extend_flag;
bool pos(Test &q,V *sites,I r,int depth,int i,int mark){
 V P=sites[1-i],W=sites[5+i],d=W-P;
 V C=P+d*(sq(r)/2)+rot(d)*((i?-r:r)*rt(1-sq(r)/4));
 Test t=q; int n=N0+(6-(mark==1))*i;
 for(int j=0;j<7;j++)if(j!=5+i){
  I z=j==1-i?sq(r):norm(C-sites[j]);
  if(mark==i+1&&j==3-i){if(1<z||z<1)return false;continue;}
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(i){
  I z=norm(C-sites[7]);
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ctr[1]++;return false;}
 if(depth==0){
  ctr[2]++;
  if(i){
   if(!extend_flag)return true;
   sites[8]=C;
   return extra(t,sites,I(S/128,S),14,0,n)||extra(t,sites,I(S/128,S),14,1,n);
  }
  sites[7]=C;
  return pos(t,sites,I(S/128,S),14,1,mark);
 }
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1,i,mark)||pos(q,sites,I(m,r.r),depth-1,i,mark);
}
int test(Box box,int depth){
 auto [x,y,h,w]=box;

 I a=x,b=y,L=rt(1-sq(a-b)/4);
 I la=rt(1-sq(a)/4);
 I tx=(2*a-b)/(4*(L+la));
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));
 q.edge(FX,FQ);
 I al=rt(1-sq(w)/4),be=rt(1-sq(h)/4);
 I cw=la*al-a*w/4,sw=(la*w+a*al)/2;
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[U1]=sq(w);m[U2]=1-2*a*w*cw;m[U3]=m[FX]+sq(w)+b*w*(cw+2*tx*sw);m[U4]=m[FX]+sq(w)+b*w*(-cw+2*tx*sw);
 m[V1]=sq(h);m[V2]=1-2*a*h*ch;m[V3]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[V4]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);m[ZW]=sq(w)+sq(h)+2*w*h*(cw*ch-sw*sh);
 q.edge(U4,U3);q.edge(V3,V4);
 q.compare(U3,U1,cw+2*tx*sw);
 q.compare(V4,V1,ch+2*tx*sh);
 if(w<h)return 1;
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
 extend_flag=depth>=12;if(depth>=7){
 V X{a/2,-la},W=X+V{-w*cw,w*sw},Z=X+V{h*ch,h*sh};
 V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,W,Z,{},{}};
 if(!pos(q,sites,I(S/128,S),depth+2,0,0)&&!pos(q,sites,I(S/128,S),depth+2,0,1)&&!pos(q,sites,I(S/128,S),depth+2,0,2))return 4;
 }
 return 0;
}


long long ct[5]{};
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==14){ct[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
void verify(){
 run({I(0,S),I(0,S),I(0,S),I(0,S)},0);
 printf("joint: open %lld bounds/order %lld chain %lld gap %lld extension %lld\n",
        ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld reached depth %lld\n",ctr[0],ctr[1],ctr[2]);
 printf("last junction: bounds %lld chain %lld reached depth %lld\n",ctr2[0],ctr2[1],ctr2[2]);
 assert(ct[0]==0);
}
}
int main(){wing::verify();joint::verify();}
