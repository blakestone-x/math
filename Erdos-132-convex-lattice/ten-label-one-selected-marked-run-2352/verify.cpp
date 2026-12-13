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
// 2352: ten-label interval stabbing and auxiliary population.
// Fixed-point arithmetic adapted from public 1832 / 2302.
// Full ordinary jump, one selection and a marked three-edge run.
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
 assert(n>=1&&n<=20);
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
    // Only the first contact (to X) must be low. For other anchors,
    // allow a free high contact if d meets 1 or D2.
    if(i<1 || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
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


using Box=array<I,3>;
int mode;
I F(I x){return rt(1-sq(x)/4);}
bool outside(I *values,int len,V*pts,int depth,L ml) {
 I known[10],v[20];
 for(int i=0;i<len;i++)v[i]=values[i];
 sort(v,v+len,[](I a,I b){return a.r==b.r?a.l<b.l:a.r<b.r;});
 int k=0;
 for(int i=0;i<len;i++){
  if(k && !(known[k-1]<v[i]))continue;
  if(k==8)return false;
  known[k++]=v[i];
 }
 ++calls[k];
 if(k!=8||depth>=13){
   if(depth<10||(k<7&&depth<12))return true;
   Cover c;copy(pts,pts+7,c.A);c.minSq=ml;
   bool ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},values,len);
   ++covers[k];visits[k]+=c.visits;
   if(ans)++deferred[k];
   return ans;
 }
 ++circle[k];known[8]=1;known[9]=D2;
 auto possible=[&](I r){for(I z:known)if(!(r<z||z<r))return true;return false;};
 // first two active points at plus/minus x/2.
 I x=pts[2].x-pts[1].x;
 auto q=I(1)/(2*x);int n=0;
 for(I l:known)for(I r:known){
  I a=(l-r)*q;
  I b2=l-sq(a-pts[1].x);
  if(b2.r<0)continue;
  I b=rt(b2);
  for(int sign:{-1,1}){
   V v{a,sign*b};bool ok=possible(norm(v-pts[0]));
   for(int i=3;i<7&&ok;i++)ok=possible(norm(v-pts[i]));
   if(ok&&++n>=14)return true;
  }
 }
 return false;
}
V operator*(V a,I b){return {a.x*b,a.y*b};}
V rot(V a){return {-a.y,a.x};}
int test(Box b,int depth){
auto [x,y,z]=b;
 D2=1+x*y;
 if(I(4)<3*D2)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,mode?h-g:f};
 I k=z/(2*D2),s=F(z/d)/d;
 V dir{a*k-h*s,h*k+a*s};
 V offset=dir*z;
 V Z=W+offset;
 I q0=(sq(z)-x*y)/(2*z);
 if(q0<(-1)||1<q0)return 1;
 q0=I(max(-S,q0.l),min(S,q0.r));
 V T=W+dir*q0-rot(dir)*rt(1-sq(q0));
 I v[11];
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(z);
 v[3]=mode?(sq(x)/4+sq(h-g)):(sq(y)/4+sq(h-f));
 v[4]=norm(X-Z);v[5]=norm(X-T);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=norm(T-N);
 v[9]=norm(T-S0);
 v[10]=norm(T-R);

 I ml=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 for(I t:v)if(t<ml)return 1;
 I vals[11];
 copy(v,v+11,vals);
 if(!fit(vals,11))return 2;
 if(depth>=8){
  V pts[]={X,W,N,R,S0,Z,T};
  if(!outside(v,11,pts,depth,max(S/65536,ml.l)))return 3;
 }
 return 0;
}
int main(){
 for(mode=0;mode<=1;mode++){
 long long ct[4]{};
 I arg(S/256,S);
 run(Box{arg,arg,arg},0,14,test,ct);
 printf("mode%d open %lld bounds %lld stabbing %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3]);
 printf("k calls circle covers visits deferred_by_cover\n");
 for(int i=0;i<9;i++){
  printf("%d %lld %lld %lld %lld %lld\n",i,calls[i],circle[i],covers[i],visits[i],deferred[i]);
  calls[i]=circle[i]=covers[i]=visits[i]=deferred[i]=0;
 }
 fflush(stdout);assert(ct[0]==0);
 }
}