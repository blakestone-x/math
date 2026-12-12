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
enum{BP,FQ,FX,U1,U2,U3,U4,V1,V2,V3,V4,ZW,N0,N=31};
static_assert(N<=32 && sizeof(unsigned)>=4);

// M: squared length intervals.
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
// One four-variable block and its twelve low lengths.
using Box=array<I,4>;
long long ctr[4]{};
long long ctr2[4]{};
bool opp(Test &q,V *sites,I r,int d,int mode){
 bool real=mode==0;
 V P=sites[mode==2?2:3],Y=sites[8],U=Y-(Y-P)*(sq(r)/2)-rot(Y-P)*((mode==2?-r:r)*rt(1-sq(r)/4));
 Test t=q;int n=N0+6;
 for(int j=0;j<8;j++)if(j!=(mode==2?2:3)&&(j!=2||!real)){
  I z=norm(U-sites[j]);
  if(16384*z<1||1<z){ctr2[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ctr2[1]++;return false;}
 if(d==0){
 I h=t.M[V1],w=t.M[U1];I m=I(57)/200;
 if(h<sq(I(1)/2) && w<sq(I(4)/5)){
 I per=rt(h)+rt(w)+(w<sq(I(1)/2)?8:7)*m;
 if(I(22)/7<per){
 t.M[n++]=I(0,sq(m).r);
 if(t.check(n)){ctr2[3]++;return false;}
 }}
 ctr2[2]++;return true;}
 L m=(r.l+r.r)/2;
 return opp(q,sites,I(r.l,m),d-1,mode)||opp(q,sites,I(m,r.r),d-1,mode);
}
bool pos(Test &q,V *sites,I r,int depth,int i){
 V P=sites[1-i],W=sites[5+i],d=W-P;
 V C=P+d*(sq(r)/2)+rot(d)*((i?-r:r)*rt(1-sq(r)/4));
 Test t=q; int n=N0;
 for(int j=0;j<7;j++)if(j!=5+i){
  I z=j==1-i?sq(r):norm(C-sites[j]);
  if(16384*z<1||1<z){ctr[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ctr[1]++;return false;}
 if(depth==0){ctr[2]++;sites[7]=C;int count=0;
 if(opp(t,sites,I(0),0,0))count++;
 if(opp(t,sites,I(0,2*S),12,1))count++;
 if(count==0)return false;
 return count==2 || opp(t,sites,I(0,2*S),12,2);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1,i)||pos(q,sites,I(m,r.r),depth-1,i);
}
int test(Box box,int depth){
 auto [x,y,h,w]=box;

 I a=x,b=y,L=rt(1-sq(a-b)/4);
 I la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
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
 if(depth>=7){
 V X{a/2,-la},W=X+V{-w*cw,w*sw},Z=X+V{h*ch,h*sh};
 V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,W,Z,{},{a/2,-L+lb}};
 if(!pos(q,sites,I(S/128,S),depth+2,0)&&!pos(q,sites,I(S/128,S),depth+2,1))return 4;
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
 run({I(0,S),I(0,S),I(0,S),I(0,S)},0);
 printf("full: open %lld bounds/order %lld chain %lld gap %lld extension %lld\n",
        ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld sent to opposite %lld\n",ctr[0],ctr[1],ctr[2]);
 printf("opposite: bounds %lld chain %lld reached depth %lld perimeter %lld\n",ctr2[0],ctr2[1],ctr2[2],ctr2[3]);
 assert(ct[0]==0);
}
