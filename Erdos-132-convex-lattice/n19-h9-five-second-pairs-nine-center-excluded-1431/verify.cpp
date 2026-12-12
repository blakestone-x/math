#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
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
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
 bool check(int n){
  unsigned long long bits=0;
  for(int i=0;i<n;i++){
   unsigned long long g=graph[i];
   for(int j=0;j<n;j++)if(M[j]<M[i])g|=(1ull<<j);
   graph[i]=g;
   bits|=g;
  }
  // At least one edge already. Six more give eight ordered lengths.
  for(int k=0;k<6;k++){
   unsigned long long mask=0;
   while(bits){
    int i=__builtin_ctzll(bits);
    mask|=graph[i];bits&=bits-1;
   }
   if(!mask)return false;
   bits=mask;
  }
  return bits;
 }
};

int filter(Test &q,int N0){
 I *m=q.M;
 for(int i=0;i<N0;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(N0))return 2;
 int l[N]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<N0;i++)for(int j=0;j<N0;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 3;}
  }
  if(!progress)break;
 }

 return 0;
}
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
void report(const char *name,long long *ct,long long *ext,long long *ctr){
 printf("%s: open %lld bounds %lld chain %lld gap %lld extension %lld\n",name,ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("center: bounds %lld chain %lld reached depth %lld\n",ext[0],ext[1],ext[2]);
 printf("last: bounds %lld chain %lld reached depth %lld\n",ctr[0],ctr[1],ctr[2]);
 assert(ct[0]==0);
}
namespace flip {
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,BW,FW,XW,YW,N,N2=N+6};
using Box=array<I,4>;
I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}

// S0 indexes P,W,B,F,X,Y,Q,C.
long long tr[3],tr2[3];
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)-rot(w)*(r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if(i==6&&!(z<1||1<z))z=q.M[BP]; // CQ may be marked; insert a duplicate here.
  else if(16384*z<1||1<z){tr[0]++;return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(t.check(N2)){tr[1]++;return false;}
 if(!d){
 tr[2]++;S0[7]=C;
 return true;
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;if(21<100*a*b*u)return 1;
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 // Counterclockwise order B,P,C,F,Q. Local scalar A is the cosine at Q.
 V W=X-(X-P)*(sq(w)/2)+rot(X-P)*(w*l(w));
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 v[QW]=norm(W);v[BW]=1-2*a*w*(l(a)*l(w)-a*w/4);v[FW]=norm(F-W);v[XW]=sq(w);v[YW]=norm(W-Y);
 q.edge(QX,FX);q.edge(BY,PY);
 if(int r=filter(q,N))return r;
 if(depth>=7){
 V sites[]={P,W,B,F,X,Y,Q,{}};
 if(!possible(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,S)},0,16,test,ct);
 report("flip",ct,tr,tr2);
}
}
namespace front {
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,PW,FW,XW,YW,N,N2=N+6};
using Box=array<I,4>;
I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}

// S0 indexes B,W,P,F,X,Y,Q,A. Local P,C in possible() denote B,A.
long long tr[3],tr2[3];
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)+rot(w)*(r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if(i==3&&!(z<1||1<z))z=q.M[BP]; // AF may be marked; insert a duplicate here.
  else if(16384*z<1||1<z){tr[0]++;return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(t.check(N2)){tr[1]++;return false;}
 if(!d){
 tr[2]++;S0[7]=C;
 return true;
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;if(21<100*a*b*u)return 1;
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 // Counterclockwise order B,P,F,Q (after the preceding center). Local scalar A is the cosine at Q.
 V W=X-(X-B)*(sq(w)/2)-rot(X-B)*(w*l(w));
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 v[QW]=norm(W);v[PW]=1-2*a*w*(l(a)*l(w)-a*w/4);v[FW]=norm(F-W);v[XW]=sq(w);v[YW]=norm(W-Y);
 q.edge(QX,FX);q.edge(BY,PY);
 if(int r=filter(q,N))return r;
 if(depth>=7){
 V sites[]={B,W,P,F,X,Y,Q,{}};
 if(!possible(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,S)},0,16,test,ct);
 report("front",ct,tr,tr2);
}
}
namespace leg {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HQ,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
bool other(Test &q,V *sites,I r,int depth,int n){
 V F=sites[2],H=sites[5],v=H-F;
 V E=F+v*(sq(r)/2)-rot(v)*(r*rt(1-sq(r)/4));
 I z=norm(E-sites[7]),p=rt(q.M[BP]*q.M[FQ]);if(z<1+p||1+p<z){ctr[0]++;return false;}
 Test t=q;int k=n;
 for(int j=0;j<7;j++)if(j!=5){
  I a=norm(E-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(t.check(k)){ctr[1]++;return false;}
 if(depth==0){ctr[2]++;return true;}
 L m=(r.l+r.r)/2;
 return other(q,sites,I(r.l,m),depth-1,n)||other(q,sites,I(m,r.r),depth-1,n);
}
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==2&&!(z<1||1<z))continue;
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return other(t,sites,I(S/128,S),13,n);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(21<100*a*b)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));I y=sq(a)*(I(1)/4+sq(ty));

 q.edge(FX,FQ);
 I be=rt(1-sq(h)/4);
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[XZ]=sq(h);m[PZ]=1-2*a*h*ch;m[FZ]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[QZ]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);
 I al=rt(1-sq(d)/4),cd=lb*al-b*d/4,sd=(lb*d+b*al)/2;
 m[HQ]=1-2*b*d*cd;
 m[HB]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[HP]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[HX]=sq(R)+sq(d)-2*d*R*sd;
 m[HZ]=sq(d*cd+h*ch)+sq(R-d*sd-h*sh);
 q.edge(HB,HP);
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=7){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{d*cd,d*sd},Z,{},Y};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 fill(ext,ext+3,0);fill(ctr,ctr+3,0);
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,2*S)},0,16,test,ct);
 report("leg",ct,ext,ctr);
}
}
namespace shortfull {
enum {BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,YZ,N0};
using Box=array<I,3>;
long long ext[3]{};
long long ctr[3]{};
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==2&&!(z<1||1<z))continue;
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(t.check(n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;return true;}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h]=box;if(1<6*a*b)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));m[PY]=sq(a)*(I(1)/4+sq(ty));
 m[XY]=sq(R);
 q.edge(FX,FQ);q.edge(PY,BP);
 I be=rt(1-sq(h)/4);
 I ch=la*be-a*h/4,sh=(la*h+a*be)/2;
 m[XZ]=sq(h);m[PZ]=1-2*a*h*ch;m[FZ]=m[FX]+sq(h)+b*h*(-ch+2*tx*sh);m[QZ]=m[FX]+sq(h)+b*h*(ch+2*tx*sh);
 m[YZ]=sq(R)+sq(h)-2*h*sh*R;
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=6){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V sites[8]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,{a/2,-L+lb},Z,{}};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S)},0,17,test,ct);
 report("short",ct,ext,ctr);
}
}
namespace chain {
using Box=array<I,3>;
int which,rel;
bool aux(Test &q,int n,V *vs,I p,I g,int d){
 V B=vs[0],F=vs[1],A=F-(F-B)*(sq(g)/(2*(1+p)))-rot(F-B)*(g*rt(1-sq(g)/(4*(1+p)))/rt(1+p));
 Test t=q;
 for(int i=1;i<8;i++){
    I y=i==1?sq(g):norm(A-vs[i]);
    if(16384*y<1||1<y)return false;
    t.M[n++]=y;
 }
 if(t.check(n))return false;
 if(!d)return true;
 L r=(g.l+g.r)/2;
 return aux(q,n-7,vs,p,I(g.l,r),d-1)||aux(q,n-7,vs,p,I(r,g.r),d-1);
}
int test(Box box,int depth){
 auto [h,u,v]=box;
 I a=h,b=h*u*v,c=h*u,d=h*v;
 if(which==1)swap(a,b);
 if(which==2||which==3){swap(a,c);swap(b,d);}
 if(which==3)swap(c,d);
 I p=a*b;if(1<6*p)return 1;
 I D=rt(1+p),t=(a+b)/(2*D),w=(c+d)/(2*D),r=rt(1-sq(a-b)/4)/D,z=rt(1-sq(c-d)/4)/D;
 V e{t,r},f{w,-z},P{0,0},Q{D,0},B=e*a,F=Q-e*b,G=f*c,H=Q-f*d;
 auto l=[](I x){return rt(1-sq(x)/4);};
 V X=P+e*(a/2)-rot(e)*l(a),Y=Q-e*(b/2)+rot(e)*l(b),U=P+f*(c/2)+rot(f)*l(c);
 Test q;I *s=q.M;int n=0;
 for(I x:{a,b,c,d})s[n++]=sq(x);
 for(V x:{B-G,B-H,F-G,F-H,B-Y,P-Y,G-Y,H-Y})s[n++]=norm(x);
 if(rel==0){for(V x:{F-X,Q-X,G-X,H-X,Y-X})s[n++]=norm(x);}
 else{for(V x:{B-U,Q-U,F-U,H-U,Y-U})s[n++]=norm(x);}
 if(int j=filter(q,n))return j;
 if(depth>=7){
   V vs[8]={B,F,P,Q,G,H,Y,rel?U:X};
   if(!aux(q,n,vs,p,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
for(rel=0;rel<2;rel++)for(which=0;which<4;which++){
 long long ct[5]{};
 run(Box{I(S/128,S),I(0,S),I(0,S)},0,15,test,ct);
 printf("%d %d: %lld %lld %lld %lld %lld\n",rel,which,ct[0],ct[1],ct[2],ct[3],ct[4]);assert(ct[0]==0);
}
}
}
int main(){flip::verify();front::verify();leg::verify();shortfull::verify();chain::verify();}
