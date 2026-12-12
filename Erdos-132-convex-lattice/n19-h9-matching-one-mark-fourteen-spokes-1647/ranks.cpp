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
constexpr int depth=12;
long long leaves,opens,extra[3];
I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

// L0 = A,B,C,Q,X,E,F. Extend successively by Z, R and J.
bool extend(V *L0,I *low,int n0,int d,I p){
 V X=L0[4],Q=L0[3],A=L0[0];
 if(bad(low,n0))return false;
 if(d<5)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V Z=A+turn(X-A,h);
  int n=n0;
  for(int j=1;j<7;j++)low[n++]=j==4?sq(h):norm(Z-L0[j]);
  if(bad(low,n))return false;
  if(e>=d+1){
    if(d<8)return true;
    auto center=[&](auto&& rec,I r,int l)->bool{
      extra[1]++;
      V R=Z+turn(A-Z,r);
      int k=n;
      for(int j=0;j<7;j++){
         I val=j==0?sq(r):norm(R-L0[j]);
         if((j==1||j==2)&&val.l<=S&&val.r>=S)val=sq(r);
         low[k++]=val;
      }
      if(bad(low,k))return false;
      if(l>=d+1){
       I qr=low[n+3];
       V E=(R-Q)*(I(1)/rt(qr));
       if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return false;
       V J=(Q+R)*half-rot(E)*rt(1-qr*half*half);
       for(int j=0;j<7;j++)if(j!=3)low[k++]=norm(J-L0[j]);
       low[k++]=norm(J-Z);
       if(bad(low,k))return false;
       I rb=norm(R-L0[1]);if(!clip(rb,T,S))return false;
       V G=(L0[1]-R)*(rt(1+p)/rt(rb));
       if(!clip(G.x,-2*S,2*S)||!clip(G.y,-2*S,2*S))return false;
       auto mate=[&](auto&&mt,I y,int j)->bool{
        extra[2]++;
        if(sq(y).l>2*S)return false;
        V M=R+turn(G,-y);
        int m=k;
        for(int i=0;i<7;i++){
         I val=norm(M-L0[i]);
         if((i==0||i==3)&&val.l<=S&&val.r>=S)val=sq(r);
         low[m++]=val;
        }
        low[m++]=norm(M-Z);low[m++]=norm(M-J);
        if(bad(low,m))return false;
        if(j>=d+2)return true;
        L b=(y.l+y.r)/2;return mt(mt,I(y.l,b),j+1)||mt(mt,I(b,y.r),j+1);
       };
       return mate(mate,I(0,2*S),0);
      }
      L a=(r.l+r.r)/2;return rec(rec,I(r.l,a),l+1)||rec(rec,I(a,r.r),l+1);
    };
    return center(center,I(S/128,S),0);
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
}
// Modes 0,1: a<=b before the optional exchange.
I chord(I a,I b){return a*c(b)+b*c(a);}
bool possible(I x,I b,I s,I z,int d){
 I a=x*b,ca=c(a),cb=c(b),cs=c(s);
 if(a.r<S/128)return false;
 I f=x*s*(ca*cs+a*s*half*half),p=2*b*f;
 if(3*p.l>S)return false;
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
 for(mode=0;mode<2;mode++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=extra[2]=0;
  go(a,a,a,a,0);
  printf("mode %d leaves %lld open %lld Z %lld R %lld M %lld\n",mode,leaves,opens,extra[0],extra[1],extra[2]);fflush(stdout);
  assert(!opens);
 }
}
