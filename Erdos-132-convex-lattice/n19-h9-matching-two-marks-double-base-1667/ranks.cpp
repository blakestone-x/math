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

constexpr int depth=15;
long long leaves,opens,extra[3];
I c(I a){return rt(1-sq(a)*half*half);}
L tiny,upt;
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],tiny,S))return true;
 if(ranktest(I(T,upt),low,n))return true;
 return false;
}
bool possible(I a,I b,I h,int d){
 I p=a*b;if(3*p.l>S)return false;
 upt=p.l>S*33/100?S/20+1:S;
 tiny=max(T,sq((rt(3+4*p)-rt(3))*half).l);
 I D=rt(1+p),la=c(a),lb=c(b),H=c(a-b);
 V B{0,0},P{a,0},F{(a+b)*half,-H},Q{(a-b)*half,-H},X{a*half,-la},Y{a*half,lb-H};
 I ch=la*c(h)-a*h*half*half,sh=(la*h+a*c(h))*half;
 V Z=X+V{h*ch,h*sh};
 I t=(2*a-b)/(4*(H+la)),v=(2*b-a)/(4*(H+lb));
 I fx=sq(b)*(I(1)/4+sq(t)),py=sq(a)*(I(1)/4+sq(v));
 I low[48]={sq(a),sq(b),fx,py,sq(la+lb-H),sq(h),1-2*a*h*ch,fx+sq(h)+b*h*(-ch+2*t*sh),fx+sq(h)+b*h*(ch+2*t*sh),norm(Z-Y)};
 if(bad(low,10))return false;
 if(d<5)return true;
 auto first=[&](auto&&self,I r,int i)->bool{
  extra[0]++;
  V A=Z*(sq(r)*half)-rot(Z)*(r*c(r));
  int n=10;
  for(V V0:{B,P,F,Q,X,Y})low[n++]=norm(A-V0);
  low[10]=sq(r);
  if(bad(low,n))return false;
  if(i>=d+1){
   if(d<7)return true;
   V G=(B-A)*(D/r);
   if(!clip(G.x,-2*S,2*S)||!clip(G.y,-2*S,2*S))return false;
   auto mate=[&](auto&&rec,I y,int j)->bool{
    extra[1]++;
    if(sq(y).l>2*S)return false;
    V U=A+turn(G,-y);
    int m=n;
    for(V V0:{B,P,F,Q,X,Y,Z})low[m++]=norm(U-V0);
    low[n]=sq(D-r)+D*r*sq(y);
    if(bad(low,m))return false;
    if(j>=d+2){
     if(d<8)return true;
     V all[]={B,P,F,Q,X,Y,Z,A,U};
     for(int sign:{-1,1}){
      auto contact=[&](auto&&fn,I w,int k)->bool{
       extra[2]++;
       V T=U+turn((A-U)*(I(1)/D),sign*w);
       int z=m;
       for(int u=0;u<8;u++){
        I val=u==7?sq(D-1)+D*sq(w):norm(T-all[u]);
        if((u==1||u==2)&&val.l<=S&&val.r>=S)val=sq(a);
        low[z++]=val;
       }
       if(bad(low,z))return false;
       if(k>=d+1)return true;
       L mid=(w.l+w.r)/2;return fn(fn,I(w.l,mid),k+1)||fn(fn,I(mid,w.r),k+1);
      };
      if(contact(contact,I(0,S),0))return true;
     }
     return false;
    }
    L mid=(y.l+y.r)/2;return rec(rec,I(y.l,mid),j+1)||rec(rec,I(mid,y.r),j+1);
   };
   return mate(mate,I(0,2*S),0);
  }
  L mid=(r.l+r.r)/2;return self(self,I(r.l,mid),i+1)||self(self,I(mid,r.r),i+1);
 };
 return first(first,I(S/128,S),0);
}
void go(I x,I b,I s,int d){
 if(!possible(x,b,s,d)){leaves++;return;}
 if(d==depth){opens++;return;}
 auto halves=[](I a){
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x))for(I B:halves(b))for(I S0:halves(s))go(X,B,S0,d+1);
}
int main(){
 I a(S/128,S);go(a,a,a,0);
 printf("leaves %lld open %lld A %lld U %lld contacts %lld\n",leaves,opens,extra[0],extra[1],extra[2]);
 assert(!opens);
}
