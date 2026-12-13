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
long long ct[3];
I h(I x){return rt(1-sq(x));}
int test(Box box,int){
 auto [m,a,b]=box;
 I c=h(m/I(2)),f=h(a),g=h(b);
 V O{0,0},Z{0,m},U{m/I(2),c},Vv{-m/I(2),c},A=U+Z,C=Vv+Z;
 V W=U+V{1-2*sq(a),-2*a*f}*m;
 V Y=Z+V{1-2*sq(b),2*b*g}*m;
 V ref[]={O,Z,U,Vv,A,C};
 I lengths[16];
 lengths[0]=sq(m);lengths[1]=2*sq(m);lengths[2]=norm(U-Z);
 int n=3;
 for(V P:{W,Y})for(int i=0;i<6;i++){
    I r=norm(P-ref[i]);
    if(r<sq(m)||1<r)return 1;
    if(r.r<S) lengths[n++]=r;
 }
 I r=norm(W-Y);
 if(r<sq(m)||1<r)return 1;
 if(r.r<S) lengths[n++]=r;
 sort(lengths,lengths+n,[](I x,I y){return x.r<y.r;});
 int k=0;L last=-1;
 for(int i=0;i<n;i++) if(lengths[i].l>last){last=lengths[i].r; k++;}
 return k>7?2:0;
}
int main(){
 run(Box{I(S/7,S/4),I(0,S*7/8),I(0,S/2)},0,12,test,ct);
 printf("open %lld bound %lld palette %lld\n",ct[0],ct[1],ct[2]);
 assert(!ct[0]);
}
