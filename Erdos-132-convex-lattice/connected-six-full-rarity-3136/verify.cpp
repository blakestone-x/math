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
// 3136: two supplementary six-path geometries.
// Same interval, rank and population routines as 3135 (eight or nine anchors).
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
long long visits;
bool slot(I *vals,int &n,I v,bool allow1=false){
 if(allow1&&!(v<1||I(1)<v))return true;     // permit an actual unit
 if(!cut(v,low))return false;
 assert(n<64);
 vals[n++]=v;
 return true;
}
// Intervals for forced low squared distances, factor four at each rank.
// The final advance to one may use all remaining ranks.
bool fit(I *m,int n){
 assert(n>=1&&n<=128);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,minimum),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(4*c,b):min(maximum,b);
  }while(c<a);
 }
 return (LL(c)<<(2*(10-num)))>=S;
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  int na;
  V found[32],A[16];
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[128];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    // At all anchors, permit a free high contact if d meets 1 or D2.
    if(d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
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
     return n>=19-na;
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


// Return true unless fewer than 19-na sites suffice for a complete cover.
// The previous fit sorted the base intervals by upper endpoint.
bool population(V* A,int na,I* vals,int nb){
 assert(na==8||na==9);
 L mi=minimum;
 I known[32];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 Cover c;
 c.na=na;c.minSq=mi;
 copy_n(A,na,c.A);
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits+=c.visits;
 return ok;
}

// 0: bare cut with all switches. 1: extra terminal leaf and two minimum
// displacements. 2: both closing legs and both ordinary doubles, no cut.
int type,mask;
bool regression=false;
constexpr int naux=16;
long long total,pruned[20],open;int high;
L wid(I x){return x.r-x.l;}
bool clip1(I &v){return cut(v,I(-S,S));}
bool clipV(V &v){return clip1(v.x)&&clip1(v.y);}
bool clipD(V &v,I D){return cut(v.x,I(-D.r,D.r))&&cut(v.y,I(-D.r,D.r));}
I qshift(I x){return (D2-1)/(rt(D2-x/4)+rt(1-x/4));}
// Any cut in a bare path has its two ends inside K.
bool cutPossible(V* P){
 constexpr int a[8]={1,2,1,1,0,1,1,2},b[8]={0,1,1,2,1,-2,-1,-1};
 int lo[8],hi[8];fill_n(lo,8,10000);fill_n(hi,8,-10000);
 const L u=S/32;
 for(int i=-32;i<32;i++)for(int j=-32;j<32;j++){
  V W{I(i*u,(i+1)*u),I(j*u,(j+1)*u)};
  bool ok=true;for(int k=0;k<6;k++)if(S<norm(W-P[k]).l){ok=false;break;}
  if(ok) for(int k=0;k<8;k++){
    int v=a[k]*i+b[k]*j;
    lo[k]=min(lo[k],v+min(0,b[k]));
    hi[k]=max(hi[k],v+a[k]+max(0,b[k]));
  }
 }
 for(int k=0;k<8;k++){
  int h=hi[k]-lo[k];
  if(h>=0&&16*h*h>=15*32*32*(a[k]*a[k]+b[k]*b[k]))return true;
 }
 return false;
}
struct Test{
 V P[16];
 I sp[5],sval[5],D,m[64];
 int n,nb=0;
 int append(V H,int a,int b){
  for(int i=0;i<n;i++)if(i!=a&&i!=b)
    if(!slot(m,nb,norm(P[i]-H)))return 0;
  P[n++]=H;return 1;
 }
 int get(I s,I a,I b,int depth){
   // type 0: bare alternating switches; type 1: terminal restored; type 2: trapezoid
   V X,Y;I md;
   low={S/(512*512),S};minimum=low.l;maximum=S;
   bool common=(type==1);
   m[0]=0;
   if(type<2){
    I c=rt(1-sq(a)),d=rt(1-sq(b));
    I v=1-8*a*b*(c*d-a*b);
    if(!cut(v,I(S*100/169,S)))return 1;
    D=1/rt(v);
    if(!cut(D,I(S+S/600,S*13/10+1)))return 1;
    D2=sq(D);
    I xx=2*D*a,yy=2*D*b;
    if(!cut(xx,I(0,S))||!cut(yy,I(0,S)))return 1;
    V f{1-2*sq(a),2*a*c},g{1-2*sq(b),2*b*d};
    P[1]={0,0};P[2]={-D,0};
    P[0]=xx*V{a,c}+P[2];
    P[3]=yy*V{-b,d};
    P[4]=P[2]+xx*(g*V{a,-c});
    P[5]=P[3]+yy*(g*f*V{-b,d});
    n=6;
    sp[1]=sp[3]=sq(xx);sp[2]=sp[4]=sq(yy);
    if(type==1){
      // At least one selector outside the split at pivot 1 is used, so m is known.
      md=qshift((mask&4)?sp[3]:sp[2]); // mask bit j-1
      I e=md/(2*D),l=rt(1-sq(e));
      P[6]=P[0];n++;
      P[0]=P[6]+md*V{2*a*c*l+f.x*e,f.x*l-2*a*c*e};
      I zs=2*D*(a*l+c*e);
      if(!cut(zs,I(0,S)))return 1;
      sp[1]=sq(zs);
    }
   }else{
    D=s;D2=sq(s);I delta=a,t=b,k=rt(1-sq(t));
    I h=rt(1-sq(delta)),c=rt(D2-1+sq(delta));
    I x=c+delta,y=c-delta;
    if(!cut(x,I(0,S))||!cut(y,I(0,S)))return 1;
    P[0]={-x/2,0};P[5]={x/2,0};
    P[1]={y/2,h};P[4]={-y/2,h};
    X={0,F(x)};Y={0,h-F(y)};
    I a1=2*D*t;if(!cut(a1,I(0,S)))return 1;
    sp[1]=sq(a1);
    V w=2*t*V{c*t-h*k,c*k+h*t};
    P[2]=P[0]+w;V v=V{delta,h}-w;
    I a3=rt(norm(v));
    if(!cut(a3,I((D*(D-1)).l,S)))return 2;
    sp[3]=sq(a3);
    V r=(1/a3)*v;if(!clipV(r))return 2;
    P[3]=P[4]-I(1)/2*v-rt(D2-sp[3]/4)*J(r);
    sp[2]=norm(P[1]-P[3]);sp[4]=norm(P[5]-P[3]);
    n=6;
   }
   for(int j=1;j<=4;j++){
    if(!cut(sp[j],low))return 3;
    if(j>1&&sp[j]*sp[j-1]<D2*sq(D-1))return 3;
    if(mask>>(j-1)&1){
     I q=qshift(sp[j]);sval[j]=q;
     if(common)minimum=max(minimum,sq(q).l);
     maximum=min(maximum,sq(q).r);
    }
   }
   if(maximum<minimum)return 4;
   low.l=minimum;
   for(int j=0;j<n;j++)if(!clipD(P[j],I(2)))return 5;
   for(int i=0;i<6;i++)for(int j=i+2;j<6;j++){
     if((type==2&&j==i+4)||(type<2&&j==i+3&&(i||type==0)))continue;
     I t=j==i+2?sp[i+1]:norm(P[i]-P[j]);
     if(!slot(m,nb,t,j==i+3||j==i+4))return 6;
   }
   if(type==1){
     for(int j:{0,2,4,5})if(!slot(m,nb,j==0?sq(md):(j==2?sp[3]:norm(P[6]-P[j])),j>=4))return 7;
   }
   if(type==2){
     if(!append(X,0,5)||!append(Y,1,4))return 8;
   }
   for(int j=1;j<=4;j++)if(mask>>(j-1)&1){
     I q=sval[j];
     if(!slot(m,nb,sq(q)))return 9;
     V H=P[j]+q/(2*rt(D2-sp[j]/4))*(P[j-1]+P[j+1]-2*P[j]);
     if(!append(H,j-1,j+1))return 9;
   }
   if(!fit(m,nb))return 10;
   if(!regression&&type==0&&depth>=16&&D.l>122*S/100&&!cutPossible(P))return 12;
   if(depth>=naux&&!population(P,n,m,nb))return 11;
   return 0;
 }
};
void go(Box box,int depth){
 ++total;high=max(high,depth);
 Test tt;int r=tt.get(box[0],box[1],box[2],depth);
 if(r){pruned[r]++;return;}
 if(regression && depth>=31){
   ++open;assert(type==0 && !cutPossible(tt.P));
   printf("witness mask=%d a=[%lld,%lld] b=[%lld,%lld] cut=excluded\n",
       mask,(long long)box[1].l,(long long)box[1].r,(long long)box[2].l,(long long)box[2].r);
   return;
 }
 assert(depth<40);
 int i=0; for(int j=1;j<3;j++)if(wid(box[j])>wid(box[i]))i=j;
 I h=box[i];L t=(h.l+h.r)/2;assert(t>h.l&&t<h.r);
 box[i].r=t;go(box,depth+1);
 box[i].l=t;box[i].r=h.r;go(box,depth+1);
}
void chart(int k,int selected){
 type=k;mask=selected;
 total=visits=open=high=0;fill_n(pruned,20,0LL);
 if(type==2)go(Box{I(S+S/600,13*S/10+1),I(-S/2,S/2),I(0,S/2)},0);
 else go(Box{I(0),I(0,S/2),I(0,S/2)},0);
 printf("type=%d mask=%d depth=%d nodes=%lld aux=%lld %s=%lld",
        type,mask,high,total,visits,regression?"witnesses":"open",open);
 for(int i=1;i<=12;i++)printf(" p%d=%lld",i,pruned[i]);
 puts("");fflush(stdout);assert(regression||!open);
}
int main(int argc,char**argv){
 assert(argc==1||(argc==2&&!strcmp(argv[1],"regression")));
 regression=(argc==2);
 for(int b:{3,5,6,9})chart(0,b);
 if(!regression){
   for(int b:{3,5,6,9,10,12})chart(1,b);
   for(int b:{1,2})chart(2,b);
 }
}
