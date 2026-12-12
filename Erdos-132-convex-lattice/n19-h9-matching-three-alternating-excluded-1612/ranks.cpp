#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
#include <vector>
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

bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
int ranktest(I m2,I *lows,int n){
 L upper=m2.r;
 for(int i=0;i<n;i++)upper=min(upper,lows[i].r);

 for(int r=1;r<=6;r++){
   L next=min(4*upper,S);
   for(int i=0;i<n;i++)if(lows[i].l>upper)next=min(next,lows[i].r);
   upper=next;
 }
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}

I half=I(1)/2;
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;


I g=rt(3)*half;
int mode,ac;
constexpr int dep=16;
long long leaves,opens,scans;
bool possible(I p,I x,I y,I z,int depth){
 if(!(ac&1))y=x;
 if(!(ac&2))z=y;
 if(((ac&1)&&y.l>=x.r)||((ac&2)&&z.l>=y.r))return false;
 if(mode&4)swap(y,z);
 I u[3]={half+x,half+(mode&1?-y:y),half+(mode&2?-z:z)};
 V C[6]={{0,0},{},{1,0},{},{half,-g},{}},J[6];
 I low[40];
 for(int i=0;i<3;i++){
    I h=rt(1+p-sq(u[i]-half))-g;
    V v={u[i],h};
    low[2*i]=norm(v);low[2*i+1]=sq(1-u[i])+sq(h);
    C[2*i+1]=C[2*i]+(i==0?v:v*(-half)+rot(v)*(i==1?-g:g));
 }
 for(int i=0;i<3;i++)low[6+i]=norm(C[2*i+1]-C[(2*i+3)%6]);
 for(int i=0;i<9;i++)if(!clip(low[i],T,S))return false;
 if(ranktest(I(T,S),low,9))return false;
 int mask=0;
 int I0=1,I2=2+((mode&1)?0:1),I4=4+((mode&2)?0:1);
 if(mode&4)swap(I2,I4);
 int order[7],r0=0;
 order[r0++]=I0;
 if(ac&1)order[r0++]=I2;
 if(ac&2)order[r0++]=I4;
 for(int i=r0-1-!(ac&4);i>=0;i--)order[r0++]=order[i]^1;
 order[r0++]=8;
 auto excess=[&](int n){
   I f[48];int m=0;
   for(int i=0;i<n;i++){
    bool fit=false;
    for(int j=0;j<r0;j++)if(low[i].l<=low[order[j]].r&&low[i].r>=low[order[j]].l){fit=true;break;}
    if(!fit)f[m++]=low[i];
   }
   L R=-1;
   for(int j=r0;j<=7;j++){
    L b=S+1;
    for(int i=0;i<m;i++)if(f[i].l>R)b=min(b,f[i].r);
    if(b==S+1)return false;
    R=b;
   }
   return true;
 };
 if(excess(9))return false;
 for(int k=0;k<6;k++){
    int j=(k+1)%6;
    V E=(C[j]-C[k])*(I(1)/rt(low[k]));
    if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return false;
    J[k]=(C[k]+C[j])*half-rot(E)*rt(1-low[k]*half*half);
    int r=9;bool ok=true;
    for(int i=0;i<6;i++)if(i!=k&&i!=j){
     low[r]=norm(C[i]-J[k]);if(!clip(low[r++],T,S)){ok=false;break;}
    }
    if(ok&&!ranktest(I(T,S),low,r)&&!excess(r))mask|=1<<k;
 }
 if(__builtin_popcount(mask)<3)return false;
 for(int m=7;m<64;m++)if((mask&m)==m&&__builtin_popcount(m)==3){
  int r=9;bool ok=true;
  for(int i=0;i<6;i++)if(m>>i&1){
    for(int k=0;k<6;k++)if(k!=i&&k!=(i+1)%6)low[r++]=norm(C[k]-J[i]);
    for(int k=0;k<i;k++)if(m>>k&1){
      I t=norm(J[i]-J[k]);if(t.l>S||t.r<T)ok=false;
      if(t.r<S){low[r++]=t;}
    }
  }
  for(int i=9;i<r;i++)if(!clip(low[i],T,S))ok=false;
  if(!ok||ranktest(I(T,S),low,r)||excess(r))continue;
  if(depth<9)return true;
  for(int l=0;l<6;l++){
   auto can=[&](auto&&self,I h,int q)->bool{
    scans++;
    if(h.r<S/256||sq(h).l>norm(J[l]-J[(l+5)%6]).r)return false;
    V Z=C[l]+turn(J[l]-C[l],h);
    for(int i=0;i<6;i++)if(norm(Z-J[i]).r<T/4)return false;
    int rr=r;
    for(int i=0;i<6;i++)if(i!=l)low[rr++]=norm(C[i]-Z);
    for(int i=0;i<6;i++)if(m>>i&1)low[rr++]=norm(J[i]-Z);
    for(int i=r;i<rr;i++)if(!clip(low[i],T,S))return false;
    if(ranktest(I(T,S),low,rr)||excess(rr))return false;
    if(q>=depth)return true;
    L v=(h.l+h.r)/2;
    return self(self,I(h.l,v),q+1)||self(self,I(v,h.r),q+1);
   };
   if(can(can,I(0,2*S),0))return true;
  }
 }
 return false;
}
void go(I p,I x,I y,I z,int d){
 if(!possible(p,x,y,z,d)){leaves++;return;}
 if(d==dep){
   if(++opens<4)printf("open %.10f %.10f %.10f %.10f\n",p.l/double(S),x.l/double(S),y.l/double(S),z.l/double(S));
   return;
 }
 auto halves=[](I a,bool divide){
    if(!divide)return vector<I>{a};
    L t=(a.l+a.r)/2;
    return vector<I>{I(a.l,t),I(t,a.r)};
 };
 for(I P:halves(p,true))
 for(I X:halves(x,ac!=0))
 for(I Y:halves(y,(ac&1)&&ac!=1))
 for(I Z:halves(z,ac>=6))go(P,X,Y,Z,d+1);
}
int main(){
 for(ac=0;ac<8;ac++)for(mode=0;mode<((ac&2)?8:4);mode++){
   scans=leaves=opens=0;
   go(I(0,S/3+1),I(0,ac?S/2:0),I(0,ac==1?0:S/2),I(0,(ac&4)?S/2:0),0);
   printf("ac %d mode %d leaves %lld open %lld scans %lld\n",ac,mode,leaves,opens,scans);fflush(stdout);
   assert(!opens);
 }
}
