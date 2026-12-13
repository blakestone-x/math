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
// 2341: ten-label interval stabbing and auxiliary population.
// Fixed-point arithmetic adapted from public 1832 / 2302.
// Full ordinary jump with one additional mate: three primary chords.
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


I D2;
long long calls[9],circle[9],covers[9],visits[9],deferred[9];

// Intervals for forced low squared distances, factor four to the next stab.
// A final advance to 1 can use all remaining intermediate palette labels.
bool fit(I *m,int n){
 assert(n>=1&&n<=17);
 sort(m,m+n,[](I a,I b){return a.r<b.r;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/65536),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>8)return false;
   c=c?min(4*c,b):b;
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=S;
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[14],A[7];
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[20];int count=nb;
   for(int i=0;i<7;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    // The first two contacts must be low. For other anchors,
    // allow a free high contact if d meets 1 or D2.
    if(i<2 || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>50000)return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return false;}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     found[n++]=B;
     return n>=14;
    }
   }
   L w=B.x.r-B.x.l;
   assert(w>0 && w%2==0 && w==B.y.r-B.y.l);
   L h=w/2;
   for(L dx:{L(0),h})for(L dy:{L(0),h})
    if(run({I(B.x.l+dx,B.x.l+dx+h),I(B.y.l+dy,B.y.l+dy+h)},m,nb))return true;
   return false;
  }
};

// If eight strictly disjoint slots are known, use a direct circle test.
bool outside(I *v,V X,V Y,V Z,V *hulls,int depth,L minSq){
 int order[10];
 for(int i=0;i<10;i++)order[i]=i;
 sort(order,order+10,[&](int a,int b){
  return v[a].r==v[b].r?a<b:v[a].r<v[b].r;
 });
 I known[10];
 int k=0;
 for(int t:order){
  if(k && !(known[k-1]<v[t]))continue;
  if(k==8)return false;
  known[k++]=v[t];
 }
 ++calls[k];
 if(k<8 || depth>=12){
  if(depth<10 || (k<7 && depth<11))return true;
  Cover c;
  c.A[0]=X;c.A[1]=Y;c.A[2]=Z;
  for(int i=0;i<4;i++)c.A[i+3]=hulls[i];
  c.minSq=minSq;
  bool ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,10);
  ++covers[k];visits[k]+=c.visits;
  if(ans)++deferred[k];
  return ans;
 }
 ++circle[k];
 known[8]=1;known[9]=D2;
 auto viable=[&](I a){
  for(I x:known)if(!(a<x || x<a))return true;
  return false;
 };
 int n=0;
 I base=X.y-Y.y;
 if(base.l<S/512)return true;
 I inv=I(1)/(2*base);
 for(int j=0;j<8;j++)for(int b=0;b<8;b++){
  I v0=(known[b]-known[j])*inv+(X.y+Y.y)/2;
  I x2=known[j]-sq(v0-X.y);
  if(x2.r<0)continue;
  I u=rt(x2);
  V W{u,v0};
  bool ok=true;
  // The four hull anchors are reflection-symmetric in the y-axis.
  for(int i=0;i<4;i++)if(!viable(norm(W-hulls[i]))){ok=false;break;}
  if(!ok)continue;
  for(int sig:{-1,1}){
   if(viable(norm(V{sig*u,v0}-Z)) && ++n>=14)return true;
  }
 }
 return false;
}

using Box=array<I,3>;
I F(I x){return rt(1-sq(x)/4);}
int test(Box b,int depth){
 auto [x,y,z]=b;
 D2=1+x*y;
 if(1<3*x*y)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g};
 I k=sq(z)/(2*D2),s=z/d*F(z/d);
 V offset{a*k-h*s,h*k+a*s};
 V Z=W+offset;
 I v[10];
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(f+g-h);
 v[3]=sq(x)/4+sq(h-g);v[4]=sq(y)/4+sq(h-f);
 v[5]=sq(z);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=1+sq(z)-x*offset.x-2*f*offset.y;
 v[9]=norm(Z-Y);
 I ml=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 for(I t:v)if(t<ml)return 1;
 I vals[10];
 copy(v,v+10,vals);
 if(!fit(vals,10))return 2;
 if(depth>=8){
  V hulls[]={W,N,R,S0};
  if(!outside(v,X,Y,Z,hulls,depth,max(S/65536,ml.l)))return 3;
 }
 return 0;
}
int main(){
 long long ct[4]{};
 I arg(S/256,S);
 run(Box{arg,arg,arg},0,13,test,ct);
 printf("open %lld bounds %lld stabbing %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3]);
 printf("k calls circle covers visits deferred_by_cover\n");
 for(int i=0;i<9;i++){
  printf("%d %lld %lld %lld %lld %lld\n",i,calls[i],circle[i],covers[i],visits[i],deferred[i]);
 }
 assert(ct[0]==0);
}
