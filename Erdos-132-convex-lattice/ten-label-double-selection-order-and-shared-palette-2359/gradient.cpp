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
// 2359: independent derivative signs for the double selection.
// Fixed-point arithmetic adapted from public 1832 / 2302.
// (H-zM) decreases in z; yM(x,y)-xM(y,x) and its H analogue increase in y.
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



struct A {
 I f,d;
 A(int c=0):f(c),d(0){}
 A(I f,I d):f(f),d(d){}
};
A operator+(A a,A b){return {a.f+b.f,a.d+b.d};}
A operator-(A a,A b){return {a.f-b.f,a.d-b.d};}
A operator*(A a,A b){return {a.f*b.f,a.d*b.f+b.d*a.f};}
A operator/(A a,A b){return {a.f/b.f,(a.d-(a.f/b.f)*b.d)/b.f};}
A root(A a){I q=rt(a.f);assert(q.l>0);return {q,a.d/(2*q)};}
A sq(A a){return {sq(a.f),2*a.f*a.d};}
using Box=array<I,3>;
bool func(A x,A y,A z,A &M,A &H){
 A i=(x-z*y)/2,j=(y-z*x)/2,g=root(1-sq(i)),k=root(1-sq(j)),f=root(1-sq(x)/4);
 A r=(x/2+i)/(f+g);M=root((1+sq(r))/4);
 A q=sq(j-sq(z)*y*sq(M)/2)+sq(k-z*(f+x*r/2)/2);
 if(q.f.l<=0)return false;
 H=root(q);return true;
}
int grad(Box b,int depth){
 auto [x,y,z]=b;
 A A0(x,0),B0(y,0),Z1(z,1),B1(y,1),Z0(z,0),M,H;
 if(!func(A0,B0,Z1,M,H))return 0;
 if((H-Z1*M).d.r>=0)return 0;
 if(y.r<x.l)return 1;
 A K,G;
 if(!func(A0,B1,Z0,M,H)||!func(B1,A0,Z0,K,G))return 0;
 if((B1*M-A0*K).d.l<=0||(B1*H-A0*G).d.l<=0)return 0;
 return 1;
}
int main(){
 I a(0,S);long long ct[2]{};
 run(Box{a,a,a},0,9,grad,ct);
 printf("open %lld gradient %lld\n",ct[0],ct[1]);assert(!ct[0]);
}