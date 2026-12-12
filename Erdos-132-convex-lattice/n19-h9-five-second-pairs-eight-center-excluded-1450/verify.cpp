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
  for(int i=0;i<N0;i++)if((LL(max(L(0),m[i].r))<<(2*(7-l[i])))<S)return 3;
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

namespace high {
enum {BP,FQ,FX,HQ,BH,PH,XH,KF,BK,PK,XK,HK,N0};
using Box=array<I,4>;
long long ext[3],ctr[3],finalct[3];
bool last(Test &q,V *sites,I x,int depth,int n,int target){
 V E=sites[target],v=sites[(target+2)%4]-E;


 V U=E+(v*(1-2*sq(x))+rot(v)*(2*x*rt(1-sq(x))));
 Test t=q; int k=n;
 for(int i=0;i<9;i++)if(i!=target){
  I z=norm(U-sites[i]);
  if(16384*z<1||1<z){finalct[0]++;return false;}
  t.M[k++]=z;
 }
 if(t.check(k)){finalct[1]++;return false;}
 if(!depth){finalct[2]++;return true;}
 L m=(x.l+x.r)/2;
 return last(q,sites,I(x.l,m),depth-1,n,target)||last(q,sites,I(m,x.r),depth-1,n,target);
}
bool extend(Test &q,V *sites,I r,int depth,int n,bool rev){
 int k=rev?6:5,f=rev?3:2,i=rev?1:0;
 V E=sites[f],v=sites[k]-E;
 E=E+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4)*(rev?1:-1));
 Test t=q;int old=n;auto *counts=rev?ctr:ext;
 if(rev){
   I a=norm(E-sites[7]),D=1+rt(t.M[BP]*t.M[FQ]);
   if(a<1||D<a||(1<a&&a<D)){counts[0]++;return false;}
 }
 for(int j=0;j<(rev?8:7);j++)if(j!=k){
  I a=j==f?sq(r):norm(E-sites[j]);
  if(j==7)continue;
  if((j==i||j==(rev?2:3))&&!(a<1||1<a))continue;
  if(16384*a<1||1<a){counts[0]++;return false;}
  t.M[n++]=a;
 }
 if(filter(t,n)){counts[1]++;return false;}
 if(depth==0){counts[2]++;
 if(rev){
 sites[8]=E; for(int i=2;i<4;i++)if(last(t,sites,I(-S/2,S/2),11,n,i))return true;
 return false;}
 sites[7]=E;
 return extend(t,sites,I(S/128,S),11,n,true);}
 L m=(r.l+r.r)/2;
 return extend(q,sites,I(r.l,m),depth-1,old,rev)||extend(q,sites,I(m,r.r),depth-1,old,rev);
}
int test(Box box,int depth){
 auto [a,b,d,e]=box;
 if(1<6*a*b||e<d)return 1;

 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));I y=sq(a)*(I(1)/4+sq(ty));
 q.edge(FX,FQ);
 I al=rt(1-sq(d)/4),cd=lb*al-b*d/4,sd=(lb*d+b*al)/2;
 I be=rt(1-sq(e)/4),ce=lb*be-b*e/4,se=(lb*e+b*be)/2;
 m[HQ]=1-2*b*d*cd;
 m[BH]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[PH]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[XH]=sq(R)+sq(d)-2*d*R*sd;
 m[KF]=1-2*b*e*ce;
 m[PK]=y+sq(e)+a*e*(-ce+2*ty*se);
 m[BK]=y+sq(e)+a*e*(ce+2*ty*se);
 m[XK]=sq(R)+sq(e)-2*e*R*se;
 m[HK]=sq(d*cd+e*ce)+sq(e*se-d*sd);
 q.edge(BH,PH);q.edge(PK,BK);
 if(int r=filter(q,N0))return r;
 if(depth>=8){
 V X{a/2,-la};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{d*cd,d*sd},Y-V{-e*ce,e*se},{}};
 if(!extend(q,sites,I(S/128,S),depth+1,N0,false))return 4;
 }
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,2*S),I(0,2*S)},0,14,test,ct);
 report("high",ct,ext,ctr);printf("final %lld %lld %lld\n",finalct[0],finalct[1],finalct[2]);
}
}

namespace leg {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HQ,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
bool other(Test &q,V *sites,I r,int depth,int n){
 V F=sites[2],H=sites[5],v=H-F;
 V E=F+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int k=n;
 for(int j=0;j<8;j++)if(j!=5){
  I a=norm(E-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(filter(t,k)){ctr[1]++;return false;}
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
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return other(t,sites,I(S/128,S),13,n);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(1<6*a*b)return 1;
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

namespace reverseF {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HQ,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
bool other(Test &q,V *sites,I r,int depth,int n){
 V F=sites[2],H=sites[5],v=H-F;
 V E=F+v*(sq(r)/2)-rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int k=n;
 for(int j=0;j<8;j++)if(j!=5){
  I a=norm(E-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(filter(t,k)){ctr[1]++;return false;}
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
  if(j==1){if(z<1||1<z){ext[0]++;return false;}continue;}
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return other(t,sites,I(S/128,S),13,n);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(1<6*a*b)return 1;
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
 report("reverseF",ct,ext,ctr);
}
}

namespace reverseQ {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HF,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
bool other(Test &q,V *sites,I r,int depth,int n){
 V Q=sites[3],H=sites[5],v=H-Q;
 V E=Q+v*(sq(r)/2)-rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int k=n;
 I diam=1+rt(q.M[BP]*q.M[FQ]),dist=norm(E-sites[7]);
 if(diam<dist||dist<diam){ctr[0]++;return false;}
 for(int j=0;j<7;j++)if(j!=5){
  I a=norm(E-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(filter(t,k)){ctr[1]++;return false;}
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

  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return other(t,sites,I(S/128,S),13,n);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(1<6*a*b)return 1;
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
 m[HF]=1-2*b*d*cd;
 m[HB]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[HP]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[HX]=sq(R)+sq(d)-2*d*R*sd;
 m[HZ]=sq(d*cd-h*ch)+sq(R-d*sd-h*sh);
 q.edge(HP,HB);
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=7){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{-d*cd,d*sd},Z,{},Y};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 fill(ext,ext+3,0);fill(ctr,ctr+3,0);
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,2*S)},0,17,test,ct);
 report("reverseQ",ct,ext,ctr);
}
}

namespace plus {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HF,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
long long finish[3];
bool lift(Test &q,V *sites,I x,int depth,int n,int t){
 V O=sites[t],v=sites[(t+2)%4]-O;
 V U=O+v*(1-2*sq(x))+rot(v)*(2*x*rt(1-sq(x)));
 Test u=q;int k=n;
 for(int i=0;i<9;i++)if(i!=t){
  I z=norm(U-sites[i]);
  if(16384*z<1||1<z){finish[0]++;return false;}
  u.M[k++]=z;
 }
 if(u.check(k)){finish[1]++;return false;}
 if(!depth){finish[2]++;return true;}
 L m=(x.l+x.r)/2;
 return lift(q,sites,I(x.l,m),depth-1,n,t)||lift(q,sites,I(m,x.r),depth-1,n,t);
}
bool other(Test &q,V *sites,I r,int depth,int n){
 V Q=sites[3],H=sites[5],v=H-Q;
 V E=Q+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4));
 Test t=q;int k=n;
 I diam=1+rt(q.M[BP]*q.M[FQ]),dist=norm(E-sites[7]);
 if(1<dist){ctr[0]++;return false;}
 for(int j=0;j<8;j++)if(j!=5){
  I a=norm(E-sites[j]);
  if(16384*a<1||1<a){ctr[0]++;return false;}
  t.M[k++]=a;
 }
 if(filter(t,k)){ctr[1]++;return false;}
 if(depth==0){ctr[2]++;sites[8]=E;return lift(t,sites,I(-S/2,S/2),11,k,3);}
 L m=(r.l+r.r)/2;
 return other(q,sites,I(r.l,m),depth-1,n)||other(q,sites,I(m,r.r),depth-1,n);
}
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==2){if(z<1||1<z){ext[0]++;return false;}continue;}
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return other(t,sites,I(S/128,S),13,n);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(1<6*a*b)return 1;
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
 m[HF]=1-2*b*d*cd;
 m[HB]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[HP]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[HX]=sq(R)+sq(d)-2*d*R*sd;
 m[HZ]=sq(d*cd-h*ch)+sq(R-d*sd-h*sh);
 q.edge(HP,HB);
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=7){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{-d*cd,d*sd},Z,{},Y};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 fill(ext,ext+3,0);fill(ctr,ctr+3,0);
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,2*S)},0,17,test,ct);
 report("plus",ct,ext,ctr); printf("finish: %lld %lld %lld\n",finish[0],finish[1],finish[2]);
}
}

namespace tied {
enum {BP,FQ,FX,XZ,PZ,FZ,QZ,HF,HB,HP,HX,HZ,N0};
using Box=array<I,4>;
long long ext[3],ctr[3];
bool lift(Test &q,V *sites,I x,int depth,int n,int t){
 V O=sites[t],v=sites[(t+2)%4]-O;
 V U=O+v*(1-2*sq(x))+rot(v)*(2*x*rt(1-sq(x)));
 Test u=q;int k=n;
 for(int i=0;i<8;i++)if(i!=t){
  I z=norm(U-sites[i]);
  if(16384*z<1||1<z){ctr[0]++;return false;}
  u.M[k++]=z;
 }
 if(u.check(k)){ctr[1]++;return false;}
 if(!depth){ctr[2]++;return true;}
 L m=(x.l+x.r)/2;
 return lift(q,sites,I(x.l,m),depth-1,n,t)||lift(q,sites,I(m,x.r),depth-1,n,t);
}
bool pos(Test &q,V *sites,I r,int depth){
 V B=sites[0],Z=sites[6],d=Z-B;
 V A=B+d*(sq(r)/2)-rot(d)*(r*rt(1-sq(r)/4));
 Test t=q;int n=N0;
 for(int j=0;j<6;j++){
  I z=j==0?sq(r):norm(A-sites[j]);
  if(j==5){
    if(z<1||1<z){ext[0]++;return false;} continue;
  }
  if((j==1||j==2)&&!(z<1||1<z))continue;
  if(16384*z<1||1<z){ext[0]++;return false;}
  t.M[n++]=z;
 }
 if(filter(t,n)){ext[1]++;return false;}
 if(depth==0){ext[2]++;sites[7]=A;
 return lift(t,sites,I(-S/2,S/2),12,n,0)||lift(t,sites,I(-S/2,S/2),12,n,3);}
 L m=(r.l+r.r)/2;
 return pos(q,sites,I(r.l,m),depth-1)||pos(q,sites,I(m,r.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h,d]=box;if(1<6*a*b)return 1;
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
 m[HF]=1-2*b*d*cd;
 m[HB]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[HP]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[HX]=sq(R)+sq(d)-2*d*R*sd;
 m[HZ]=sq(d*cd-h*ch)+sq(R-d*sd-h*sh);
 q.edge(HP,HB);
 q.edge(FZ,QZ);q.edge(XZ,QZ);
 if(int r=filter(q,N0))return r;
 if(depth>=7){
 V X{a/2,-la},Z=X+V{h*ch,h*sh};
 V Y{a/2,-L+lb}; V sites[9]={{0,0},{a,0},{(a+b)/2,-L},{(a-b)/2,-L},X,Y-V{-d*cd,d*sd},Z,{},Y};
 if(!pos(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(){
 fill(ext,ext+3,0);fill(ctr,ctr+3,0);
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,S),I(0,2*S)},0,17,test,ct);
 report("tied",ct,ext,ctr);
}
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
bool extra(Test &t,V* pts,I g,int depth,int sign){
 V O=pts[0],F=pts[6],v=F-O;
 I D=rt(norm(v)),x=g/D;
 V E=F-v*(sq(x)/2)+rot(v)*(sign*x*rt(1-sq(x)/4));
 Test q=t;int n=N+6;
 for(int j=0;j<8;j++)if(j!=0){
     I z=j==6?sq(g):norm(E-pts[j]);
     if(16384*z<1||1<z){tr2[0]++;return false;}
     q.M[n++]=z;
 }
 if(filter(q,n)){tr2[1]++;return false;}
 if(!depth){tr2[2]++;return true;}
 L m=(g.l+g.r)/2;
 return extra(t,pts,I(g.l,m),depth-1,sign)||extra(t,pts,I(m,g.r),depth-1,sign);
}
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)-rot(w)*(r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if(i==2){if(z<1||1<z){tr[0]++;return false;}z=q.M[BP];}
  else if(16384*z<1||1<z){tr[0]++;return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(filter(t,N2)){tr[1]++;return false;}
 if(!d){
 tr[2]++;S0[7]=C;
 if(norm(S0[0]-S0[6]).l<=0)return true;
 return extra(t,S0,I(S/128,S),14,1)||extra(t,S0,I(S/128,S),14,-1);
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;if(1<6*a*b*u)return 1;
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
bool extra(Test &t,V* pts,I g,int depth,int sign){
 V O=pts[0],F=pts[3],v=F-O;
 I D=rt(norm(v)),x=g/D;
 V E=F-v*(sq(x)/2)+rot(v)*(sign*x*rt(1-sq(x)/4));
 Test q=t;int n=N+6;
 for(int j=0;j<8;j++)if(j!=0){
     I z=j==3?sq(g):norm(E-pts[j]);
     if(16384*z<1||1<z){tr2[0]++;return false;}
     q.M[n++]=z;
 }
 if(filter(q,n)){tr2[1]++;return false;}
 if(!depth){tr2[2]++;return true;}
 L m=(g.l+g.r)/2;
 return extra(t,pts,I(g.l,m),depth-1,sign)||extra(t,pts,I(m,g.r),depth-1,sign);
}
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)+rot(w)*(r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if(i==2){if(z<1||1<z){tr[0]++;return false;}z=q.M[BP];}
  else if(16384*z<1||1<z){tr[0]++;return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(filter(t,N2)){tr[1]++;return false;}
 if(!d){
 tr[2]++;S0[7]=C;
 if(norm(S0[0]-S0[3]).l<=0)return true;
 return extra(t,S0,I(S/128,S),14,1)||extra(t,S0,I(S/128,S),14,-1);
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 auto [a,b,u,w]=box;if(1<6*a*b*u)return 1;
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

namespace bridge {
using Box=array<I,4>;
long long ext[3],ctr[3];
bool lift(Test &q,V *sites,I x,int depth,int n,I D){
 V A=sites[4],U=A+V{x,rt(sq(D)-sq(x))};
 Test u=q;int k=n;
 for(int i=0;i<7;i++)if(i!=4){
  I z=norm(U-sites[i]);
  if(16384*z<1||1<z){ext[0]++;return false;}
  u.M[k++]=z;
 }
 if(filter(u,k)){ext[1]++;return false;}
 if(!depth){
  ext[2]++;
  for(int j=1;j<=2;j++){
    V K=sites[j],v=j==1?U-K:K-U;
    I a=rt(norm(v)); if(a.r<S/128||a.l>S)continue; a=I(max(a.l,S/128),min(a.r,S));
    V W=(U+K)*(I(1)/2)-rot(v)*(rt(1-sq(a)/4)/a);
    Test w=u;int r=k;bool ok=true;
    for(int i=0;i<7;i++)if(i!=j){
       I t=norm(W-sites[i]);
       if(16384*t<1||1<t){ctr[0]++;ok=false;break;}
       w.M[r++]=t;
    }
    if(ok){if(filter(w,r)){ctr[1]++;continue;}ctr[2]++;return true;}
  }
  return false;
 }
 L m=(x.l+x.r)/2;
 return lift(q,sites,I(x.l,m),depth-1,n,D)||lift(q,sites,I(m,x.r),depth-1,n,D);
}
int test(Box box,int depth){
 auto [a,b,r,t]=box;if(1<6*a*b)return 1;
 I c=1-2*sq(t),s=2*t*rt(1-sq(t));
 I g2=1+sq(r)-2*r*c;
 if(I(S/2,S/2)<r*c||g2<sq(r)||1<g2||g2<I(1)/4||c<0)return 1;
 I g=rt(I(max(g2.l,S/4),min(g2.r,S)));
 V B{},Q{1,0},A{r*c,-r*s};
 I l=rt(1-sq(r)/4);
 V Z{r*c/2+l*s,-r*s/2+l*c};
 I u=rt(1-sq(g)/4)/g;
 V H{(1+A.x)/2+A.y*u,A.y/2+(1-A.x)*u};
 I L=rt(1-sq(a-b)/4);
 V v{(a-b)/2,L},P=v*a,F=Q+v*b;
 V sites[]={B,P,F,Q,A,Z,H};
 Test q;int n=0;
 for(I z:{sq(a),sq(b),sq(r),g2, norm(P-A),norm(F-A),norm(P-Z),norm(F-Z),2-2*Z.x,2*H.x,norm(P-H),norm(F-H),norm(Z-H)})q.M[n++]=z;
 if(int z=filter(q,n))return z;
 if(depth>=8&&!lift(q,sites,I(-S,S),depth+2,n,rt(1+a*b)))return 4;
 return 0;
}
void verify(){
 long long ct[5]{};
 run(Box{I(S/128,S),I(S/128,S),I(S/128,S),I(0,3*S/4)},0,17,test,ct);
 report("bridge",ct,ext,ctr);
}
}
int main(){high::verify();leg::verify();reverseF::verify();reverseQ::verify();plus::verify();tied::verify();front::verify();flip::verify();bridge::verify();}
