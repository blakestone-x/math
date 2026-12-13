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
// Eight anchors. Stabbing and two-circle capacity adapted from 2341 and 2359.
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

int mode;
template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  if(mode==0&&depth==0&&mask==15)continue; // covered in chart 1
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
// Intervals for forced low squared distances, factor four to the next stab.
// A final advance to 1 can use all remaining intermediate palette labels.
bool fit(I *m,int n){
 assert(n>=1&&n<=19);
 sort(m,m+n,[](I a,I b){return a.r==b.r?a.l>b.l:a.r<b.r;});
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

V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,4>;

bool remain(I *v,int nv,V *sites){
 I known[10];int k=0;
 for(int i=0;i<nv;i++)if(!k||known[k-1]<v[i]){
  if(k==8)return false;
  known[k++]=v[i];
 }

 if(k==8){
  known[8]=1;known[9]=D2;int n=0;
  auto meets=[&](I d,int iLim){
   for(int i=0;i<iLim;i++)if(!(known[i]<d||d<known[i]))return true;
   return false;
  };
  I D=rt(D2),inv=I(1)/(2*D);V E=(I(1)/D)*sites[1];
  for(int l=0;l<10;l++)for(int r=0;r<10;r++){
   I co=(known[l]-known[r]+D2)*inv;
   I he=known[l]-sq(co);
   if(he.r<0)continue;
   I ht=rt(he);
   for(int sign:{1,-1}){
    V pt=co*E+(sign*ht)*J(E);bool ok=true;
    for(int j=2;j<8&&ok;j++)ok=meets(norm(pt-sites[j]),10);
    if(ok&&++n>=13)return true;
   }
  }
  return false;
 }
 return true;
}

long long zcalls=0;
int test(Box b,int depth){
 I x=b[0],t=b[3],H,K,u,v,p,a,b0,l,y,r0,r1,h0,h1;
 V C,e2;
 if(mode==0){
   l=b[1];I k=b[2];
   a=l*(1+k);b0=l*(1-k);p=t*x*b0;
   if(102<1000*p)return 1;
   D2=1+p;
   u=(x+a)/2;v=(x+b0)/2;
   I hs=D2-sq(u),ks=D2-sq(v);
   if(hs.r<0||ks.r<0)return 1;
   H=rt(hs);K=rt(ks);
   I I0=H+K;if(!cut(I0,I(S/2,3*S)))return 1;
   I om=k*(x+l)/I0;
   I B=rt(1+sq(om));y=l*B;
   if(!cut(y,I(S/256,S)))return 1;
   // The exchanged parameters are b0*x/y and a*x/y, respectively.
   r0=(1-k)*x/B;r1=(1+k)*x/B;
   h0=rt(D2-sq((y+r0)/2));h1=rt(D2-sq((y+r1)/2));
   C={-l,l*om};e2=(I(1)/B)*V{-1,om};
 }else{
   H=b[1];b0=b[2];p=t*x*b0;
   if(102<1000*p)return 1;
   D2=1+p;
   u=rt(D2-sq(H));if(!cut(u,I(5*S/8,2*S)))return 1;
   a=2*u-x;l=(a+b0)/2;
   if(a<3*b0||!cut(l,I(S/2,S)))return 1;
   v=(x+b0)/2;K=rt(D2-sq(v));I dy=K-H;
   y=rt(sq(l)+sq(dy));if(!cut(y,I(S/256,S)))return 1;
   r0=b0*x/y;r1=a*x/y;
   h0=(l*H+dy*u)/y;h1=(l*H+dy*(u-x))/y;
   if(!cut(h0,rt(D2-sq((y+r0)/2)))||!cut(h1,rt(D2-sq((y+r1)/2))))return 1;
   C={-l,dy};e2=(I(1)/y)*C;
 }
 L mi=max(S/65536,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S),f=F(x),g=F(y);
 V W{0,0},R{u,H},N{x,0},S0{x-v,K};
 auto delta=[&](I c0,I r,I h,I ff){return (r*(2*c0+r)/4-p)/(ff+h);};
 I q0=delta(x,a,H,f),q1=delta(x,b0,K,f);
 I qa=delta(y,r0,h0,g),qb=delta(y,r1,h1,g);
 V U{-a/2,q0},Y=(-r0/2)*e2+qa*J(e2),X{x/2,f};
 I nv0[20]={sq(x),sq(y),1-x*(a-t*b0),1-x*b0*(1-t),sq(a/2)+sq(q0),sq(b0/2)+sq(q1),sq(r0/2)+sq(qa),sq(r1/2)+sq(qb),1-p-2*dot(U,Y)};
 for(int j=0;j<9;j++)if(!cut(nv0[j],low))return 1;
 if(!fit(nv0,9))return 2;
 if(depth<4)return 0;
 I si=I(1)/D2;
 V P[8]={W,R,N,S0,X,Y};
 auto extra=[&](auto &self,I z,int h)->bool{
   ++zcalls;
   I d=p/z;if(!cut(d,I(0,2*S)))return false;
   I zf=F(z),zh=F(z-d),A=(d-2*z)/(4*(zf+zh));
   V e=si*(((z+d)/2)*R+zh*J(R));
   V Z=z*e,dT=d*(-I(S/2,S/2)*e-A*J(e)),T=R+dT;
   I val[20];copy(nv0,nv0+9,val);
   val[9]=sq(z);val[10]=sq(d)*(I(S/4,S/4)+sq(A));
   val[11]=norm(Z-N);val[12]=1-p-2*dot(dT,N)-x*(a-t*b0);
   val[13]=1-p-2*dot(C,Z)-x*b0*(1-t);val[14]=norm(C-dT);
   val[15]=1-p-2*dot(U,Z);val[16]=norm(U-dT);
   val[17]=norm(Y-Z);val[18]=1-p-2*dot(Y,dT);
   for(int i=9;i<19;i++)if(!cut(val[i],low))return false;
   if(!fit(val,19))return false;
   if(h>=depth){
      if(depth<6)return true;
      P[6]=Z;P[7]=T;return remain(val,19,P);
   }
   L m=(z.l+z.r)/2;return self(self,I(z.l,m),h+1)||self(self,I(m,z.r),h+1);
 };
 return extra(extra,I(S/256,S),0)?0:3;
}
int main(){
 for(mode=0;mode<2;mode++){
    long long ct[4]{};zcalls=0;
    I a(S/256,S),c(0,S);
    if(!mode)run(Box{a,c,c,c},0,14,test,ct);
    else run(Box{I(S/2,S),c,I(0,S/2),I(S/2,S)},0,10,test,ct);
    printf("chart %d open %lld bounds %lld stabbing %lld extension %lld zcalls %lld\n",mode,ct[0],ct[1],ct[2],ct[3],zcalls);
    assert(!ct[0]);
 }
}
