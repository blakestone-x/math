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
constexpr int N=51;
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
namespace joint {
enum {BP,FQ,FX,U1,U2,U3,U4,V1,V2,V3,V4,ZW,N0};
using Box=array<I,4>;
long long ctr[4]{};
long long ctr2[4]{};
long long trials[3]{};
bool single(Test &q,V *sites,V T,I r,int depth,int n,int j,int sign){
 int anchor=j<2?4:(j<4?9:j-2);
 // j=0,1: X; 2,3: T or Y (supplied as T); 7,8: W,Z

 V H=j<2||j>=7?sites[anchor]:T,O=sites[j],v=H-O;
 V R=H-v*(sq(r)/2)+rot(v)*(sign*r*rt(1-sq(r)/4));
 Test t=q;int k=n;
 for(int i=0;i<9;i++)if(i!=j){
  I z=i==anchor?sq(r):norm(R-sites[i]);
  constexpr int next[]={1,7,3,8,-1,-1,-1,2,0};
  if((next[i]==j||next[j]==i)&&995<1000*z)return false;
  if(16384*z<1||1<z){trials[0]++;return false;}
  t.M[k++]=z;
 }
 I z=norm(R-T);
 if(16384*z<1||1<z){trials[0]++;return false;}
 t.M[k++]=z;
 if(t.check(k)){trials[1]++;return false;}
 if(!depth){trials[2]++;return true;}
 L m=(r.l+r.r)/2;
 return single(q,sites,T,I(r.l,m),depth-1,n,j,sign)||single(q,sites,T,I(m,r.r),depth-1,n,j,sign);
}
bool check_singles(Test &q,V *sites,V T,V Y,int i,int n){
 if(!(I(32)/100<rt(q.M[BP]*q.M[FQ])))return true;
 for(int j:{0,1,2,3,7,8})for(int sign:{-1,1})
   if(single(q,sites,j==3-i?Y:T,I(S/128,S),14,n,j,sign))return true;
 return false;
}
bool finalQ(Test &q,V *sites,V T,I r,int d,int i,int n){
 // T is at UF (i=0) or QA (i=1).
 // FQ intersection: occupied or a specified inactive hull vertex.
 V Y{sites[4].x,sites[2].y+rt(1-q.M[FQ]/4)};
 Test t=q;int k=n;bool ok=true;
 for(int j=0;j<10;j++)if(j!=2&&j!=3){
  I z=norm(Y-(j==9?T:sites[j]));
  if(16384*z<1||1<z){ok=false;break;}
  t.M[k++]=z;
 }
 if(d==14&&ok&&!t.check(k)&&check_singles(t,sites,T,Y,i,k))return true;
 // Otherwise the other outer continuation is occupied.
 int j0=8-i, j1=6-i, j2=3-i;
 V A=sites[j0],Z=sites[j1],v=Z-A;
 V Y2=Z-v*(sq(r)/2)+rot(v)*((i?-r:r)*rt(1-sq(r)/4));
 t=q;k=n;
 for(int j=0;j<10;j++)if(j!=j0){
  I z=j==j1?sq(r):norm(Y2-(j==9?T:sites[j]));
  if(j==j2){if(z<1||1<z)return false;continue;}
  if(16384*z<1||1<z)return false;
  t.M[k++]=z;
 }
 if(t.check(k))return false;
 if(!d)return check_singles(t,sites,T,Y2,i,k);
 L m=(r.l+r.r)/2;
 return finalQ(q,sites,T,I(r.l,m),d-1,i,n)||finalQ(q,sites,T,I(m,r.r),d-1,i,n);
}
bool extra(Test &q,V *sites,I r,int depth,int i,int n){
 V P=sites[7+i],W=sites[5+i],d=W-P;
 V T=W-d*(sq(r)/2)+rot(d)*((i?r:-r)*rt(1-sq(r)/4));
 Test t=q;int count=n;
 assert(n+8<=N);
 for(int j=0;j<9;j++)if(j!=7+i){
  I z=j==5+i?sq(r):norm(T-sites[j]);
  if(j==2+i){if(z<1||1<z)return false;z=t.M[BP];}
  if(16384*z<1||1<z){ctr2[0]++;return false;}
  t.M[count++]=z;
 }
 if(t.check(count)){ctr2[1]++;return false;}
 if(depth==0){ctr2[2]++;return finalQ(t,sites,T,I(S/128,S),14,i,count);}
 L m=(r.l+r.r)/2;
 return extra(q,sites,I(r.l,m),depth-1,i,n)||extra(q,sites,I(m,r.r),depth-1,i,n);
}
bool extend_flag;
bool pos(Test &q,V *sites,I r,int depth,int i){
 V P=sites[1-i],W=sites[5+i],d=W-P;
 V C=P+d*(sq(r)/2)+rot(d)*((i?-r:r)*rt(1-sq(r)/4));
 Test t=q; int n=N0+6*i;
 for(int j=0;j<7;j++)if(j!=5+i){
  I z=j==1-i?sq(r):norm(C-sites[j]);
  if((j==3-i||j==i)&&!(1<z||z<1))z=t.M[BP];
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(i){
  I z=norm(C-sites[7]);
  I d2=1+rt(t.M[BP]*t.M[FQ]);
  if(z<d2||d2<z)return false;
  z=t.M[BP];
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
  return pos(t,sites,I(S/128,S),14,1);
 }
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1,i)||pos(q,sites,I(m,r.r),depth-1,i);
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
 if(1<3*a*b)return 1;
 if(w<h)return 1;
 for(int i=0;i<N0;i++)if(16384*m[i]<I(1)||I(1)<m[i]||m[i]+rt(3*m[i])<a*b)return 1;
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
 extend_flag=depth>=14;if(depth>=7){
 V X{a/2,-la},W=X+V{-w*cw,w*sw},Z=X+V{h*ch,h*sh};
 V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,W,Z,{},{}};
 if(!pos(q,sites,I(S/128,S),depth+2,0))return 4;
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
 printf("single: bounds %lld chain %lld reached depth %lld\n",trials[0],trials[1],trials[2]);fflush(stdout);assert(ct[0]==0);
}
}
int main(){joint::verify();}
