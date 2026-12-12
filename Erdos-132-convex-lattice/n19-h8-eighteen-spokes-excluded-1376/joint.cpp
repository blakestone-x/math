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
enum{BP,FQ,FX,PY,XY,U1,U2,U3,U4,U5,V1,V2,V3,V4,V5,ZW,N0,N=31};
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
// One four-variable block and its sixteen low lengths.
using Box=array<I,4>;
int test(Box box,I *out=nullptr){
 auto [x,y,h,w]=box;

 I a=x,b=y,p=a*b,L=rt(1-sq(a-b)/4);
 I la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4),R=la+lb-L;
 I K=(1+R)*(I(1)/2-p/(8*(1+la)*(1+lb)))/(L+la+lb-1);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));m[PY]=sq(a)*(I(1)/4+sq(ty));m[XY]=1-p*K;
 q.edge(FX,FQ);q.edge(PY,BP);
 I al=rt(1-sq(w)/4),be=rt(1-sq(h)/4);
 I cw=la*al-a*w/4,sw=(la*w+a*al)/2;
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[U1]=sq(w);m[U2]=1-2*a*w*cw;m[U3]=m[FX]+sq(w)+b*w*(cw+2*tx*sw);m[U4]=m[FX]+sq(w)+b*w*(-cw+2*tx*sw);m[U5]=m[XY]-w*(2*R*sw-w);
 m[V1]=sq(h);m[V2]=1-2*a*h*ch;m[V3]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[V4]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);m[V5]=m[XY]-h*(2*R*sh-h);m[ZW]=sq(w)+sq(h)+2*w*h*(cw*ch-sw*sh);
 q.edge(U4,U3);q.edge(V3,V4);
 q.compare(U3,U1,cw+2*tx*sw);
 q.compare(V4,V1,ch+2*tx*sh);
 q.compare(U5,XY,w-2*R*sw);
 q.compare(V5,XY,h-2*R*sh);
 if(out){copy(m,m+N0,out);return 0;}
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
 return 0;
}

#include <vector>
#include <map>
map<pair<L,L>,vector<Box>> joinable;
long long ct[4]{};
void run(Box box,int depth){
 int r=test(box);
 if(r||depth==0){ct[r]++;if(!r)joinable[{box[0].l,box[1].l}].push_back(box);return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,depth-1);
 }
}
V wing(I a,I t){
 I l=rt(1-sq(a)/4),k=rt(1-sq(t)/4);
 return V{l*k-a*t/4,(l*t+a*k)/2}*t;
}
long long extra[3]{};
bool possible(I *m,V *sites,I r,int depth,bool up=false,V lower={}){
 V P=sites[up?2:1],W=sites[up?8:6],d=W-P;
 V C=P+d*(sq(r)/2)+rot(d)*((up?-r:r)*rt(1-sq(r)/4));
 I u[41];
 copy(m,m+N,u);
 int len=N;
 for(int j=0;j<10;j++)if(j!=(up?8:6)){
  u[len]=j==(up?2:1)?sq(r):norm(C-sites[j]);
  // Only CQ (corner 3) or EB (corner 0) may also be unit.
  // If the interval meets one, omit it from the low-rank test.
  if(j==(up?0:3) && u[len].l<=S && S<=u[len].r)continue;
  if(16384*u[len]<I(1)||I(1)<u[len]){extra[0]++;return false;}len++;
 }
 if(up&&16384*norm(C-lower)<I(1)){extra[0]++;return false;}
 sort(u,u+len,[](I a,I b){return a.r<b.r;});
 int count=0;L prev=-1;
 for(int j=0;j<len;j++)if(u[j].l>prev){prev=u[j].r;if(++count>7){extra[1]++;return false;}}
 if(depth==0){extra[2]++;return up || possible(m,sites,I(0,S),14,true,C);}
 L mid=(r.l+r.r)/2;
 return possible(m,sites,I(r.l,mid),depth-1,up,lower)||possible(m,sites,I(mid,r.r),depth-1,up,lower);
}
int both(Box x,Box y,bool sw){
 Test q;I *m=q.M,t[N0];
 test(x,m);test(y,t);
 copy(t+U1,t+N0,m+N0);
 I a=x[0],b=x[1],r=rt(1-sq(a)/4)+rt(1-sq(b)/4)-rt(1-sq(a-b)/4);
 for(int i=0;i<2;i++)for(int j=0;j<2;j++){
  auto p=wing(a,x[2+i]),z=wing(b,y[2+j]);
  m[27+i*2+j]=sq(r-p.y-z.y)+sq((i^j^sw)?p.x-z.x:p.x+z.x);
 }
 for(int i=27;i<N;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(N))return 2;
 I l=rt(1-sq(a-b)/4);
 V X{a/2,-rt(1-sq(a)/4)},Y=X+V{0,r};
 V W=wing(a,x[3]),Z=wing(a,x[2]),U=wing(b,y[2+sw]),V0=wing(b,y[3-sw]);
 V sites[10]={{0,0},{a,0},{(a+b)/2,-l},{(a-b)/2,-l},X,Y,X+V{-W.x,W.y},X+Z,Y-U,Y+V{V0.x,-V0.y}};
 if(possible(m,sites,I(0,S),14))return 0;
 for(auto &z:sites)z.x=a-z.x;
 swap(sites[0],sites[1]); swap(sites[2],sites[3]);
 swap(sites[6],sites[7]); swap(sites[8],sites[9]);
 if(!possible(m,sites,I(0,S),14))return 3;
 return 0;
}
int main(){
 run({I(0,S),I(0,S),I(0,S),I(0,S)},11);
 printf("side: joinable, bounds, chain, gaps:");for(auto z:ct)printf(" %lld",z);puts("");
 long long c[4]{};
 for(auto &[key,v]:joinable){
 auto [a,b]=key;if(a>b)continue;
 auto it=joinable.find({b,a});if(it==joinable.end())continue;
 for(auto x:v)for(auto y:it->second)for(bool sw:{false,true}){
 int d=both(x,y,sw);c[d]++;
 assert(d);
 }
 }
 printf("joined: unresolved, bounds, chain, extended:");for(auto z:c)printf(" %lld",z);puts("");
 printf("center intervals: bounds, chain, completed:");for(auto z:extra)printf(" %lld",z);puts("");
 assert(c[0]==0);
}
