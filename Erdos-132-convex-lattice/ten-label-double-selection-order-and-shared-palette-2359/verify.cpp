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
// Double selections: multi-stabbing and shared missing-rank bins.
// Fixed-point arithmetic adapted from public 1832 / 2302.
// Modes 0/1: equal sides, Z at P / Q.  Mode 2: full, Z at P.
// Mode 3: unequal sides and one marked leg, Z not required.
// All interval endpoint integers are in units of 2^(-34).
using L=int64_t;using LL=__int128;
constexpr L S=1LL<<34;
L bound(LL v){assert(v>-(LL(1)<<61)&&v<(LL(1)<<61));return L(v);}
L floorp(LL v){return bound(v>>34);}
L ceilp(LL v){return bound(-((-v)>>34));}
struct I {
 L l,r;int cost=1;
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


I D2;int mode,na,need;
// Intervals for forced low squared distances, factor four to the next stab.
// A final advance to 1 can use all remaining intermediate palette labels.
bool fit(I *m,int n){
 assert(n>=1&&n<=24);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : (a.l!=b.l ? a.l>b.l : a.cost>b.cost);});
 L c=0,prev=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/65536),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a&&(m[i].cost==1||prev>=a))continue;
  do{
   if(++num>8)return false;
   prev=c;c=c?min(4*c,b):b;
  }while(c<a||(m[i].cost==2&&prev<a));
 }
 return (LL(c)<<(2*(9-num)))>=S;
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[64],A[7];I known[8];int k=0;
  struct Cell { int id; unsigned forced[7];int len; };
  Cell cells[1000];int nc=0;bool collect=false;
  bool record(V B,int id){
   if(!collect)return n>=need;
   if(nc>=1000||n>=64)return true;
   Cell &c=cells[nc++];c.id=id;c.len=0;
   for(int i=0;i<na;i++){
     I a=norm(B-A[i]);
     if(i>=2 && (a.r>=S&&(a.l<=S||a.r>=D2.l)))continue;
     bool hit=false;for(int j=0;j<k;j++)if(!(a<known[j]||known[j]<a)){hit=true;break;}
     if(hit)continue;
     unsigned mask=0;
     for(int j=0;j<16;j++)if(j*S/16<=a.r&&a.l<=(j+1)*S/16)mask|=1u<<j;
     c.forced[c.len++]=mask;
   }
   return false;
  }
  bool replay(int j=0,int last=0,unsigned m=0){
   if(j+k<8){
    for(int i=last;i<16;i++)if(replay(j+1,i,m|(1u<<i)))return true;
    return false;
   }
   uint64_t seen=0;
   for(int i=0;i<nc;i++){
    const Cell &c=cells[i];
    bool ok=true;
    for(int p=0;p<c.len;p++)if(!(m&c.forced[p])){ok=false;break;}
    if(ok)seen|=uint64_t(1)<<c.id;
   }
   return __builtin_popcountll(seen)>=need;
  }
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[24];int count=nb;
   for(int i=0;i<na;i++){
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
   if(++visits>(collect?20000:5000))return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return record(B,i);}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     assert(n<64);found[n++]=B;
     return record(B,n-1);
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
I F(I x){return rt(1-sq(x)/4);}

V operator*(V v,I t){return {v.x*t,v.y*t};}
V rot(V a){return {-a.y,a.x};}
long long visits[2];
int test(Box b,int depth){
 auto [x,a,c]=b; I y=mode>1?a:x,z=mode==3?c:mode==2?1:a;
 if(mode==3&&y.r<=x.l)return 1;
 I u=y*z,v=x*z;
 D2=1+x*u; if(I(255)<1000*x*u)return 1;
 I i=(x-u)/2,j=(y-v)/2,g=rt(1-sq(i)),k=rt(1-sq(j));
 I f=F(x),h=F(y),r=(x/2+i)/(f+g),s=(y/2+j)/(h+k);
 I XQ=sq(u)*(1+sq(r))/4,YB=sq(v)*(1+sq(s))/4;
 V W{1-x*i,x*g},N{1,0},R{0,0},S0{y*j,y*k};
 V X{XQ/2,u*(f+x*r/2)/2},Y{1-YB/2,v*(h+y*s/2)/2};
 V A[7]={X,Y,W,N,R,S0,{}}; int id=mode%2?4:2,anchor=mode%2;
 if(mode!=3){
 V E=A[anchor]-A[id];
 A[6]=A[id]+E*(1-sq(c)/2)+rot(E)*(c*F(c));
 }
 I sy=sq(y);

 I vals[15]={sq(x),sy,1+XQ*YB/2-2*X.y*Y.y,XQ,norm(X-S0),norm(Y-W),YB};
 int nb=7;
 if(mode!=2){
   vals[nb++]=1-2*x*y*(g*k-i*j-z);
   for(int j=0;j<2;j++){I a=vals[3+j*2],b=vals[4+j*2];vals[nb]={min(a.l,b.l),max(a.r,b.r)};vals[nb++].cost=2;}
 }
 if(mode==3){
  for(auto [i,j]:array<array<int,2>,3>{{{0,1},{3,6},{4,5}}}){
    I a=vals[i],b=vals[j];
    vals[nb]={min(a.l,b.l),max(a.r,b.r)};vals[nb++].cost=2;
  }
 }else{
 vals[nb++]=sq(c);
 for(int i=0;i<6;i++)if(i!=id&&i!=anchor)vals[nb++]=norm(A[i]-A[6]);
 }
 assert(nb==(mode==3?13:mode==2?12:15));
 I ml=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 L mi=max(S/65536,ml.l);
 for(int j=0;j<nb;j++)if(vals[j].r<mi)return 1;
 if(!fit(vals,nb))return 2;
 int n=0;I last;
 for(int i=0;i<nb;i++)if(!n||last<vals[i]){n++;last=vals[i];}
 assert(n<=8);

 if(depth>=6&&n==8){
  I known[10];int k=0;
  for(int i=0;i<nb;i++)if(!k||known[k-1]<vals[i])known[k++]=vals[i];
  assert(k==8);known[8]=1;known[9]=D2;
  auto meets=[&](I x,int n){for(int i=0;i<n;i++)if(!(known[i]<x||x<known[i]))return true;return false;};
  int ct=0;
  for(I a:known)for(I b:known){
    I xx=(1+a-b)/2,yy=a-sq(xx);if(yy.r<0)continue;
    I q=rt(yy);
    for(int sg:{-1,1}){
     V B{xx,sg*q};
     if(!meets(norm(B-X),8)||!meets(norm(B-Y),8))continue;
     if(meets(norm(B-W),10)&&meets(norm(B-S0),10)&&(na==6||meets(norm(B-A[6]),10)))ct++;
    }
  }
  if(ct<need)return 3;
 }
 if(depth>=7){
   Cover c;
   copy(A,A+na,c.A);c.minSq=mi;
   bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
   visits[0]+=c.visits;
   if(!ok)return 4;
   if(depth>=9 && n>=4){
      c.k=0;for(int i=0;i<nb;i++)if(!c.k||c.known[c.k-1]<vals[i])c.known[c.k++]=vals[i];
      assert(c.k==n);c.collect=true;c.visits=0;c.n=0;
      bool closed=!c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb)&&!c.replay();
      visits[1]+=c.visits;
      if(closed)return 5;
   }

 }
 return 0;
}

int main(int argc,char**argv){
 int l=0,r=4;
 if(argc==2){assert(argv[1][0]>='0'&&argv[1][0]<='3'&&argv[1][1]==0);
   l=argv[1][0]-'0';r=l+1;
 }else assert(argc==1);
 for(mode=l;mode<r;mode++){
  na=mode==3?6:7;need=21-na;
  I a(0,S);long long ct[6]{};
  visits[0]=visits[1]=0;
  run(Box{a,a,a},0,12,test,ct);
  printf("mode %d open %lld bounds %lld stabs %lld circles %lld cover %lld bins %lld visits %lld %lld\n",
    mode,ct[0],ct[1],ct[2],ct[3],ct[4],ct[5],visits[0],visits[1]);
  fflush(stdout);assert(!ct[0]);
 }
}