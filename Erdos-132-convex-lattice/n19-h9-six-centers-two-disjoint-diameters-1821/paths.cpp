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
 for(int i=0;i<N0;i++)if(m[i].r<S/16384||I(1)<m[i])return 1;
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

using Box=array<I,4>;
I l(I z){return rt(1-sq(z)/4);}
V turn(V v,I x){return v*(1-sq(x)/2)+rot(v)*(x*l(x));}
I chord(V v){I z=rt(norm(v));return I(max(z.l,S/128),min(z.r,S));}
bool possible(V v){I y=norm(v);return !(16384*y<1||1<y);}
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}
V j(V a,V b){I z=chord(b-a);V x=(a+b)*(I(1)/2)-rot(b-a)*(l(z)/z);return {cap(x.x),cap(x.y)};}

bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z){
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
 I base=rt(norm(Y-X));
 if(base.l<S/256)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(Y-X))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(Y-X)*(I(1)/base);V W=X+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};

       bool ok=true;
       if(Z&&!viable(norm(W-*Z),false))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=(Z?7:8))return true;
    }
 }
 return false;
}

namespace middle {
int test(Box box,int depth){
 auto [a,b,h,w]=box;
 I p=a*b;if(210<1000*p||w<h)return 1;
 I L=l(a-b),la=l(a),tx=(2*a-b)/(4*(L+la));
 I cw=la*l(w)-a*w/4,sw=(la*w+a*l(w))/2;
 I ch=la*l(h)-a*h/4,sh=(la*h+a*l(h))/2;
 I low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 Test t;I *m=t.M;
 m[0]=sq(a);m[1]=sq(b);m[2]=sq(b)*(I(1)/4+sq(tx));
 m[3]=sq(w);m[4]=1-2*a*w*cw;m[5]=m[2]+sq(w)+b*w*(cw+2*tx*sw);m[6]=m[2]+sq(w)+b*w*(-cw+2*tx*sw);
 m[7]=sq(h);m[8]=1-2*a*h*ch;m[9]=m[2]+sq(h)+b*h*(-ch+2*tx*sh);m[10]=m[2]+sq(h)+b*h*(ch+2*tx*sh);m[11]=sq(w)+sq(h)+2*w*h*(cw*ch-sw*sh);
 t.edge(2,1);t.edge(6,5);t.edge(9,10);t.edge(3,5);t.edge(7,10);
 for(int i=0;i<12;i++)if(m[i]<low||1<m[i]||16384*m[i]<1)return 1;
 if(int j=filter(t,12))return j;
 if(depth<7)return 0;
 V X{a/2,-la},W=X+V{-w*cw,w*sw},Z=X+V{h*ch,h*sh};
 V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,W,Z,{},{}};
 V v76;
 auto pos=[&](auto&& walk,Test&q,int n,I r,int d,int i)->bool{
  V P=sites[1-i],G=sites[5+i],v=G-P;
  V C=P+v*(sq(r)/2)+rot(v)*((i?-r:r)*l(r));
  Test x=q;int k=n;
  for(int j=0;j<7;j++)if(j!=5+i){
    I z=j==1-i?sq(r):norm(C-sites[j]);
    if(z<low||16384*z<1||1<z)return false;
    if(j==3-i&&!(z<1))continue;
    x.M[k++]=z;
  }
  if(i){
   I g=norm(C-sites[7]);
   if(g<1||1+p<g)return false;
  }
  if(x.check(k))return false;
  if(d){
   auto j=(r.l+r.r)/2;
   return walk(walk,q,n,I(r.l,j),d-1,i)||walk(walk,q,n,I(j,r.r),d-1,i);
  }
  sites[7+i]=C;
  if(i){
    if(depth<11)return true;
    auto extra=[&](auto&& go,I b,int d)->bool{
      V A=sites[7]+turn(v76,b)*rt(1+p);
      Test s=x;int l0=k;
      for(int t=0;t<9;t++)if(t!=7){
       I dif=norm(A-sites[t]);if(dif<low||16384*dif<1||1<dif)return false;
       if(t==1&&!(dif<1))continue;
       s.M[l0++]=dif;
      }
      if(s.check(l0))return false;
      if(!d)return true;
      auto y=(b.l+b.r)/2;
      return go(go,I(b.l,y),d-1)||go(go,I(y,b.r),d-1);
    };
    V T[]{sites[0],sites[1],sites[2],sites[3],sites[7],sites[8]};
    return outside(x,k,X,W,T,6,&Z)&&extra(extra,I(0,S*3/2),depth+1);
  }
  v76=v*(-r/2)-rot(v)*l(r);
  return walk(walk,x,k,I(S/128,S),depth+1,1);
 };
 if(!pos(pos,t,12,I(S/128,S),depth+1,0))return 4;
 return 0;
}
void sweep(){
  long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S),I(S/128,S)},0,13,test,ct);
  printf("middle: %lld %lld %lld %lld %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);
  fflush(stdout); assert(!ct[0]);
}
}

namespace side {
int test(Box box,int depth){
 auto [a,b,g,r]=box;
 I p=a*b;if(210<1000*p)return 1;
 I h=p/g;if(1<h)return 1;h=I(max(L(0),h.l),min(S,h.r));
 I L=l(a-b),la=l(a),u=(2*a-b)/(4*(L+la));
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la};
 V Y=P+turn(X-P,-r),u0=Y-P;
 V v=u0*(g/2)+rot(u0)*l(g);
 V R=P+v*((g-h)/2)-rot(v)*l(g-h);
 V K=P+v*g;
 I low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 Test t;I *m=t.M;int n=0;
 m[n++]=sq(a);m[n++]=sq(b);m[n++]=sq(g);
 m[n++]=sq(a)+sq(g)+2*a*g*v.x;

 m[n++]=norm(K-F);
 m[n++]=sq(b)*(I(1)/4+sq(u));t.edge(5,1);

 m[n++]=1+sq(g)+g*(a*v.x+2*la*v.y);
 m[n++]=sq(r);m[n++]=norm(K-Q);m[n++]=norm(R-B);m[n++]=norm(R-F);m[n++]=norm(R-Q);m[n++]=norm(R-X);m[n++]=norm(R-Y);
 for(int i=0;i<n;i++)if(m[i]<low||1<m[i]||16384*m[i]<1)return 1;

 if(int j=filter(t,n))return j;
 V pts[10]{B,P,K,F,Q,R,{},{},X,Y};
 for(int i:{0,3,4}){
  I y=norm(Y-pts[i]);if(y<low||16384*y<1||1<y)return 1;
  m[n++]=y;
 }
 if(int j=filter(t,n))return j;
 if(depth>=8){
  auto extend=[&](auto&& walk,I z,int k)->bool{
   V Z=K+turn(Y-K,-z);
   Test w=t;
   int size=n;
   for(int i:{0,1,3,4,5,8,9}){
     I d=i==9?sq(z):norm(Z-pts[i]);
     if(d<low||16384*d<1||1<d)return false;
     w.M[size++]=d;
   }
   if(w.check(size))return false;
   if(!k)return outside(w,size,X,Y,pts,5,nullptr);
   auto q=(z.l+z.r)/2;
   return walk(walk,I(z.l,q),k-1)||walk(walk,I(q,z.r),k-1);
  };
  if(!extend(extend,I(S/128,S),depth+1))return 4;
 }
 return 0;
}
void sweep(){
  long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S),I(S/128,S)},0,11,test,ct);
  printf("side: %lld %lld %lld %lld %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);
  fflush(stdout); assert(!ct[0]);

}
}

namespace double_side {
int kind;
int test(Box box,int depth){
 auto [a,b,g,r]=box;
 I p=a*b;if(210<1000*p)return 1;
 I h=p/g;if(1<h||h.r<S/128)return 1;h=I(max(S/128,h.l),min(S,h.r));
 I L=l(a-b),la=l(a),u=(2*a-b)/(4*(L+la));
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la};
 I low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 I D=rt(1+p);
 I d=r;
 I cof=(kind?d:d+p/d)/2;
 if(D<cof)return 1;
 cof=I(cof.l,min(D.r,cof.r));
 V v=((B-F)*cof-rot(B-F)*rt(1+p-sq(cof)))*(I(1)/(1+p));
 V T=F+v*d;
 I alp=kind?(d-p/d)/2:d/2;
 if(alp<(-D)||D<alp)return 1;
 alp=I(max(-D.r,alp.l),min(D.r,alp.r));
 I beta2=(kind?1:1+p)-sq(alp);if(beta2.r<0)return 1;
 V L3=F+v*alp+rot(v)*rt(beta2);
 L3={cap(L3.x),cap(L3.y)};
 V w=((L3-T)*(-(g+h)/2)+rot(L3-T)*l(g-h))*(I(1)/(1+p));
 V K=T-w*g, R=L3+w*h;
 K={cap(K.x),cap(K.y)}; R={cap(R.x),cap(R.y)};
 Test t; I *m=t.M; int k=0;
 m[k++]=sq(a);m[k++]=sq(b);m[k++]=sq(g);m[k++]=sq(h);m[k++]=sq(b)*(I(1)/4+sq(u)); t.edge(4,1);m[k++]=sq(d);
 V A[11]={F,Q,R,L3,B,P,K,T,X,{},T-w*(g/2)-rot(w)*l(g)};
 if(!possible(K-P))return 1;
 A[9]=j(P,K);
 for(int i=0;i<11;i++)for(int j=i+1;j<11;j++){
   switch(11*i+j){
#define P(i,j) case 11*i+j:
    P(0,7) P(0,1) P(4,5) P(6,7) P(2,3) P(0,8)
    P(0,4) P(1,5) P(2,6) P(3,7) P(0,3) P(4,7)
    P(0,5) P(1,4) P(2,7) P(3,6)
    P(4,8) P(5,8) P(5,9) P(6,9) P(6,10) P(7,10)
#undef P
    continue;
   }
   I f=norm(A[i]-A[j]);if(f<low||f.r<S/16384||1<f)return 1;
   m[k++]=f;
 }
 assert(k==39);
 return filter(t,k);
}
void sweep(){
 for(kind=0;kind<=1;kind++){
  long long ct[5]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S),I(S/128,S)},0,10,test,ct);
  printf("double_side[%d]: %lld %lld %lld %lld %lld\n",kind,ct[0],ct[1],ct[2],ct[3],ct[4]);
  fflush(stdout); assert(!ct[0]);
 }
}
}

int main(){
 middle::sweep(); side::sweep(); double_side::sweep();
}
