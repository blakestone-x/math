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
bool possible(V v){I y=norm(v);return !(16384*y<1||1<y);}
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}
V j(V a,V b){I z=chord(b-a);V x=(a+b)*(I(1)/2)-rot(b-a)*(l(z)/z);return {cap(x.x),cap(x.y)};}

int mode,cen,sign,extra;

bool outside(Test &q,V *p,int nslots){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r<q.M[b].r;});
 I lows[8];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<7||lows[0].l<=0)return true;
 lows[7]=I(1);
 auto viable=[&](I a,bool high){
    for(int i=0;i<7+high;i++)if(!(a<lows[i]||lows[i]<a))return true;
    return false;
 };
 for(int i=0;i<nslots;i++)if(!viable(q.M[i],false))return false;
 int n=0;
 for(int i=0;i<7;i++)for(int j=0;j<8;j++){
    I r=lows[i],t=lows[j];
    I h=(r-t+1)/2;
    I x2=r-sq(h);if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=p[0]-p[6],W=p[6]+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};
       if(!viable(norm(W-p[7]),true))continue;
       bool ok=true;
       for(int i:{1,2,3,4,5})if(!viable(norm(W-p[i]),true)){ok=false;break;}
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=9)return true;
    }
 }
 return false;
}
bool checksite(V*p,Test&q,int n,I z,I D,I low,int i,int depth){
 V C=p[i],V0=p[i==2?5:i==3?0:1]-C;
 V U=C+turn(V0,z)*(I(1)/D);
 Test t=q;
 for(int k=0;k<8;k++)if(i!=k){
   I y=norm(U-p[k]);if(y<low||1<y||16384*y<1)return false;
   t.M[n++]=y;
 }
 if(t.check(n))return false;
 if(!depth)return !filter(t,n);
 L m=(z.l+z.r)/2;
 return checksite(p,q,n-7,I(z.l,m),D,low,i,depth-1)||checksite(p,q,n-7,I(m,z.r),D,low,i,depth-1);
}
int test(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;if(280<1000*p)return 1;
 I h=p/g;if(128*h<1||1<h)return 1;
 h=I(max(S/128,h.l),min(S,h.r));
   I L=l(a-b),la=l(a),u=(2*a-b)/(4*(L+la));
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la};
 V v=((Q-P)*((g+h)/2)+rot(Q-P)*l(g-h))*(I(1)/(1+p));
 V K=P+v*g,R=Q-v*h;
 I low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 Test t;I *m=t.M;int n=0;
 m[n++]=sq(a);m[n++]=sq(b);m[n++]=sq(g);m[n++]=sq(h);
 m[n++]=sq(a)+sq(g)+2*a*g*v.x;
 m[n++]=sq(b)+sq(h)+2*b*h*v.x;
 m[n++]=1-p-2*a*h*v.x;m[n++]=1-p-2*b*g*v.x;
 m[n++]=sq(b)*(I(1)/4+sq(u));t.edge(8,1);
 m[n++]=m[8]+sq(h)+b*h*(v.x+2*u*v.y);
 m[n++]=1+sq(g)+g*(a*v.x+2*la*v.y);
 for(int i=0;i<n;i++)if(m[i]<low||1<m[i]||16384*m[i]<1)return 1;


 if(t.check(n))return 2;
 V A=mode?R:K,E=mode?B:F;
 I r=rt(m[mode?6:7]);
 r=I(max(S/128,r.l),min(S,r.r));
 I y=(r+sign*p/r)/2;
 I z=1+(sign==1?p:I(0))-sq(y);
 if(z.r<0)return 1;
 V Y=A+((E-A)*y-rot(E-A)*rt(z))*(I(1)/r);
 Y={cap(Y.x),cap(Y.y)};
 for(V w:{P,Q,X,mode?K:B,mode?F:R}){
  I f=norm(Y-w);if(f<low||16384*f<1||1<f)return 1;
  m[n++]=f;
 }
 if(int j=filter(t,n))return j;

 V pts[8]{B,P,K,F,Q,R,X,Y};
 if(depth>=14&&!outside(t,pts,n))return 4;
 if(sign==1&&depth>=13){
   if(!checksite(pts,t,n,I(-S,S),rt(1+p),low,2,14)&&!checksite(pts,t,n,I(-S,S),rt(1+p),low,3,14))return 4;
 }
 if(!sign){
   V C=pts[cen];
   I k=rt(norm(C-Y));
   if(k.r<S/128||k.l>S)return 1;
   k=I(max(S/128,k.l),min(S,k.r));
   I r=(k-(1-extra)*p/k)/2;
   I d=1+extra*p-sq(r);if(d.r<0)return 1;
   V W=C+((Y-C)*r+rot(Y-C)*((cen==3?1:-1)*rt(d)))*(I(1)/k);
   W={cap(W.x),cap(W.y)};
   for(int i=0;i<7;i++)if(i!=cen){
      I y=norm(W-pts[i]);if(y<low||16384*y<1||1<y)return 1;
      m[n++]=y;
   }
   if(int k=filter(t,n))return k;
   if(!extra){
      V L=mode?Q:P,H=mode?R:K;
      I d0=mode?h:g;
      V Z=(L+H)*(I(1)/2)-rot(H-L)*(rt(1+p-sq(d0)/4)/d0);
      Z={cap(Z.x),cap(Z.y)};
      for(int i=0;i<8;i++)if(i!=(mode?4:1)&&i!=(mode?5:2)){
         I y=norm(Z-pts[i]);if(y<low||1<y||16384*y<1)return 1;
         m[n++]=y;
      }
      I y=norm(Z-W);if(y<low||1<y||16384*y<1)return 1;m[n++]=y;
      if(int k=filter(t,n))return k;
   }else if(depth>=13&&!checksite(pts,t,n,I(-S,S),rt(1+p),low,2,14)&&!checksite(pts,t,n,I(-S,S),rt(1+p),low,3,14)&&!checksite(pts,t,n,I(-S,S),rt(1+p),low,4,14))return 4;
 }
 return 0;
}
int main(){
for(mode=0;mode<2;mode++)for(sign=-1;sign<=1;sign++)for(cen=2;cen<=5;cen++)for(extra=0;extra<=1;extra++){
 if(sign && (cen!=2||extra))continue;
 if(!sign&&(mode==0?cen!=5:(cen!=2&&cen!=3)||(cen==3&&!extra)))continue;
 long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,21,test,ct);
 printf("%d %d %d %d: %lld %lld %lld %lld %lld\n",mode,sign,cen,extra,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);assert(!ct[0]);
}}
