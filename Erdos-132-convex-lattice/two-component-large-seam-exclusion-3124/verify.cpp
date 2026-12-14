#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
#include <cstring>
using namespace std;
#ifdef NDEBUG
#error Run with assertions enabled
#endif
// 3124: exact local coverings at a large selected displacement.
// Shared interval primitives and population cover adapted from 3117.
// The chart list below distinguishes genuinely different hypotheses. In particular,
// paired cut endpoints need NOT be low to the auxiliary sites.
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

V operator*(I s,V p){return {s*p.x,s*p.y};}
V operator*(V p,V q){return {p.x*q.x-p.y*q.y,p.x*q.y+p.y*q.x};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));
 return true;
}
using Box=array<I,3>;

// Reinitialized for each primary box before any use.
I D2,low;
L minimum,maximum;                         // enclosing m^2
long long visits,bridgeVisits;
bool slot(I *vals,int &n,I v,bool allow1=false){
 if(allow1&&!(v<1||I(1)<v))return true;     // permit an actual unit
 if(!cut(v,low))return false;
 assert(n<32);
 vals[n++]=v;
 return true;
}
// Intervals for forced low squared distances, factor 3.733 to rank two, then four.
// The final advance to the required top low may use all remaining stabs.
bool fit(I *m,int n){
 assert(n>=1&&n<=80);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,minimum),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(num==2?(3733*c+999)/1000:4*c,b):min(maximum,b);
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  int na;unsigned isolate; // contacts to these anchor bits are forced low
  V found[32],A[16];
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[80];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d||(((1u<<i)&isolate)&&S<d.l))return false;
    // At unflagged anchors, permit a free high contact if d meets 1 or D2.
    if((1u<<i)&isolate||d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>7500)return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return false;}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     assert(n<32);found[n++]=B;
     return n>=23-na;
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


// Return true unless fewer than 23-na sites suffice for a complete cover.
// The previous fit sorted the base intervals by upper endpoint.
bool population(V* A,int na,unsigned isolate,I* vals,int nb){
 assert(na==7||na==8);
 L mi=minimum;
 I known[32];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 Cover c;
 c.na=na;c.isolate=isolate;c.minSq=mi;
 copy_n(A,na,c.A);
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits+=c.visits;
 return ok;
}

// Full vacancy F. There is an actual further mate T of Z, not a
// hypothetical three-step mark. K=T-R; t=RT is a secondary parameter.
struct Bridge{
 I D,p,z;
 V N,C,B,Y,r;
 V *P;
 int depth;
 bool test(I t,int div,I* base){
  ++bridgeVisits;
  if(t*z<D*(D-1))return false;
  I s=t/(2*D),c=F(t/D);
  I cz=r.y,sz=r.x;
  I cosA=1-2*sq(sz),sinA=2*sz*cz;
  V K=-t*V{sinA*c+cosA*s,cosA*c-sinA*s};
  I w=D2-2*z*t*(cz*c-sz*s);
  I vals[32];copy_n(base,12,vals);
  int n=12;
  if(!slot(vals,n,sq(t)))return false;
  if(!slot(vals,n,w,true))return false;
  if(!slot(vals,n,w-p-2*dot(K,N),true))return false;
  if(!slot(vals,n,norm(K-C),true))return false;
  if(!slot(vals,n,norm(K-B)))return false;
  if(!slot(vals,n,w+norm(Y)-2*dot(K+P[1],Y)))return false;
  if(!fit(vals,n))return false;
  if(div<(depth<=8?5:depth-3)){
   L md=(t.l+t.r)/2;
   if(test(I(t.l,md),div+1,base))return true;
   return test(I(md,t.r),div+1,base);
  }
  if(depth>=10){
    P[7]=K+P[1];
    if(!population(P,8,96,vals,n))return false;
  }
  return true;
 }
};
int full(Box b,int depth,bool oldControl=false){
 auto [D,x,z]=b;
 D2=sq(D);
 if(D2.l*3>4*S)return 1;
 I p=D2-1;
 if(!cut(z,I(S/10,2*S-D.l))||!cut(x,I(p.l,S)))return 1;
 I y=p/x;
 if(!cut(y,I(p.l,S)))return 1;
 I m=p/(rt(D2-sq(2-D)/4)+F(2-D));
 if(!cut(m,I(S/10,S/5)))return 1;
 minimum=sq(I(max(S/10,D.l-S),S)).l;maximum=sq(m).r;
 if(minimum>maximum)return 1;
 low=I(minimum,S);
 I f=F(x),g=F(y),h=F(x-y),zh=rt(D2-sq(z)/4);
 I half(S/2,S/2),c=(y-2*x)/(4*(f+h));
 V W{0,0},R{D,0},e{(x+y)/(2*D),-h/D},r{z/(2*D),zh/D};
 V N=x*e,C=-y*e,B=y*(-half*e+c*J(e));
 V S0=R+C,X=R+B,Y=(x/2)*e+(x*(2*y-x)/(4*(h+g)))*J(e);
 V Z=z*r;
 I vals[32]={sq(x),sq(y),sq(z),norm(B),norm(Y),1-p-2*dot(B,Y),
     norm(Z-N),1-2*dot(C,Z),1-2*dot(B,Z),norm(Y-Z),
     I(2*S-D2.r,S),I(minimum,maximum)};
 for(int i=0;i<12;i++)if(!cut(vals[i],low))return 1;
 if(!fit(vals,12))return 2;
 if(depth>=7){
  V P[10]={W,R,N,S0,Z,X,Y};
  if(oldControl)return population(P,7,96,vals,12)?0:3;
  Bridge bridge{D,p,z,N,C,B,Y,r,P,depth};
  if(!bridge.test(I(S/10,2*S-D.l),0,vals))return 3;
 }
 return 0;
}

// V and C: a real marked switch WT=1; the selecting isolate belongs
// to R or Z. A paired cut N,X gives h>=m, whereas V gives h>=D^2-1.
int marked(Box b,int depth,bool cutPair,bool atZ,bool swap){
 auto [D,z,h]=b;
 D2=sq(D);
 if(D2.l*3>4*S)return 1;
 I p=D2-1;
 if(!cut(z,I(S/10,2*S-D.l))||!cut(h,I(cutPair?S/10:p.l,S)))return 1;
 I j=p/(2*z),k=p/(2*h);
 I q=z/2-j;
 if(!cut(q,I(-S,S)))return 1;
 I c=(h/2+k)/D;
 if(!cut(c,I(0,S)))return 1;
 I s=z/(2*D),f=F(z/D),w=rt(1-sq(q)),g=rt(1-sq(c));
 V e{s,f},W{0,0},R{D,0},Z=z*e;
 I v=(z+j)/(D*f+w);
 V B=j*(v*J(e)-e),T=R+B;
 I t2=sq(j)*(1+sq(v));
 if(!cut(t2,I(S/100,sq(2-D).r)))return 1;
 I t=rt(t2);
 I x=atZ?t:z;
 I m=p/(rt(D2-sq(x)/4)+F(x));
 if(!cut(m,I(S/10,S/5)))return 1;
 minimum=sq(m).l;maximum=sq(m).r;
 low=I(minimum,S);
 V H=atZ?(m/rt(D2-t2/4))*(R+(I(1)/2)*B-Z):m*V{-f,s};
 V Y=atZ? Z+H:R+H;
 V d{c,-g},N=h*d;
 I b0=(k-h)/(F(h)+D*g);
 V C=k*(b0*J(d)-d),X=R+C;
 I C2=sq(k)*(1+sq(b0));
 if(swap){N=R-N;X=W-C;}
 I vals[42]={sq(z),t2,sq(m),sq(h),I(2*S-D2.r,S)};
 int n=5;
 if(!slot(vals,n,swap?1+sq(z)-2*dot(Z,N):norm(Z-N)))return 1;
 if(!slot(vals,n,swap?norm(B+h*d):1-p-2*dot(B,N),true))return 1;
 if(!slot(vals,n,C2))return 1;
 if(!slot(vals,n,swap?norm(C+Z):1-2*dot(C,Z)))return 1;
 if(!slot(vals,n,swap?1+C2+2*dot(C,T):norm(C-B)))return 1;
 if(!atZ){
  if(!slot(vals,n,swap?1+sq(m)+2*dot(H,R+C):norm(C-H)))return 1;
  if(!slot(vals,n,swap?norm(H+h*d):1+sq(m)+2*dot(H,R-N)))return 1;
  if(!slot(vals,n,t2+sq(m)-2*dot(B,H)))return 1;
 }else{
  if(!slot(vals,n,swap?norm(C+Y):1-p-2*dot(C,Y)))return 1;
  if(!slot(vals,n,swap?1-p+2*dot(Y,h*d):norm(Y-N)))return 1;
  if(!slot(vals,n,sq(z)+sq(m)+2*dot(Z,H)))return 1;
 }
 if(!fit(vals,n))return 2;
 if(depth>=11){
  V P[10]={W,R,Z,T,N,X,Y};
  if(!population(P,7,cutPair?64:96,vals,n))return 3;
 }
 return 0;
}

// A: the first two (retained) pivots are both selected.
// WT may be low; only Y,U (not N or X) require low auxiliary contacts.
int adjacent(Box b,int depth,bool swap){
 auto [D,z,h]=b;
 D2=sq(D);
 if(D2.l*3>4*S)return 1;
 I p=D2-1;
 if(!cut(z,I(S/10,2*S-D.l))||!cut(h,I(S/10,S)))return 1;
 I k=p/(2*h);
 I c=(h/2+k)/D;
 if(!cut(c,I(0,S)))return 1;
 I s=z/(2*D),f=F(z/D),g=rt(1-sq(c));
 V e{s,f},W{0,0},R{D,0},Z=z*e;
 I s3=s*(3-4*sq(s)),c3=f*(1-4*sq(s));
 V B=z*V{-s3,-c3},T=R+B;
 I wt2=sq(D-sq(z)/D);
 if(wt2.l>S)return 1;
 I m=p/(rt(D2-sq(z)/4)+F(z));
 if(!cut(m,I(S/10,S/5)))return 1;
 minimum=sq(m).l;maximum=sq(m).r;
 low=I(minimum,S);
 V A=m*V{-f,s},Y=R+A,H=m*V{c3,-s3},U=Z+H;
 V d{c,-g},N=h*d;
 I b0=(k-h)/(F(h)+D*g);
 V C=k*(b0*J(d)-d),X=R+C;
 I C2=sq(k)*(1+sq(b0));
 if(swap){N=R-N;X=W-C;}
 I vals[42]={sq(z),sq(m),sq(h),I(2*S-D2.r,S)};
 int n=4;
 if(!slot(vals,n,wt2,true))return 1;
 if(!slot(vals,n,swap?1+sq(z)-2*dot(Z,N):norm(Z-N)))return 1;
 if(!slot(vals,n,swap?norm(B+h*d):wt2-p-2*dot(B,N),true))return 1;
 if(!slot(vals,n,C2))return 1;
 if(!slot(vals,n,swap?norm(C+Z):1-2*dot(C,Z)))return 1;
 if(!slot(vals,n,swap?wt2+C2+2*dot(C,T):norm(C-B)))return 1;
 if(!slot(vals,n,swap?1+sq(m)+2*dot(A,R+C):norm(C-A)))return 1;
 if(!slot(vals,n,swap?norm(A+h*d):1+sq(m)+2*dot(A,R-N)))return 1;
 if(!slot(vals,n,sq(z)+sq(m)-2*dot(B,A)))return 1;
 if(!slot(vals,n,swap?norm(C+U):1-p-2*dot(C,U)))return 1;
 if(!slot(vals,n,swap?1-p+2*dot(U,h*d):norm(U-N)))return 1;
 if(!slot(vals,n,sq(z)+sq(m)+2*dot(Z,H)))return 1;
 if(!slot(vals,n,sq(D-2*m*f)))return 1;
 if(!fit(vals,n))return 2;
 if(depth>=11){
  V P[10]={W,R,Z,T,N,X,Y,U};
  if(!population(P,8,192,vals,n))return 3;
 }
 return 0;
}

// E: regular decorated P4 and one exterior unit witness.
// ZN and TN are strict lows in the two-four-path application.
int exterior(Box b,int depth,bool swap){
 I D=b[0],h=b[1];
 D2=sq(D);
 I p=D2-1;
 I z=rt(D*(D-1));
 I k=p/(2*h);
 I c=(h/2+k)/D;
 if(!cut(c,I(0,S)))return 1;
 I s=z/(2*D),f=F(z/D),g=rt(1-sq(c));
 V e{s,f},W{0,0},R{D,0},Z=z*e;
 I s3=s*(3-4*sq(s)),c3=f*(1-4*sq(s));
 V B=z*V{-s3,-c3},T=R+B;
 I m=p/(rt(D2-sq(z)/4)+F(z));
 if(!cut(m,I(S/10,S/5)))return 1;
 minimum=sq(m).l;maximum=sq(m).r;
 low=I(minimum,S);
 V A=m*V{-f,s},Y=R+A,H=m*V{c3,-s3},U=Z+H;
 V d{c,-g},N=h*d;
 if(swap)N=R-N;
 I vals[42]={sq(z),sq(m),sq(h),I(2*S-D2.r,S)};
 int n=4;
 if(!slot(vals,n,swap?1+sq(z)-2*dot(Z,N):norm(Z-N)))return 1;
 if(!slot(vals,n,swap?norm(B+h*d):1-p-2*dot(B,N)))return 1;
 if(!slot(vals,n,swap?norm(A+h*d):1+sq(m)+2*dot(A,R-N)))return 1;
 if(!slot(vals,n,sq(z)+sq(m)-2*dot(B,A)))return 1;
 if(!slot(vals,n,swap?1-p+2*dot(U,h*d):norm(U-N)))return 1;
 if(!slot(vals,n,sq(D-2*m*f)))return 1;
 if(!fit(vals,n))return 2;
 V P[10]={W,R,Z,T,N,Y,U};
 if(depth>=8&&!population(P,7,96,vals,n))return 3;
 return 0;
}

// R: the first three turns are tau; the first two pivots are selected.
// In the five-path case the third selecting isolate is also present.
int regularPath(Box b,bool allThree){
 I D=b[0];
 D2=sq(D);
 if(D2.l*3>4*S)return 1;
 I p=D2-1;
 I z=rt(D*(D-1));
 I s=z/(2*D),f=F(z/D);
 V e{s,f},W{0,0},R{D,0},Z=z*e;
 I s3=s*(3-4*sq(s)),c3=f*(1-4*sq(s));
 V B=z*V{-s3,-c3},T=R+B;
 I m=p/(rt(D2-sq(z)/4)+F(z));
 if(!cut(m,I(S/10,S/5)))return 1;
 minimum=sq(m).l;maximum=sq(m).r;
 low=I(minimum,S);
 V A=m*V{-f,s},Y=R+A,H=m*V{c3,-s3},U=Z+H;
 I vals[42]={sq(z),sq(m),I(2*S-D2.r,S)};
 int n=3;
 if(!slot(vals,n,sq(z)+sq(m)-2*dot(B,A)))return 1;
 if(!slot(vals,n,sq(z)+sq(m)+2*dot(Z,H)))return 1;
 if(!slot(vals,n,sq(D-2*m*f)))return 1;
 V P[10]={W,R,Z,T,Y,U};
 int na=6;unsigned isolate=48;
 V r{f,-s};
 {
  V Q=Z+z*(r*r*r*r*e);
  P[na++]=Q;
  if(!slot(vals,n,norm(Q)))return 1;
  if(!slot(vals,n,norm(Q-Y)))return 1;
  if(!slot(vals,n,norm(Q-U)))return 1;
  if(allThree){
    V H3=T-m*(r*r*r*r*r);
    P[na++]=H3;isolate|=128;
    if(!slot(vals,n,norm(H3)))return 1;
    if(!slot(vals,n,norm(H3-R)))return 1;
    if(!slot(vals,n,norm(H3-Y)))return 1;
    if(!slot(vals,n,norm(H3-U)))return 1;
  }
 }
 if(!fit(vals,n))return 2;
 if(!population(P,na,isolate,vals,n))return 3;
 return 0;
}

enum Chart { FULL, VR0, VZ0, VR1, VZ1, CR, CZ, A0, A1, E0, E1, R5, R6, END };
const char* name[]={"F","VR0","VZ0","VR1","VZ1","CR","CZ","A0","A1","E0","E1","R5","R6"};

int test(Chart k,Box b,int d){
 switch(k){
 case FULL:return full(b,d);
 case VR0:case VZ0:case VR1:case VZ1:
  return marked(b,d,false,k==VZ0||k==VZ1,k==VR1||k==VZ1);
 case CR:case CZ:return marked(b,d,true,k==CZ,false);
 case A0:case A1:return adjacent(b,d,k==A1);
 case E0:case E1:return exterior(b,d,k==E1);
 case R5:case R6:return regularPath(b,k==R5);
 default:assert(false);return 0;
 }
}
long long leaves[4],nodes;
void go(Chart k,Box b,int d){
 ++nodes;
 int r=test(k,b,d);
 int maxDepth=k>=R5?12:k>=E0?14:15;
 if(r||d>=maxDepth){
  if(!r&&!leaves[0]){
   fprintf(stderr,"%s open box in grid units:",name[k]);
   for(auto x:b)fprintf(stderr," [%lld,%lld]",(long long)x.l,(long long)x.r);
   fprintf(stderr,"\n");
  }
  ++leaves[r];return;
 }
 int first=k>=R5?0:k>=E0?1:2;
 int bits=k>=R5?1:k>=E0?(d<4?1:2):(d<3?2:3);
 for(int mask=0;mask<(1<<bits);mask++){
  Box v=b;
  for(int j=0;j<bits;j++){
   I& h=v[first-j];
   L u=(h.l+h.r)/2;
   assert(h.l<u&&u<h.r);
   if((mask>>j)&1)h.l=u;else h.r=u;
  }
  go(k,v,d+1);
 }
}

void regression(){
 Box b{I(19394134016LL,19394428928LL),I(8999452672LL,8999927808LL),
       I(6122029056LL,6122504192LL)};
 visits=bridgeVisits=0;
 int old=full(b,15,true);
 long long oldVisits=visits;
 visits=0;
 int now=full(b,15);
 printf("control old=%d visits=%lld new=%d bridge=%lld visits=%lld\n",
        old,oldVisits,now,bridgeVisits,visits);
 assert(!old&&oldVisits==1373&&now==3&&bridgeVisits==31&&!visits);
}

int main(int argc,char**argv){
 assert(argc==1||argc==2);
 regression();
 printf("chart nodes bounds stabs secondary open bridge visits\n");
 bool any=false;
 for(int m=0;m<END;m++){
  Chart k=Chart(m);
  if(argc==2&&strcmp(name[k],argv[1])!=0)continue;
  any=true;
  fill_n(leaves,4,0LL);nodes=visits=bridgeVisits=0;
  int upper=k==CR||k==CZ?143:k==E0||k==E1||k==R6?144:148;
  I z(3*S/32,S);
  go(k,Box{I(139*S/128,upper*S/128),z,z},0);
  printf("%s %lld %lld %lld %lld %lld %lld %lld\n",name[k],nodes,
         leaves[1],leaves[2],leaves[3],leaves[0],bridgeVisits,visits);
  fflush(stdout);assert(!leaves[0]);
 }
 assert(any);
}
