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
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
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
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}

int depth0;
bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r==q.M[b].r?a<b:q.M[a].r<q.M[b].r;});
 I lows[7];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<6||lows[0].l<=0)return true;
 if(k==6){ if(depth0<13)return true;
  lows[6]=1; int n=1; V cells[9]; // All three missing: allow the circumcenter.
  V A[]={X,Y,*Z};
  for(int i=0;i<3;i++){
   V P=A[i],Q=A[(i+1)%3],R=A[(i+2)%3];
   I t=norm(Q-P),d=rt(t);
   if(d.l<S/256)return true;
   V dir=(Q-P)*(I(1)/d);
   auto test=[&](V W,int mask){
    W={cap(W.x),cap(W.y)};
    L lo=S/16384,hi=S;
    auto check=[&](I r,bool high,bool miss){
     if(!miss){
      if(high&&!(r<1||1<r))return;
      for(int j=0;j<6;j++)if(!(r<lows[j]||lows[j]<r))return;
     }
     lo=max(lo,r.l);hi=min(hi,r.r);
    };
    check(norm(W-P),i==2,mask&1);check(norm(W-Q),i==1,mask&2);
    check(norm(W-R),i==0,mask&4);
    for(int j=0;j<nH;j++)check(norm(W-hulls[j]),true,false);
    if(lo<=hi&&n<8){
     for(int i=1;i<n;i++){
      auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
      V m{join(cells[i].x,W.x),join(cells[i].y,W.y)};
      if(sq(I(0,m.x.r-m.x.l))+sq(I(0,m.y.r-m.y.l))<I(S/16384,S/16384)){cells[i]=m;return;}
     }
     cells[n++]=W;
    }
   };
   for(int a=0;a<7;a++){
    I x=dot(R-(P+Q)*I(S/2,S/2),dir),z=lows[a]-sq(x);
    if(z.r>=0)for(int sig:{-1,1})test(R-dir*x+rot(dir)*(sig*rt(z)),3);
    for(int b=0;b<7;b++){
     I h=(t+lows[a]-lows[b])/(2*d),r=lows[a]-sq(h);
     if(r.r>=0)for(int sig:{-1,1})test(P+dir*h+rot(dir)*(sig*rt(r)),i?4:0);
    }
    
   }
  }
  return n>=8;
 }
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
       if(!viable(norm(W-*Z),true))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i]),true))ok=false;
       if(!ok)continue;
       if(++n>=8)return true;
    }
 }
 return false;
}


I l(I x){return rt(1-sq(x)/4);}


namespace chart0 {
using Box=array<I,3>;
int mode;bool bk;
int test(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;
 if (8<25*p) return 1;
 I h=p/g;
 if (1<h) return 1;
 h.r=min(h.r,S);
 V B{},P{a,0},F{(a+b)/2,-l(a-b)},Q{(a-b)/2,-l(a-b)};
 V v=((Q-P)*((g+h)/2)+rot(Q-P)*l(g-h))*(I(1)/(1+p));
 V K=P+v*g,X{a/2,-l(a)},W=P+v*(g/2)-rot(v)*l(g);
 Test t; int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(g));
 I t0=(a-b/2)/(l(a)+l(a-b));
 I t1=(g-h/2)/(l(g)+l(g-h));
 add(sq(b)*(1+sq(t0))/4);add(sq(h)*(1+sq(t1))/4);
 I u=sq(a)+sq(g)+2*a*g*v.x;
 if(bk){if(u<1||1<u)return 1;}else add(u);
 add(1-p-2*b*g*v.x);
 add(norm(X-F));add(norm(X-K));add(norm(X-W));add(norm(W-F));add(norm(W-B));
 V R=Q-v*h;
 I of=sq(b)+sq(h)+2*b*h*v.x;
 if(mode==2){if(of<1||1<of)return 1;}else add(of);
 add(sq(h));add(1-p-2*a*h*v.x);add(norm(W-R));add(norm(X-R));
 for(int i=0;i<n;i++)if(t.M[i]<sq(p)/4)return 1;
 if(int r=filter(t,n))return r;
 if(depth>=10){
  depth0=depth+3;
  V hull[]={B,K,F,Q,R};
  if(!outside(t,n,X,W,hull,5,&P))return 4;
 }
 return 0;
}
void verify(){
 for(mode=0;mode<3;++mode){
  long long ct[5]{};
  bk=mode==1;
  I unit(S/128,S);
  run(Box{unit,unit,unit},0,19,test,ct);
  printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}

}

namespace chart1 {
using Box=array<I,3>;
int mode;bool bk;
int test(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;
 if (8<25*p) return 1;
 I h=p/g;
 if (2<h) return 1;
 h.r=min(h.r,2*S);
 V B{},P{a,0},F{(a+b)/2,-l(a-b)},Q{(a-b)/2,-l(a-b)};
 V v=((Q-P)*((g+h)/2)+rot(Q-P)*l(g-h))*(I(1)/(1+p));
 V K=P+v*g,X{a/2,-l(a)},W=P+v*(g/2)-rot(v)*l(g);
 Test t; int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(g));
 I t0=(a-b/2)/(l(a)+l(a-b));
 I t1=(g-h/2)/(l(g)+l(g-h));
 add(sq(b)*(1+sq(t0))/4);add(sq(h)*(1+sq(t1))/4);
 I u=sq(a)+sq(g)+2*a*g*v.x;
 if(bk){if(u<1||1<u)return 1;}else add(u);
 add(1-p-2*b*g*v.x);
 add(norm(X-F));add(norm(X-K));add(norm(X-W));add(norm(W-F));add(norm(W-B));
 for(int i=0;i<n;i++)if(t.M[i]<sq(p)/4)return 1;
 if(int r=filter(t,n))return r;
 I D=rt(1+p);
 if(depth>=7){
  depth0=depth+3;
  auto ext=[&](auto&& recur,I z,int d)->bool{
   V R=K+((Q-K)*(1-sq(z)/2)-rot(Q-K)*(z*l(z)))*D;
   Test q=t;int j=n;
   I of=norm(R-F);
   if(mode==4){if(of<1||1<of)return false;}else q.M[j++]=of;
   q.M[j++]=norm(R-P);q.M[j++]=norm(R-X);q.M[j++]=norm(R-W);q.M[j++]=norm(R-B);
   q.M[j++]=sq(p/(D+1))+D*sq(z);
   for(int i=n;i<j;i++)if(q.M[i]<sq(p)/4)return false;
   if(filter(q,j))return false;
   if(!d){V hull[]={B,K,F,Q,R};return outside(q,j,X,W,hull,5,&P);}
   L m=(z.l+z.r)/2;
   return recur(recur,I(z.l,m),d-1)||recur(recur,I(m,z.r),d-1);
  };
  if(!ext(ext,I(0,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 for(mode=3;mode<5;++mode){
  long long ct[5]{};
  bk=mode==1;
  I unit(S/128,S);
  run(Box{unit,unit,unit},0,19,test,ct);
  printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}

}

namespace chart2 {
using Box=array<I,4>;
int mode;
int test(Box box,int depth){
 auto [a,b,g,w]=box;
 I p=a*b;
 if(8<25*p)return 1;
 V B{},P{a,0},F{(a+b)/2,-l(a-b)},Q{(a-b)/2,-l(a-b)};
 V X{a/2,-l(a)};
 V d=(X-P)*(1-sq(w)/2)-rot(X-P)*(w*l(w));
 V W=P+d;
 V v=d*(g/2)+rot(d)*l(g);
 if(0<v.y)return 1;
 V K=P+v*g;
 Test t;int n=0;
 auto add=[&](I x){t.M[n++]=x;};
 add(sq(a));add(sq(b));add(sq(g));add(sq(w));
 I t0=(a-b/2)/(l(a)+l(a-b));
 add(sq(b)*(1+sq(t0))/4);add(norm(W-Q));
 I u=sq(a)+sq(g)+2*a*g*v.x;
 if(mode==7){if(u<1||1<u)return 1;}else add(u);
 add(norm(K-F));add(norm(K-Q));add(norm(X-F));
 add(1-2*g*w*(l(g)*l(w)-g*w/4));add(norm(W-F));add(1-2*a*w*(l(a)*l(w)-a*w/4));
 for(int i=0;i<n;i++)if(t.M[i]<sq(p)/4)return 1;
 if(int j=filter(t,n))return j;
 I D=rt(1+p);
 depth0=depth+3;
 if(mode<8){
  I i=(g-p/g)/2;
  if(i<-1||1<i)return 1;
  i=I(max(i.l,-S),min(i.r,S));
  V R=P+v*i-rot(v)*rt(1-sq(i));
  I of=norm(R-F);
  if(mode==6){if(of<1||1<of)return 1;}else add(of);
  add(norm(R-Q));add(norm(R-X));add(norm(R-W));add(norm(R-B));
  for(int i=0;i<n;i++)if(t.M[i]<sq(p)/4)return 1;
  if(int j=filter(t,n))return j;
  if(depth>=10){V hull[]={B,K,F,Q,R};if(!outside(t,n,X,W,hull,5,&P))return 4;}
 }
 return 0;
}
void verify(){
 for(mode=5;mode<8;++mode){
  long long ct[5]{};
  I unit(S/128,S);
  run(Box{unit,unit,unit,unit},0,13,test,ct);
  printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
 }
}

}

int main(){chart0::verify();chart1::verify();chart2::verify();}

