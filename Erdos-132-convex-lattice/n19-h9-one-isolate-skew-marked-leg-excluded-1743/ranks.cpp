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
using Box=array<I,4>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 assert(n>0&&n<=40);
 L upper=d2.r;
 L tiny=max(T,d2.l/16384);
 for(int i=0;i<n;i++){
  low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,d2.r);
  if(low[i].l>low[i].r)return true;
  upper=min(upper,low[i].r);
 }
 for(int j=1;j<7;j++){
  L u=min(d2.r,4*upper);
  for(int i=0;i<n;i++)if(low[i].l>upper)u=min(u,low[i].r);
  upper=u;
 }
 if(upper*4<d2.l)return true;
 for(int i=0;i<n;i++)if(low[i].l>upper)return true;
 return false;
}


int mode,dual;
int test(Box box,int depth){
 auto [a,g,s,c]=box;
 I x=g*(1+s),y=g*(1-s);
 I p=a*I(min(x.l,y.l),min(x.r,y.r));
 if(p.l>31*S/100)return 1;
 I d2=1-p;
 d2.l=max(d2.l,69*S/100);
 I d=rt(d2);
 if(d<a||d<g||d<c)return 1;
 I fx=(a+x)/2,qx=(a+y)/2;
 if(fx.l>S||qx.l>S)return 1;
 I L1=rt(1-sq(fx)),L2=rt(1-sq(qx)),den=L1+L2;
 if(den.r<S/2)return 1;
 den.l=max(den.l,S/2);
 I h=s*(a+g)/den,b2=sq(g)*(1+sq(h));
 if(d2<b2)return 1;
 I ld=rt(d2-sq(a)/4);
 I Z=rt((d2-b2/4)/(1+sq(h)));
 V B{0,0},P{a,0},F{fx,-L1},Q{a-qx,-L2};
 V X{a/2,-ld},Y{a/2+g*s/2-h*Z,-den/2+Z};
 auto nx=[&](I x,I L){return sq(x)/4+sq((p-a*x/2-sq(x)/4)/(L+ld));};
 I low[40]={sq(a),b2,nx(x,L1),nx(y,L2),norm(Y),norm(P-Y),norm(X-Y),dual?sq(a):1-a*I(max(x.l,y.l),max(x.r,y.r))};
 auto turn=[](V h,I v){return h*(1-sq(v)/2)+rot(h)*(v*l(v));};
 V E=turn(F,c);
 low[8]=sq(c);
 low[9]=norm(E-P);low[10]=norm(E-Q);low[11]=norm(E-X);low[12]=norm(E-Y);
 if(bad(low,13,d2))return 1;
 if(mode==0){
   I w=p/(rt(1-low[8]/4)+rt(d2-low[8]/4));
   V U=(E+F)*(w/(2*rt(1-low[8]/4)));
   int n=13;
   low[n++]=sq(w);
   for(V H:{P,Q,X,Y})low[n++]=norm(U-H);
   return bad(low,n,d2)?2:0;
 }
 if(depth>=7){
  V u=(B-E)*d;
  auto walk=[&](auto&& next,I r,int left)->bool{
    V U=E+turn(u,r);
    int n=13;
    low[n++]=sq(d-1)+d*sq(r);
    for(V H:{P,F,Q,X,Y})low[n++]=norm(U-H);
    if(bad(low,n,d2))return false;
    if(!left){
      if(depth<11)return true;
      I val[7];int k=0;
      while(k<7){
      int m=-1;
      for(int j=0;j<n;j++)if((k==0||val[k-1]<low[j])&&(m<0||low[m].r>low[j].r))m=j;
      if(m<0)return true;
      val[k++]=low[m];
      }
      {
       int count=0;
       I y=rt(norm(Y-X));
       if(y.l<=0)return true;
       V e=(Y-X)*(1/y);
       for(I a:val)for(I b:val){
        I z=(a-b+sq(y))/(2*y),x2=a-sq(z);
        if(x2.r<0)continue;
        for(int sign:{-1,1}){
          V W=X+e*z+rot(e)*(rt(x2)*sign);
          auto ok=[&](V T,bool high){
            I r1=norm(W-T);
            for(I v:val)if(!(r1<v)&&!(v<r1))return true;
            return high&&!(r1<d2)&&!(d2<r1);
          };
          if(!ok(U,false)||!ok(B,true)||!ok(P,true)||!ok(E,true)||!ok(F,true)||!ok(Q,true))continue;
          if(norm(W-W).r>=val[0].l||++count>=7)return true;
        }
       }
       return false;
      }
    }

    auto mid=(r.l+r.r)/2;
    return next(next,I(r.l,mid),left-1)||next(next,I(mid,r.r),left-1);
  };
  if(!walk(walk,I(-S,S),depth+2))return 3;
 }
 return 0;
}
constexpr int lim=18;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<(dual?8:16);mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   if(dual&&k==2)continue;
   L m=(b[k].l+b[k].r)/2;
   if(mask>>(dual&&k==3?2:k)&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){for(dual=1;dual>=0;dual--)for(mode=0;mode<=1;mode++){fill(totals,totals+5,0);
 I a(S/256,S);run({a,I(0,S),dual?I(0):I(-S,S),a},0);
 printf("two %d mode %d open %lld bounds %lld hull %lld U %lld\n",dual,mode,totals[0],totals[1],totals[2],totals[3]); fflush(stdout);assert(!totals[0]);}
}
