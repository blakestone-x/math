#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
#include <vector>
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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
int ranktest(I m2,I *lows,int n){
 L upper=m2.r;
 for(int i=0;i<n;i++)upper=min(upper,lows[i].r);

 for(int r=1;r<=6;r++){
   L next=min(4*upper,S);
   for(int i=0;i<n;i++)if(lows[i].l>upper)next=min(next,lows[i].r);
   upper=next;
 }
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}

I half=I(1)/2;
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;

int mode;
constexpr int depth=14;
long long leaves,opens,extra[3];
I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n,L minl){
 for(int i=0;i<n;i++)if(!clip(low[i],minl,S))return true;
 return ranktest(I(T,121*S/1764+1),low,n);
}
int kind;
bool extend(V *P,I *low,int n,int d,I p){
 L minl=max(T,sq(rt(1+p)-1).l);
 if(bad(low,n,minl))return false;
 if(d<5)return true;
 V W{};
 if(kind){
   I l=low[9];
   V dir=(P[0]-P[3])*(I(1)/rt(l));
   if(!clip(dir.x,-S,S)||!clip(dir.y,-S,S))return false;
   W=(P[0]+P[3])*half-rot(dir)*rt(1-l*half*half);
   for(int i=0;i<7;i++)if(i!=0&&i!=3)low[n++]=norm(W-P[i]);
   if(bad(low,n,minl))return false;
 }
 auto contact=[&](auto&&rec,int corner,I h,int depth,V U,int base,bool use)->bool{
   extra[corner-1]++;
   V Y=P[corner],O=P[corner+3];
   V Z=Y+turn(O-Y,(corner==1?-h:h));
   int m=base;
   for(int i=0;i<7;i++)if(i!=corner)low[m++]=i==corner+3?sq(h):norm(Z-P[i]);
   if(use)low[m++]=norm(Z-U);
   if(bad(low,m,minl))return false;
   if(depth==0){
     if(d<8)return true;
     if(use){
       auto place=[&](auto&&again,I r,int e)->bool{
         extra[2]++;
         V R=Z+turn(Y-Z,corner==1?-r:r);
         int k=m;
         bool hasD=false;
         for(int i=0;i<7;i++){
            I a=i==corner?sq(r):norm(R-P[i]);
            if(i==0||i==3){
              bool D=(a.l<=S+p.r && a.r>=S+p.l);
              hasD|=D;
              if(D||(a.l<=S&&a.r>=S))a=sq(r);
            }
            low[k++]=a;
         }
         if(!hasD)return false;
         if(kind)low[k++]=norm(R-U);
         if(bad(low,k,minl))return false;
         if(e==0)return true;
         L mid=(r.l+r.r)/2;
         return again(again,I(r.l,mid),e-1)||again(again,I(mid,r.r),e-1);
       };
       return place(place,I(S/128,S),d+2);
     }
     return rec(rec,2,I(S/128,S),d+1,Z,m,true);
   }
   L mid=(h.l+h.r)/2;
   return rec(rec,corner,I(h.l,mid),depth-1,U,base,use)||rec(rec,corner,I(mid,h.r),depth-1,U,base,use);
 };
 return contact(contact,1,I(S/128,S),d+1,W,n,kind)||(kind&&contact(contact,2,I(S/128,S),d+1,W,n,kind));
}
// Modes 0,1: a<=b before the optional exchange.
I chord(I a,I b){return a*c(b)+b*c(a);}
bool possible(I x,I b,I s,I z,int d){
 I a=x*b,ca=c(a),cb=c(b),cs=c(s);
 if(a.r<S/128)return false;
 I f=x*s*(ca*cs+a*s*half*half),p=2*b*f;
 I D=rt(1+p); if(D.l>S*53/42)return false;
 I m=b*half-f;
 if(!clip(m,-S,S))return false;
 I k=rt(1-sq(m)),ct2=half*(1+cb*k+b*m*half),ct=rt(ct2);
 if(!clip(ct,rt(3).l/2,S))return false;
 I t=(b*k*half-cb*m)/ct;
 if(!clip(t,S/128,s.r))return false;
 ct=c(t);
 if(mode==1){swap(a,b);swap(s,t);cs=c(s);ct=c(t);}
 I af=chord(a,z),be=chord(b,z);
 if(!clip(af,S/128,S)||!clip(be,S/128,S))return false;
 I ab=chord(af,b);if(!clip(ab,S/128,S))return false;
 V X={0,0},E={1,0},F=turn(E,-z),A=turn(E,a),B=turn(E,-be),C={sq(s)*half,-s*cs},Q=turn({sq(t)*half,t*ct},-z);
 V L0[7]={A,B,C,Q,X,E,F};
 I low[56]={sq(a),sq(b),sq(af),sq(be),sq(ab),norm(C-Q),sq(z),sq(s),sq(t),norm(A-Q),norm(B-C),norm(F-C),norm(E-Q)};
 for(int i:{4,5})if(low[i].l<=S&&low[i].r>=S)low[i]=low[0];
 return extend(L0,low,13,d,p);
}
void go(I x,I b,I s,I z,int d){
 if(!possible(x,b,s,z,d)){leaves++;return;}
 if(d==depth){if(opens++<3)printf("open %.8f %.8f %.8f %.8f\n",x.l/double(S),b.l/double(S),s.l/double(S),z.l/double(S));return;}
 auto halves=[](I a,bool split=true){
  if(!split)return vector<I>{a};
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x))for(I B:halves(b))for(I S0:halves(s))for(I Z:halves(z))go(X,B,S0,Z,d+1);
}
int main(){
 for(kind=1;kind>=0;kind--)for(mode=0;mode<2;mode++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=extra[2]=0;
  go(a,a,a,a,0);
  printf("kind %d mode %d leaves %lld open %lld B %lld C %lld R %lld\n",kind,mode,leaves,opens,extra[0],extra[1],extra[2]);fflush(stdout);assert(!opens);
  
 }
}
