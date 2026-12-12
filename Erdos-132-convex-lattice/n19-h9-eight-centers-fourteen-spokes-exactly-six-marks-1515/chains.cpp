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
int which,mode,at;
V sites[12];
I l(I z){return rt(1-sq(z)/4);}
I low,D0;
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
 I base=rt(norm(sites[7]-sites[6]));
 if(base.l<=0)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(sites[7]-sites[6]))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(sites[7]-sites[6])*(I(1)/base);V W=sites[6]+dir*h+rot(dir)*(sig*x);
       if(!viable(norm(W-U),false))continue;
       bool ok=true;
       for(int i:{0,1,2,3,4,5})if(!viable(norm(W-sites[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=7)return true;
    }
 }
 return false;
}
long long palette;

bool aux(Test& q,int n,int idx,I g,int depth){
 int centers[4][3]={{3,2,-1},{3,2,-1},{3,5,-1},{4,2,5}};
 int cen=centers[mode][idx],last=(mode==3?7:8)+idx;
 int first=n;V C=sites[cen],V0=sites[cen<3?cen+3:cen-3]-C;
 assert(D0.l>0);
 V U=C+(V0*(1-sq(g)/2)+rot(V0)*(g*l(g)))*(mode==1&&idx==1?I(1):I(1)/D0);
 Test t=q;
 for(int i=0;i<last;i++)if(i!=cen){
    I y=norm(U-sites[i]);
    if(mode==1&&i==2){if(y<1||1<y)return false;continue;}
    if(y<low||16384*y<1||1<y)return false;
    assert(n<N);t.M[n++]=y;
 }
 if(filter(t,n))return false;
 if(!depth){
    if(last>=8&&!(mode==1&&idx==1)&&!outside(t,sites,U,n)){palette++;return false;}
    if(idx<2&&(mode!=3||at>=10+2*idx)&&centers[mode][idx+1]>=0){
      sites[last]=U;return aux(t,n,idx+1,I(-S,S),13);
    }
    return true;
 }
 L r=(g.l+g.r)/2;
 return aux(t,first,idx,I(g.l,r),depth-1)||aux(t,first,idx,I(r,g.r),depth-1);
}
int test(Box box,int depth){
 auto [h,u,v]=box;
 I a=h,b=h*u*v,c=h*u,d=h*v;
 if(which==1)swap(a,b);
 if(which==2||which==3){swap(a,c);swap(b,d);}
 if(which==3)swap(c,d);
 I p=a*b;if((mode==0?43<250*p:1<6*p)||2*a<b||(mode==1&&2*d<c)||(mode==2&&2*c<d)||128*h*u*v<1)return 1;
 I D=rt(1+p),t=(a+b)/(2*D),w=(c+d)/(2*D),r=rt(1-sq(a-b)/4)/D,z=rt(1-sq(c-d)/4)/D;
 D0=D; V e{t,r},f{w,-z},P{0,0},Q{D,0},B=e*a,F=Q-e*b,G=f*c,H=Q-f*d;
 

 V X=P+e*(a/2)-rot(e)*l(a);
 Test q;I *s=q.M;int n=0;
 low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 for(I x:{a,b,c,d})s[n++]=sq(x);
 for(V x:{B-G,B-H,F-G,F-H,F-X,Q-X,G-X,H-X})s[n++]=norm(x);

 V W=Q-f*(d/2)-rot(f)*l(d);
 if(mode==2){
    W=P+f*(c/2)+rot(f)*l(c);
    for(V x:{B-W,Q-W,F-W,H-W,X-W})s[n++]=norm(x);
 }else if(mode!=3)for(V x:{B-W,P-W,G-W,F-W,X-W})s[n++]=norm(x);
 for(int i=0;i<n;i++)if(s[i]<low)return 1;
 if(int j=filter(q,n))return j;
 at=depth;if(depth>=7){
  sites[0]=B;sites[1]=P;sites[2]=G;sites[3]=F;sites[4]=Q;sites[5]=H;sites[6]=X;sites[7]=W;
  if(!aux(q,n,0,I(-S,S),depth+2))return 4;
 }
 return 0;
}
int main(){for(mode=0;mode<4;mode++)
 for(which=0;which<4;which++){
   long long ct[5]{};palette=0;
   run(Box{I(S/128,S),I(0,S),I(0,S)},0,13,test,ct);
   printf("%d %d: %lld %lld %lld %lld %lld\n",mode,which,ct[0],ct[1],ct[2],ct[3],ct[4]);printf("palette %lld\n",palette);fflush(stdout);assert(!ct[0]);
 }
}
