#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
#ifdef NDEBUG
#error Run with assertions enabled
#endif
// 2346: ten-label path chart after the row reduction.
// Fixed-point arithmetic adapted from public 1832 / 2302.
// A pair of singly marked jumps with all four junctions present.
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
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I norm(V a){return sq(a.x)+sq(a.y);}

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



V operator*(V a,I b){return {a.x*b,a.y*b};}
V rot(V a){return {-a.y,a.x};}
V mul(V a,V b){return a*b.x+rot(a)*b.y;}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
V unit(I u){return {(1-sq(u))/(1+sq(u)),2*u/(1+sq(u))};}
I U;L ms;
struct List {
 int n=0;I v[192];
 bool add(I x){if(x.r<ms||U.r<x.l)return false;assert(n<192);v[n++]=x;return true;}
 bool fit(){
  assert(n>=1&&n<=180);
  sort(v,v+n,[](I a,I b){return a.r<b.r;});
  L c=0;int j=0;
  for(int i=0;i<n;i++){
   L a=max(v[i].l,ms),b=min(v[i].r,U.r);
   if(c>=a)continue;
   do{if(++j>8)return false;c=c?min(4*c,b):b;}while(c<a);
  }
  return (LL(c)<<(2*(9-j)))>=U.l;
 }
};

int t,mode,parity,eras;
using Box=array<I,2>;
bool intersect(I a,I b){return !(a<b||b<a);}
int cc(V P,V Q,I r,I s,V &T,int sign){
 V d=Q-P;I d2=norm(d);if(d2.l<=S/65536)return 0;
 I M=I(S/2,S/2)+(r-s)/(2*d2);
 I q=r/d2-sq(M);if(q.r<0)return -1;
 T=P+d*M+rot(d)*(sign*rt(q));
 return 1;
}
int test(Box b,int depth){
 auto [u,v]=b;
 if(parity==3)v=u;
 U=1-8*u*v*(1-u*v)/((1+sq(u))*(1+sq(v)));
 if(U.r<3*S/4)return 1;
 U=I(max(U.l,3*S/4),min(U.r,S));
 ms=max(U.l/65536,sq(rt(1-U/4)-rt(3*U)/2).l);
 I s=(u+v)/rt((1+sq(u))*(1+sq(v)));
 I x=parity==2?v:u;
 I f=2*x/rt(1+sq(x));
 I T2=U+sq(f)-2*rt(U)*s*f;
 if(T2.r<ms || T2.r<2*U.l-S || T2.l>=U.r)return 1;
 List B;V P[20];P[0]={0,0};P[1]={1,0}; V E{1,0},a=unit(u),c=unit(v);
 if(!B.add(T2))return 1;
 for(int j=2;j<=t;j++){
  E=mul(E,j%2?c:a);
  if(E.y.r<0 || (2*U-1)<-E.x)return 1;
  P[j]=P[j-1]+E*I(j%2?1:-1);
  for(int i=0;i+1<j;i++)if(j-i!=3&&!B.add(norm(P[j]-P[i])))return 1;
 }
 if(!B.fit())return 1;
 int T=t-t%2,H=t-1+t%2;
 //   N:P_H,P0 , S:P_T,P1 ; bits 1/2 indicate the two units are with N
 bool bothN=(mode==3),bothS=(mode==0);
 int targets[4]={H,0,T,1}; I r[4]; int ignored=-1;
 for(int i=0;i<4;i++)r[i]=(((mode>>(i%2))&1)==(i<2))?U:T2;
 assert(!eras||bothN||bothS);
 if(eras)ignored=(bothN?2:0)+eras-1;
 int n=t+1;
 for(int sig:{-1,1})for(int b:{-1,1}){
   bool ok=true;
   for(int j=0;j<2;j++){
    int k=2*((j+(bothS?1:0))%2);
    int e;
    if(ignored==k||ignored==k+1){
      e=cc(P[n+1-k/2],P[targets[ignored^1]],1,T2,P[n+k/2],b);
    } else e=cc(P[targets[k]],P[targets[k+1]],r[k],r[k+1],P[n+k/2],j?b:sig);
    if(!e)return 0;
    if(e<0){ok=false;break;}
   }
   if(!ok)continue;
   if(!intersect(norm(P[n]-P[n+1]),1))continue;
   V K=P[n+1]-P[n];
   if(K.y.r<0 || (2*U-1)<-K.x || (2*U-1)<dot(E,K) || dot(rot(E),K).r<0)continue;
   List G=B;
   for(int i=0;i<n&&ok;i++)for(int j=0;j<2;j++){
     I q=norm(P[i]-P[n+j]);
     if((i==targets[2*j]||i==targets[2*j+1])){
       int k=2*j+(i==targets[2*j+1]);
       if(k!=ignored&&!intersect(q,r[k]))ok=false;
       if(((mode>>(k%2))&1)==(k<2)) continue;
     }
     if(T2<q||!G.add(q))ok=false;
   }
   if(!ok||!G.fit())continue;
   int prior[4]={T,H,t+1,t+2},next[4]={t+1,t+2,1,0};
   for(int i=0;i<4&&ok;i++){
    int x=prior[i],y=next[i],z=t+3+i;
    int e=cc(P[x],P[y],U,U,P[z],1);
    if(!e)return 0;
    if(e<0){ok=false;break;}
    for(int j=0;j<z;j++)if(j!=x&&j!=y){
       I q=norm(P[z]-P[j]);
       if(T2<q||!G.add(q))ok=false;
    }
    if(ok&&!G.fit())ok=false;
   }
   if(ok)return 0;
 }
 return 2;
}
int test1(array<I,1>b,int depth){return test(Box{b[0],b[0]},depth);}
int main(){
 I a(0,S*37/64);
 for(t=5;t<=9;t++)for(mode=0;mode<4;mode++)for(parity=1;parity<=3;parity++)for(eras=0;eras<3;eras++){
  if(eras&&((mode!=0&&mode!=3)||t<7||t>8))continue;
  if(parity!=3&&t>=7)continue;
  if(t==5&&(mode==0||mode==3))continue;
  long long ct[3]{};
  if(parity==3)run(array<I,1>{a},0,20,test1,ct);
  else run(Box{a,a},0,12,test,ct);
  printf("%d mode%d parity%d omit%d open %lld count %lld %lld\n",t,mode,parity,eras,ct[0],ct[1],ct[2]);fflush(stdout);assert(ct[0]==0);
 }
}
