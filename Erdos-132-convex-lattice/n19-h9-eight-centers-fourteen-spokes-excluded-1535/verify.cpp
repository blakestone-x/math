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
I l(I z){return rt(1-sq(z)/4);}
V turn(V v,I x){return v*(1-sq(x)/2)+rot(v)*(x*l(x));}
I chord(V v){I z=rt(norm(v));return I(max(z.l,S/128),min(z.r,S));}

I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}

bool outside(Test &q,V *sites,int nslots){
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
 I base=rt(norm(sites[9]-sites[8]));
 if(base.l<S/256)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(sites[9]-sites[8]))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(sites[9]-sites[8])*(I(1)/base);V W=sites[8]+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};
       
       bool ok=true;
       for(int i:{0,1,2,3,4,5})if(!viable(norm(W-sites[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=8)return true;
    }
 }
 return false;
}

namespace wing {
V p[10];
I low,pp;
int mode,at;
bool extra(Test &q,int n,I z,int depth,int id){
 V W=p[id]+turn(p[(id+2)%4]-p[id],z);
 Test t=q;int m=n;
 for(int i:{0,1,2,3,4,5,8,9})if(i!=id){
   I a=norm(W-p[i]);if(1<a||a<low||16384*a<1)return false;
   t.M[m++]=a;
 }
 if(t.check(m))return false;
 if(!depth)return !filter(t,m)&&(at<12||outside(t,p,m));
 L x=(z.l+z.r)/2;return extra(q,n,I(z.l,x),depth-1,id)||extra(q,n,I(x,z.r),depth-1,id);
}
bool extend(Test &q,I g,int depth){
 Test t=q;int n=7;
 V v=p[9]-p[2];
 V dir=v*(g/2)+rot(v)*(l(g)*(mode?1:-1));
 V E=p[2]+dir*g;
 for(int i:{0,1,2,3,8}){
   I a=i==2?sq(g):norm(E-p[i]);if(1<a||a<low||16384*a<1)return false;
   t.M[n++]=a;
 }
 if(t.check(n))return false;
 I h=g;
 if(mode){h=chord(E-p[3]);dir=(E-p[3])*(I(1)/h);}
 I co=(h-pp/h)/2;
 if(co< -1||1<co)return false;
 co=I(max(-S,co.l),min(S,co.r));
 V U=p[2+mode]+dir*co+rot(dir)*((mode?-1:1)*rt(1-sq(co)));
 U={cap(U.x),cap(U.y)};
 for(int i:{0,1,2,3,8,9})if(i!=2+mode){
   I a=norm(U-p[i]);if(1<a||a<low||16384*a<1)return false;
   t.M[n++]=a;
 }
 if(t.check(n))return false;
 if(depth==0){
    if(filter(t,n))return false;
    if(at<9)return true;
    p[4]=E;p[5]=U;
    if(mode)return extra(t,n,I(-S,S),at,2);
    return extra(t,n,I(-S,S),at,1)||extra(t,n,I(-S,S),at,3);
 }
 L x=(g.l+g.r)/2;return extend(q,I(g.l,x),depth-1)||extend(q,I(x,g.r),depth-1);
}
int test(Box b0,int depth){
 auto [a,b,d]=b0; pp=a*b;
 if((mode?172:210)<1000*pp)return 1;
 I L=l(a-b),la=l(a),lb=l(b);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[0]=sq(a);m[1]=sq(b);m[2]=sq(b)*(I(1)/4+sq(tx));I y=sq(a)*(I(1)/4+sq(ty));
 q.edge(2,1);
 I al=l(d),cd=lb*al-b*d/4,sd=(lb*d+b*al)/2;
 m[3]=1-2*b*d*cd;
 m[4]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[5]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[6]=sq(R)+sq(d)-2*d*R*sd;
 q.edge(4,5);
 low=sq(pp/(rt(1+pp-I(1)/4)+rt(1-I(1)/4)));
 for(int i=0;i<7;i++)if(m[i]<low)return 1;
 if(int r=filter(q,7))return r;
 at=depth;
 if(depth>=6){
   p[0]={0,0};p[1]={a,0};p[2]={(a+b)/2,-L};p[3]={(a-b)/2,-L};p[8]={a/2,-la};p[9]={a/2-d*cd,-L+lb-d*sd};
   if(!extend(q,I(S/128,S),depth+1))return 4;
 }
 return 0;
}

void verify(){
 for(mode=0;mode<2;mode++){
   long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(0,2*S)},0,14,test,ct);
   printf("wing%d: %lld %lld %lld %lld %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);
   fflush(stdout);assert(ct[0]==0);
 }
}
}
namespace arms {
V p[10];
I low,pp;int at;
bool arm(Test &q,int n,I g,int depth,int stage){
 int A=stage?5:0,T=stage?2:3;
 V v=p[A]-p[T]; I u=(g+pp/g)/2;
 if(1+pp<sq(u))return false;
 V w=(v*u+rot(v)*((stage?1:-1)*rt(1+pp-sq(u))))*(I(1)/(1+pp));
 V E=p[T]+w*g;
 V Y=p[T]+w*(g/2)+rot(w)*((stage?-1:1)*l(g));
 Test t=q;int m=n;
 for(int i=0;i<6+stage;i++)if(i!=A){
   I y=i==T?sq(g):norm(E-p[i]);if(1<y||y<low||16384*y<1)return false;
   t.M[m++]=y;
 }
 for(int i=0;i<6+stage;i++)if(i!=T){
   I y=norm(Y-p[i]);if(1<y||y<low||16384*y<1)return false;
   t.M[m++]=y;
 }
 if(stage)for(V X:{E,Y}){
   I y=norm(X-p[8]);if(1<y||y<low||16384*y<1)return false;
   t.M[m++]=y;
 }
 if(t.check(m))return false;
 if(!depth){
   p[6+stage]=E;p[8+stage]=Y;
   if(filter(t,m))return false;
   if(!stage)return at<8||arm(t,m,I(S/128,S),at+1,1);
   return at<12||outside(t,p,m);
 }
 L x=(g.l+g.r)/2;return arm(q,n,I(g.l,x),depth-1,stage)||arm(q,n,I(x,g.r),depth-1,stage);
}
int test(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;pp=p;if(172<1000*p)return 1;
 I h=p/g;if(1<h||128*h<1)return 1;h=I(max(S/128,h.l),min(S,h.r));
 I L=l(a-b);
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L};
 V v=((Q-P)*((g+h)/2)+rot(Q-P)*l(g-h))*(I(1)/(1+p));
 V K=P+v*g,R=Q-v*h;
 low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 Test t;I *m=t.M;int n=0;
 m[n++]=sq(a);m[n++]=sq(b);m[n++]=sq(g);m[n++]=sq(h);
 m[n++]=sq(a)+sq(g)+2*a*g*v.x;
 m[n++]=sq(b)+sq(h)+2*b*h*v.x;
 m[n++]=1-p-2*a*h*v.x;m[n++]=1-p-2*b*g*v.x;

 for(int i=0;i<n;i++)if(m[i]<low)return 1;
 if(int j=filter(t,n))return j;
 at=depth;
 if(depth>=5){
   arms::p[0]=B;arms::p[1]=P;arms::p[2]=K;arms::p[3]=F;arms::p[4]=Q;arms::p[5]=R;
   if(!arm(t,n,I(S/128,S),depth+1,0))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,14,test,ct);
 printf("arms: %lld %lld %lld %lld %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(ct[0]==0);
}
}
int main(){wing::verify();arms::verify();}
