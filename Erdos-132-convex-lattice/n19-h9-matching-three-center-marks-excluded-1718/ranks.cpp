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
using Box=array<I,4>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2,I p){
 L upper=d2.r;
 L tiny=max({T,d2.l/16384,sq(p).l/4});
 for(int i=0;i<n;i++){
  low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,d2.r);
  if(low[i].l>low[i].r)return true;
  upper=min(upper,low[i].r);
 }
 for(int j=1;j<7;j++){
  L u=min(d2.r,4*upper);
  for(int i=0;i<n;i++)if(low[i].l>upper)u=min(u,low[i].r);
  upper=u;
 }
 if(upper*4<d2.l)return true;
 for(int i=0;i<n;i++)if(low[i].l>upper)return true;
 return false;
}



int test(Box box,int depth){
 auto [v,t,h,z]=box;
 I p=v*t;
 if(p.l>S/4)return 1;
 p.r=min(p.r,S/4);
 I d2=1-p,d=rt(d2);
 if(d<v||d<t)return 1;
 I j=(v+t)/2,k=rt(1-sq(j));
 V e{j,k},f{1-sq(h)/2,h*l(h)},g=f*(1-sq(z)/2)+rot(f)*(z*l(z));
 if(e.y<f.y||f.x<e.x)return 1;
 V B{0,0},F{1,0},P=e*v,Q=F-e*t,E=f*d,A=E-g;
 if(A.y.l>0)return 1;
 V c[6]={B,P,E,F,Q,A};
 I low[48]={sq(v),norm(P-E),sq(p/(1+d))+d*sq(h),sq(t),norm(Q-A),sq(p/(1+d))+d*sq(z),norm(E-Q),norm(F-A),norm(P-A)};
 if(bad(low,9,d2,p))return 2;
 V Y[6];I list[6][4];int good=0;
 for(int i:{0,3,2,5,1,4}){
  int j=(i+1)%6;
  I r=low[i];V u;
  if(i==0)u=e;else if(i==3)u=e*(-1);else u=(c[j]-c[i])*(I(1)/rt(r));
  V y=Y[i]=(c[i]+c[j])*(I(1)/2)-rot(u)*rt(d2-r/4);
  int n=9;
  for(int a=0;a<6;a++)if(a!=i&&a!=j)low[n++]=norm(y-c[a]);
  if(bad(low,n,d2,p))continue;
  good|=1<<i;
  copy(low+9,low+13,list[i]);
 }
 if(__builtin_popcount(good)<3)return 3;

 for(int i=0;i<6;i++)if(good>>i&1){
  copy(list[i],list[i]+4,low+9);
  for(int j=i+1;j<6;j++)if(good>>j&1){
   if(i==0&&j==3)continue;
   copy(list[j],list[j]+4,low+13);
   low[17]=norm(Y[i]-Y[j]);
   if(bad(low,18,d2,p))continue;
   for(int a=j+1;a<6;a++)if(good>>a&1){
    if(a==3&&i==0||a==5&&(i==2||j==2))continue;
    copy(list[a],list[a]+4,low+18);
    low[22]=norm(Y[a]-Y[i]);low[23]=norm(Y[a]-Y[j]);
    if(bad(low,24,d2,p))continue;
    auto possible=[&](int n,int r1,int r2,int r3,int r4){
    uint64_t todo=(1LL<<n)-1;
    L H=0;
    for(int k=0;k<7;k++){
     L e=k?min(d2.r,4*H):d2.r;
     for(uint64_t z=todo;z;z&=z-1)e=min(e,low[__builtin_ctzll(z)].r);
     uint64_t left=todo;
     if(todo>>r1&1)left&=~(1<<r2);
     if(todo>>r3&1)left&=~(1<<r4);
     for(uint64_t z=left;z;z&=z-1){
      int j=__builtin_ctzll(z);
      if(low[j].l<=e)todo&=~(1LL<<j);
     }
     H=e;
    }
    return !todo&&4*H>=d2.l;
    };
    auto goodrank=[&](int n){
      return possible(n,0,2,0,5)||possible(n,0,2,3,2)||possible(n,3,5,0,5)||possible(n,3,5,3,2);
    };
    if(!goodrank(24))continue;
    if(depth>=9){
      bool cover=false;
      for(int l0=0;l0<6&&!cover;l0++){
       V p0=c[l0],q0=c[(l0+3)%6]-p0;
       auto extend=[&](auto&& self,I r,int k)->bool{
        V Y0=p0+(q0*(1-sq(r)/2)+rot(q0)*(r*l(r)))*d;
        int n=24;
        for(int s=0;s<6;s++)if(s!=l0)low[n++]=norm(Y0-c[s]);
        for(int s:{i,j,a})low[n++]=norm(Y0-Y[s]);
        if(bad(low,n,d2,p)||!goodrank(n))return false;
        if(!k)return true;
        L mid=(r.l+r.r)/2;
        return self(self,I(r.l,mid),k-1)||self(self,I(mid,r.r),k-1);
       };
       cover=extend(extend,I(-S,S),depth+2);
      }
      if(!cover)continue;
    }
    return 0;
   }
  }
 }
 return 4;
}
constexpr int lim=13;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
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
 I a(S/256,S),b(0,S);
 run({a,a,b,b},0);
 printf("open %lld bounds %lld hull %lld slots %lld triples %lld\n",totals[0],totals[1],totals[2],totals[3],totals[4]);
 fflush(stdout);
 assert(totals[0]==0);
}
