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
// Strict eleven-label F2 terminal charts. Geometry from public 2375;
// first-rank cap and auxiliary separation use the strict hypothesis.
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
 if(r||depth==cap){ct[r]++; if(!r&&ct[0]<10)printf("open %.9lf %.9lf %.9lf\n",double(box[0].l)/S,double(box[1].l)/S,double(box[2].l)/S); return;}
 for(int mask=0;mask<(1<<(depth<6?2:3));mask++){
  auto b=box;
  for(size_t k=0;k<(depth<6?2:3);k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}


L firstcap;
I D2;int mode,na,need,nlow;
// Intervals for forced low squared distances, factor four to the next stab.
// The final advance to the required top low may use all remaining stabs.
bool fit(I *m,int n){
 assert(n>=1&&n<=26);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(num==2?(37321*c+9999)/10000:4*c,b):min(firstcap,b);
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[16],A[8];int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[26];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    // The first nlow contacts must be low. For other anchors,
    // allow a free high contact if d meets 1 or D2.
    if(i<nlow || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>5000)return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return n>=need;}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     assert(n<16);found[n++]=B;
     return n>=need;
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
long long visits;
L minsep(){return max(S/262144,(2*S-D2.r)/65536);}

// Returns true unless this parameter box is certified impossible.
// vals has already been sorted and checked by fit.
bool population(V* A,I* vals,int nb,int depth){
 if(depth<8)return true;
 L mi=minsep();
 I known[11];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 Cover c;
 copy(A,A+na,c.A);c.minSq=mi;
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits+=c.visits;
 return ok;
}

int test(Box b,int depth){
 auto [x,y,z]=b;
 D2=1+x*y;firstcap=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).r;
 if(minsep()>firstcap)return 1;
 if(1<3*x*y)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g};
 if(mode==1){


 I p=x*y;
 if(z<p)return 1;
 I r=p/z;r.r=min(r.r,S);
 if(r.l>r.r)return 1;
 V e=(R-W)*(((z+r)/2)/D2)+rot(R-W)*(F(z-r)/D2);
 V Z=W+e*z;
 V T=W+e*(z/2)-rot(e)*F(z);
 I v[15]={sq(x),sq(y),sq(f+g-h),sq(x)/4+sq(h-g),sq(y)/4+sq(h-f),sq(z),norm(X-Z),norm(Y-Z),norm(T-N),norm(T-R),norm(T-S0),norm(T-X),norm(T-Y),norm(Z-N),norm(Z-S0)};
 for(int j=13;j<=14;j++)if(v[j].l<=S&&S<=v[j].r)v[j]=I(0,S);
 L mi=minsep();for(I a:v)if(a.r<mi)return 1;
 if(!fit(v,15))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,v,15,depth))return 3;
 return 0;
}

 I k=sq(z)/(2*D2),s=z/d*F(z/d);
 V offset{a*k-h*s,h*k+a*s};
 V Z=W+offset;
 I v[16];
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(f+g-h);
 v[3]=sq(x)/4+sq(h-g);v[4]=sq(y)/4+sq(h-f);
 v[5]=sq(z);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=1+sq(z)-x*offset.x-2*f*offset.y;
 v[9]=norm(Z-Y);

 
 I sk=F(z/d)/d;V e{a*(z/(2*D2))-h*sk,h*(z/(2*D2))+a*sk};
 I qq=(sq(z)-x*y)/(2*z); if(qq<(-1)||1<qq)return 1;
 qq=I(max(-S,qq.l),min(S,qq.r));
 V T=W+e*qq-rot(e)*rt(1-sq(qq));
 v[10]=norm(T-X);v[11]=norm(T-Y);v[12]=norm(T-R);
 v[13]=I(2*S-D2.r,S);
 v[14]=norm(T-N);v[15]=norm(T-S0);for(int j=14;j<=15;j++)if(v[j].l<=S&&S<=v[j].r)v[j]=I(0,S);

 L mi=minsep();for(I a:v)if(a.r<mi)return 1;
 if(!fit(v,16))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,v,16,depth))return 3;
 return 0;
}
int main(){
 na=8;need=15;nlow=2;
 for(mode=0;mode<=1;mode++){
   long long ct[4]{};
   visits=0;
   I a(S/512,S);
   for(int i=0;i<64;i++){
      I b(max(S/512,S*i/64),S*(i+1)/64);
      run(Box{a,a,b},0,14,test,ct);
   }
   printf("mode %d open %lld bounds %lld stabs %lld population %lld visits %lld\n",mode,ct[0],ct[1],ct[2],ct[3],visits);
   assert(!ct[0]);
 }
}
