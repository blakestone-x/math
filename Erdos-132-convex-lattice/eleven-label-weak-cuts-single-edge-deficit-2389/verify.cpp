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
// Eleven labels: a single-edge charge and a marked four-edge terminal.
// Arithmetic, rank and population tests adapted from 2367 and 2375.
// All auxiliary ranks allowed at all anchors.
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


I D2;int mode,na,need;
// Intervals for forced low squared distances, factor 3.733 to rank two, then four.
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
   c=c?min(num==2?(3733*c+999)/1000:4*c,b):b;
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[16],A[8];
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[26];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    // Allow a free high contact if d meets 1 or D2.
    if(d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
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
      if(small(b)){found[i]=b;return false;}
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


V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,3>;

long long visits;

long long filters[2];
L minsep(){return max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);}

// Returns true unless this parameter box is certified impossible.
// vals has already been sorted and checked by fit.
bool population(V* A,I* vals,int nb,int depth){
 if(depth<8)return true;

 L mi=minsep();
 I known[11];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 if(n==9){
    known[9]=1;known[10]=D2;
    I rd=I(1)/(2*rt(D2));
    auto meets=[&](I x,int n){for(int i=0;i<n;i++)if(!(known[i]<x||x<known[i]))return true;return false;};
    int ct=0;
    for(I a:known)for(I b:known){
      I xx=(D2+a-b)*rd,yy=a-sq(xx);if(yy.r<0)continue;
      I q=rt(yy);
      for(int sg:{-1,1}){
        V B{xx,sg*q};
        bool ok=true;for(int j=2;j<na&&ok;j++)ok=meets(norm(B-A[j]),11);if(ok&&++ct>=need)return true;
      }
    }
    if(ct<need){filters[0]++;return false;}
 }
 Cover c;
 copy(A,A+na,c.A);c.minSq=mi;
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits+=c.visits;
 if(!ok){filters[1]++;return false;}
 return true;
}

int single(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;if(159<1000*p)return 1;
 D2=1+p;
 I low(minsep(),S),v=p/z;
 if(!cut(v,I(0,2*S)))return 1;
 I D=rt(D2),f=F(x),g=F(y),h=F(x-y),zt=F(z),zh=F(z-v);
 I half(S/2,S/2),c=(y-2*x)/(4*(f+h)),A=(v-2*z)/(4*(zt+zh));
 V W{0,0},R{D,0},e{(x+y)/(2*D),-h/D},r{(z+v)/(2*D),zh/D};
 V N=x*e,C=-y*e,B=y*(-half*e+c*J(e));
 V S0=R+C,X=R+B,Y=(x/2)*e+(x*(2*y-x)/(4*(h+g)))*J(e);
 V Z=z*r,E=v*(-half*r-A*J(r)),T=R+E;
 I vals[16]={sq(x),sq(y),sq(z),norm(B),norm(Y),1-p-2*dot(B,Y),
     norm(Z-N),1-p-2*dot(C,Z),1-p-2*dot(B,Z),norm(Y-Z),
     1-p-2*dot(E,N),norm(C-E),norm(B-E),1-p-2*dot(Y,E),
     norm(E),I(2*S-D2.r,S)};
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,16))return 2;
 V sites[8]={W,R,N,S0,X,Y,Z,T};
 return population(sites,vals,16,depth)?0:3;
}

int terminal(Box b,int depth){
 auto [y,rho,q]=b; I x=mode==2?y:y*rho,z=mode==2?y*rho:y; I p=y*rho*q;if(140<1000*p)return 1;
 D2=1+p;
 I m2=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 L mi=max(S/262144,m2.l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low)return 1;
 I a=mode==2?q*rho:q,beta=mode==2?q:q*rho;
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
 I vals[12]={sq(x),y2,sq(z),t2,u2,
    1-p+2*dot(E,N),norm(E+DS),norm(Z-N),1-2*dot(DS,Z),
    norm(U-N),1-p-2*dot(DS,U),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[8],norm(S0-Z))||
    !cut(vals[10],norm(S0-U)))return 1;
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,12))return 2;
 if(depth>=8){
    V sites[7]={W,R,N,S0,Z,T,U};
    if(!population(sites,vals,12,depth))return 3;
 }
 return 0;
}
int main(){

 for(mode=0;mode<=2;mode++){
   na=mode?7:8;need=23-na;
   long long ct[4]{};
   visits=0;
   fill(filters,filters+2,0);
   I a(S/512,S);
   if(mode==0)run(Box{a,a,a},0,15,single,ct);
   else run(Box{a,a,I(0,2*S)},0,16,terminal,ct);
   printf("mode %d open %lld bounds %lld stabs %lld population %lld (circle %lld cover %lld) visits %lld\n",mode,ct[0],ct[1],ct[2],ct[3],filters[0],filters[1],visits);
   fflush(stdout);assert(!ct[0]);
 }
}
