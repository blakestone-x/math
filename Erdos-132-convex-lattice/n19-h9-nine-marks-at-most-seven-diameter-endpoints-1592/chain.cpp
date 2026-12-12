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
I chord(V v){I z=rt(norm(v));return I(max(z.l,S/128),min(z.r,2*S));}
bool possible(V v){I y=norm(v);return !(16384*y<1||4<y);}
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}
V j(V a,V b){I z=chord(b-a);V x=(a+b)*(I(1)/2)-rot(b-a)*(l(z)/z);return {cap(x.x),cap(x.y)};}
int mode; // 0 RY low, 1 RY unit, 2 RY diameter
bool miss(I x,I y){return x<y||y<x;}
int test(Box box,int depth){
 auto [a,b,c]=box;
 I p=a*b;if((mode!=2 && 172<1000*p)||210<1000*p)return 1;
 I h=p/c;if(1<h||128*h<1)return 1;h=I(max(S/128,h.l),min(S,h.r));
 I L=l(a-b);
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L};
 V v=((Q-P)*((c+h)/2)+rot(Q-P)*l(c-h))*(I(1)/(1+p));
 V K=P+v*c,R=Q-v*h;
 Test t;I *m=t.M;int n=0;
 m[n++]=sq(a);m[n++]=sq(b);m[n++]=sq(c);m[n++]=sq(h);
 m[n++]=sq(a)+sq(c)+2*a*c*v.x;
 m[n++]=sq(b)+sq(h)+2*b*h*v.x;
 m[n++]=1-p-2*a*h*v.x;m[n++]=1-p-2*b*c*v.x;
 if(int z=filter(t,n))return z;
 V A=j(K,F);
 for(V x:{B,P,Q,R}){
   I y=norm(x-A);m[n++]=y;
 }
 if(int z=filter(t,n))return z;
 V d=B-A;I q=norm(d);q.l=max(q.l,S/16384);q.r=min(q.r,S);assert(q.l<=q.r);
 V Y=F+d*(p/q);
 if(I(2)<Y.x||Y.x<I(-2)||I(2)<Y.y||Y.y<I(-2))return 1;
 Y={cap(Y.x),cap(Y.y)};
 for(V z:{P,K,F,Q})m[n++]=norm(Y-z);
 I vry=norm(Y-R);
 if(mode==0)m[n++]=vry;
 else if(miss(vry,mode==2?1+p:I(1)))return 4;
 if(int z=filter(t,n))return z;
 V pts[8]={B,P,K,Y,F,Q,R,A};
 if(depth>=7){
    bool allInside=true;
    if(mode==1){
      for(int i=0;i<8;i++){
        I x=norm(pts[(i+1)%8]-pts[i]);
        I y=norm(pts[(i+5)%8]-pts[(i+4)%8]);
        if(!(y<4*x))allInside=false;
      }
      if(allInside)return 5;
    }
    for(int i=0;i<8;i++)for(int d=1;d<=(mode==1?7:1);d++){
       int k=(i+d)%8; if(!possible(pts[i]-pts[k]))continue;
       V X=j(pts[i],pts[k]);Test u=t;
       if(mode!=1){
          V e=pts[(i+4)%8],f=pts[(i+5)%8];
          if(dot(rot(f-e),X-e)<0)continue;
       }
       int nn=n;
       for(int l=0;l<8;l++)if(i!=l&&k!=l)u.M[nn++]=norm(X-pts[l]);
       if(filter(u,nn))continue;
       if(mode==1)return 0;
       for(int e=0;e<8;e++)for(int a=1;a<=7;a++){
          int f=(e+a)%8;
          if(!possible(pts[e]-pts[f]))continue;
          V Z=j(pts[e],pts[f]);
          Test w=u;int z=nn;
          for(int l=0;l<8;l++)if(l!=e&&l!=f)w.M[z++]=norm(Z-pts[l]);
          w.M[z++]=norm(Z-X);
          if(!filter(w,z))return 0;
       }
    }
    return 5;
 }
 return 0;
}
int main(){
 for(mode=0;mode<3;mode++){
  long long ct[6]{};run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,18,test,ct);
  printf("mode %d:",mode);for(auto x:ct)printf(" %lld",x);puts("");assert(!ct[0]);
 }
}
