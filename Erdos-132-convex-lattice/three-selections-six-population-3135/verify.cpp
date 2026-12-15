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
// 3135: induced six path, three equal selected displacements.
// Inherited interval conventions from 3117. No mask or rich-label premise.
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
 assert(na==9);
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

// Three selected pivots and one free.
I mid(I x,int side){return side? I(x.r,x.r):I(x.l,x.l);}
L wid(I x){return x.r-x.l;}
V conjv(V a){return {a.x,-a.y};}
V half(I t){I c=1/rt(1+sq(t));return {c,c*t};}
V spin(I t){I q=1/(1+sq(t));return {q*(1-sq(t)),2*q*t};}
// Angle in [-0.58,4.64], negative only for angle zero index.
V enclose(V A,V B,bool both=false){
  I x{min(A.x.l,B.x.l),max(A.x.r,B.x.r)};
  I y{min(A.y.l,B.y.l),max(A.y.r,B.y.r)};
  if(both){
   if(A.y.l<=0 && B.y.r>=0)x.r=S;
  }else{
   if(A.y.r>=0 && B.y.l<=0)x.l=-S;
   if(A.x.r>=0 && B.x.l<=0)y.r=S;
  }
  return {x,y};
}
int M;
long long total,pruned[12],open;
int high;
double zz(L i){return i/(double)S;}
void print(Box b){
 for(auto x:b)printf("[%.12f,%.12f] ",zz(x.l),zz(x.r));
 puts("");
}
int eval3(Box box,int depth){
 I D=box[0],T=box[1],Q=box[2];
 D2=sq(D);
 I p=D2-1;
 V h1=half(mid(T,0)),h2=half(mid(T,1)),j1=half(mid(Q,0)),j2=half(mid(Q,1));
 V h=enclose(h1,h2),j=enclose(j1,j2);
 I X=2*D*h.y,Y=2*D*j.y;
 if(!cut(X,I(0,S))||!cut(Y,I(0,S)))return 1;
 I q=p/(D*h.x+F(X));
 minimum=S/(512*512);maximum=sq(q).r;

 if(minimum>maximum)return 1;
 low={minimum,S};
 I A[5],R=D/(2*h.x),R2=sq(R),R1=R-q;
 if(R1.r<=0)return 1;
 // crude adjacent products and angular caps
 if(X*X<D*(D-1)||X*Y<D*(D-1))return 1;
 V ca=spin(mid(T,0)),cb=spin(mid(T,1));
 V pa=ca,pb=cb;
 V z[5];
 z[0]=enclose(j1*conjv(h2),j2*conjv(h1),true);
 V ra=j1*conjv(h1),rb=j2*conjv(h2);
 for(int k=1;k<=5-M;k++){
  if(k>1) {pa=pa*ca;pb=pb*cb;}
  ra=ca*ra;rb=cb*rb;
  V a=enclose(pa,pb);
  z[k]=enclose(ra,rb);
  if(k%2){z[k]={-z[k].x,-z[k].y};a.x=-a.x;}
  A[k]=2*(1-a.x);
 }
 // same piece list
 I m[64];int nb=0;
 if(!slot(m,nb,sq(q))||!slot(m,nb,sq(Y)))return 2;
 for(int k=2;k<=5-M;k++){
  if(!slot(m,nb,k==2?sq(X):R2*A[k],k>=3))return 3;
  if(k<=4-M&&!slot(m,nb,sq(q)+R*R1*A[k]))return 3;
 }
 for(int k=1;k<=3-M;k++)if(!slot(m,nb,sq(R1)*A[k]))return 3;
 V P[10],W[10];P[M]={0,0};
 for(int i=0;i<=5;i++)if(i!=M){
   int k=abs(i-M);
   for(int a=0;a<=int(i>0&&i<5);a++){
     V v=(a?R1:R)*z[k]-R*z[0];
     if(i<M)v=conjv(v);
     (a?W:P)[i]=v;
   }
 }
 int n=6;for(int i=1;i<5;i++)if(i!=M)P[n++]=W[i];
 for(int i=0;i<M;i++)for(int a=0;a<=(i!=0);a++)
 for(int j=M+1;j<=5;j++)for(int b=0;b<=(j!=5);b++){
   if(!a&&!b&&j-i==2)continue;
   V v=(a?W:P)[i]-(b?W:P)[j];
   if(!slot(m,nb,norm(v),!a&&!b&&(j-i==3||j-i==4)))return 4;
 }
 if(!fit(m,nb))return 5;
 if(depth>=15&&!population(P,n,m,nb))return 6;
 return 0;
}
void go(Box box,int depth){
 ++total;high=max(high,depth);
 int r=eval3(box,depth);
 if(r){pruned[r]++;return;}
 if(depth>=40){if(open++<8)print(box);return;}
 int i=0; for(int j=1;j<3;j++)if(wid(box[j])>wid(box[i]))i=j;
 I h=box[i];L t=(h.l+h.r)/2;assert(t>h.l&&t<h.r);
 box[i].r=t;go(box,depth+1);
 box[i].l=t;box[i].r=h.r;go(box,depth+1);
}
int main(){
 for(M=1;M<=2;M++){
  total=visits=high=open=0;fill_n(pruned,12,0LL);
  go(Box{I(S+S/600,13*S/10+1),I(0,58*S/100),I(0,58*S/100)},0);
  printf("M=%d max=%d nodes=%lld aux=%lld open=%lld",M,high,total,visits,open);
  for(int i=1;i<7;i++)printf(" p%d=%lld",i,pruned[i]);
  puts("");assert(!open);
 }
}
