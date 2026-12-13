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
// Occupied jump adjacent to a marked four-edge run: exact ten-label test.
// Fixed-point arithmetic, stabbing and population adapted from public 2341.
// Local data: seven convex sites; all auxiliary ranks allowed.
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
   assert((b[k].r-b[k].l)%2==0);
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
    // All ranks are allowed. Require a low only if both high ranks are excluded.
    if(d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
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


V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,3>;

bool remain(I *v,V *sites,int depth,L ms){
 I known[10];int k=0;
 for(int i=0;i<11;i++)if(!k||known[k-1]<v[i]){
  if(k==8)return false;
  known[k++]=v[i];
 }
 ++calls[k];
 if(k==8){
  ++circle[k];known[8]=1;known[9]=D2;int n=0;
  auto meets=[&](I d){
   for(int i=0;i<10;i++)if(!(known[i]<d||d<known[i]))return true;
   return false;
  };
  I inv=I(1)/(2*sites[1].x);
  for(int l=0;l<10;l++)for(int r=0;r<10;r++){
   I co=(known[l]-known[r]+D2)*inv;
   I he=known[l]-sq(co);
   if(he.r<0)continue;
   I ht=rt(he);
   for(int sign:{1,-1}){
    V pt{co,sign*ht};bool ok=true;
    for(int j=2;j<7&&ok;j++)ok=meets(norm(pt-sites[j]));
    if(ok&&++n>=14)return true;
   }
  }
  return false;
 }
 if(depth<6||(k<=5&&depth<8))return true;
 Cover c;copy(sites,sites+7,c.A);c.minSq=ms;
 bool ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,11);
 ++covers[k];visits[k]+=c.visits;
 if(ans)++deferred[k];
 return ans;
}

int test(Box b,int depth){
 auto [x,z,p]=b;
 D2=1+p;
 I m2=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 L mi=max(S/65536,m2.l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low)return 1;
 I a=p/x,beta=p/z;
 if(!cut(a,I(0,2*S))||!cut(beta,I(0,2*S)))return 1;
 I f=F(x),g=F(x-a),G=rt(D2-sq(z)/4),H=F(z-beta);
 I c=(a-2*x)/(4*(f+g)), A=(2*z+beta)/(4*(G+H));
 I half(S/2,S/2),M=sq(half)+sq(A);
 I y2=sq(a)*(sq(half)+sq(c)),t2=sq(beta)*M,u2=sq(z)/M;
 if(!cut(y2,low)||!cut(t2,low)||!cut(u2,low))return 1;
 I D=rt(D2);
 V e{(x+a)/(2*D),-g/D},r{z/(2*D),G/D};
 V W{0,0},R{D,0},N=x*e,Z=z*r;
 // T is V, S0 is S, DS is C=S-R, and E=R-V in the proof.
 V DS=a*((-half)*e+c*J(e));
 V K=half*r-A*J(r),E=beta*K,U=(z/M)*K;
 V S0=R+DS,T=R-E;
 I vals[11]={sq(x),y2,sq(z),t2,u2,
    1-p+2*dot(E,N),norm(E+DS),norm(Z-N),1-2*dot(DS,Z),
    norm(U-N),1-p-2*dot(DS,U)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[8],norm(S0-Z))||
    !cut(vals[10],norm(S0-U)))return 1;
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,11))return 2;
 if(depth>=4){
    V sites[7]={W,R,N,S0,Z,T,U};
    if(!remain(vals,sites,depth,mi))return 3;
 }
 return 0;
}
int main(){
 long long ct[4]{};
 I a(S/256,S),p(0,S/4);
 run(Box{a,a,p},0,16,test,ct);
 printf("open %lld bounds %lld stabbing %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3]);
 printf("k calls circle covers visits deferred_by_cover\n");
 for(int i=0;i<9;i++){
  printf("%d %lld %lld %lld %lld %lld\n",i,calls[i],circle[i],covers[i],visits[i],deferred[i]);
 }
 assert(ct[0]==0);
}
