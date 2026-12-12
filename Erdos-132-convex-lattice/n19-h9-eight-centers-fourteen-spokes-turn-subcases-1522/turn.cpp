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
constexpr int N=40;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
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
  for(int i=0;i<N0;i++)if((LL(max(L(0),m[i].r))<<(2*(7-l[i])))<S)return 3;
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

using Box=array<I,3>;
int mode,at;
V sites[12];
I l(I z){return rt(1-sq(z)/4);}
I low;
bool outside(Test &q,V *sites,V U,int nslots){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r<q.M[b].r;});
 I lows[7];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<7||lows[0].l<=0)return true;
 auto viable=[&](I a,bool high){
    for(I x:lows)if(!(a<x||x<a))return true;
    return high&&!(a<1||1<a);
 };
 int n=0;
 I base=rt(norm(sites[6]-sites[5]));
 if(base.l<=0)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(sites[6]-sites[5]))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(sites[6]-sites[5])*(I(1)/base);V W=sites[5]+dir*h+rot(dir)*(sig*x);
       if(!viable(norm(W-U),true))continue;
       bool ok=true;
       for(int i:{0,1,2,3,4})if(!viable(norm(W-sites[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=8)return true;
    }
 }
 return false;
}
long long palette;



I T,PP;
bool extend(Test& q,int n,I r,int depth){
 int id=mode==2?3:1;
 int first=n;V A=sites[id],V0=sites[4-id]-A;
 V U=A+(V0*(1-sq(r)/2)+rot(V0)*(r*l(r)));
 Test t=q;
 for(int i=0;i<8;i++)if(i!=id){
    I y=norm(U-sites[i]);
    if(y<low||16384*y<1||1<y)return false;
    assert(n<N);t.M[n++]=y;
 }
 if(filter(t,n))return false;
 if(!depth)return true;
 L k=(r.l+r.r)/2;
 return extend(t,first,I(r.l,k),depth-1)||extend(t,first,I(k,r.r),depth-1);
}
bool aux(Test& q,int n,I r,int depth){
 if(r<T)return false;
 r.l=max(r.l,T.l);
 int first=n;V E=sites[4];I k=(r-PP/r)/2;
 V U=(E*k-rot(E)*rt(1-sq(k)))*r;
 Test t=q;
 for(int i=0;i<7;i++)if(i!=4){
    I y=i==0?sq(r):norm(U-sites[i]);
    if(i==2) {if(mode>=2){if(y<1||1<y)return false; continue;}}
    if(y<low||16384*y<1||1<y)return false;
    if(i==0)t.edge(7,n);
    assert(n<N);t.M[n++]=y;
 }
 if(filter(t,n))return false;
 if(!depth){
    if(mode==1&&at>=13&&!outside(t,sites,U,n)){palette++;return false;}
    if(mode>=2&&at>=10){sites[7]=U;return extend(t,n,I(-S,S),at+1);}
    return true;
 }
 L j=(r.l+r.r)/2;
 return aux(t,first,I(r.l,j),depth-1)||aux(t,first,I(j,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;if(280<1000*p)return 1;
 I L=l(a-b),la=l(a);
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la};
 I d=p/(2*g);if(1<2*d)return 1;d.r=min(d.r,S/2);T=2*d;PP=p;I W2=1+p/2-sq(g)/4-sq(d);if(W2<0)return 1;I W=rt(W2);
 V v=(F*(-g/2-d)+rot(F)*W)*(I(1)/(1+p));
 I r=(g-d)/(l(g)+W);
 V E=F+v*g,H=(v+rot(v)*r)*(-d);
 Test q;I *m=q.M;int n=0;
 low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 I t=(2*a-b)/(4*(L+la));
 m[n++]=sq(a);m[n++]=sq(b);m[n++]=sq(b)*(I(1)/4+sq(t));q.edge(2,1);
 m[n++]=sq(g);
 for(V x:{E-P,E-Q,E-X,H-B,H-P,H-Q,H-X})m[n++]=norm(x);
 m[4]=1+a*(a-2*E.x);m[5]=sq(b)+sq(g)+2*b*g*v.x; m[6]=sq(g*v.x+b/2)+sq(g*v.y-b*t);
 m[7]=sq(d)*(1+sq(r));q.edge(7,8);m[8]=m[7]+a*(a-2*H.x);
 m[9]=1+m[7]-2*dot(H,Q);m[10]=1+m[7]-2*dot(H,X);
 for(int i=0;i<n;i++)if(m[i]<low)return 1;
 if(int j=filter(q,n))return j;
 bool viable=false;
 for(int d:{-1,0,1}){
    Test t=q;
    if(d<0){t.edge(0,3);t.edge(7,2);}
    if(d>0){t.edge(3,0);t.edge(2,7);}
    if(!d){if(g<a||a<g||1<sq(a)+a*b+sq(b))continue;t.edge(1,4);t.edge(8,9);}
    if(!filter(t,n)){viable=true;break;}
 }
 if(!viable)return 2;
 at=depth;if(depth>=8){
  sites[0]=B;sites[1]=P;sites[2]=F;sites[3]=Q;sites[4]=E;sites[5]=X;sites[6]=H;
  if(!aux(q,n,mode>=2?T:I(S/128,S),mode>=2?0:depth+1))return 4;

 }
 return 0;
}
int main(){
 for(mode=1;mode<=3;mode++){
  long long ct[5]{};palette=0;
  run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,16,test,ct);
  printf("%d: %lld %lld %lld %lld %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);
  printf("palette %lld\n",palette);fflush(stdout);assert(!ct[0]);
 }
}
