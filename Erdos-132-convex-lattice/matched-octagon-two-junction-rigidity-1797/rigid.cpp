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


#include <array>
I c(I a){return rt(1-sq(a)*half*half);}
int mode; bool extra,octa;
long long leaves,opens;
bool bad(I*v,int n){
 for(int i=0;i<n;i++)if(!clip(v[i],T,S))return true;
 return ranktest(I(T,S),v,n);
}
bool right(V x,V y,V &z){
 I f=rt(norm(y-x));
 if(!clip(f,S/128,S))return false;
 V r=(y-x)*(I(1)/f);
 if(!clip(r.x,-S,S)||!clip(r.y,-S,S))return false;
 z=(x+y)*half-rot(r)*c(f);
 return true;
}

constexpr int dep=16;
int flp;
bool test(I a,I b,I g,I z,int d){
 I p=a*b,h=p/g;
 if(!clip(p,0,172*S/1000+1)||!clip(h,S/128,S))return false;
 if(mode==3&&g.r<h.l)return false;
 if(mode==1){
   if(g.r<h.l)return false;
   if(flp)swap(g,h);
 }
 I L=c(a-b),D=rt(1+p),delta=p/(D+1);
 V B{0,0},P{a,0},F{(a+b)*half,-L},Q{(a-b)*half,-L},K,R,A,Y;
 I low[64]={sq(a),sq(b),sq(g),sq(h)};
 int n=4;
 if(mode==3){
   V t0=turn((Q-P)*(I(1)/D),-z);R=P+t0;
   low[n++]=sq(delta)+D*sq(z);
   low[n++]=1+sq(a)+2*a*t0.x;low[n++]=norm(R-F);
   if(bad(low,n))return false;
   I br=norm(R);if(!clip(low[5],br.l,br.r))return false;
   I dbr=rt(low[5]);
   Y=R*half+rot(R)*(c(dbr)/dbr);
   V W=R*half-rot(R)*(c(dbr)/dbr);
   V v=W*((h-g)*half)+rot(W)*c(g-h);
   if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
   K=Y-v*g;A=R-v*h;
   for(V X:{B,P,F,Q})low[n++]=norm(X-K);
   for(V X:{B,P,F,Q})low[n++]=norm(X-A);
   for(V X:{P,F,Q})low[n++]=norm(X-Y);
 }else {
   V v=((Q-P)*((g+h)*half)+rot(Q-P)*c(g-h))*(I(1)/(1+p));
   K=P+v*g;R=Q-v*h;
   low[n++]=sq(a)+sq(g)+2*a*g*v.x;
   low[n++]=sq(b)+sq(h)+2*b*h*v.x;
   low[n++]=1-p-2*a*h*v.x;low[n++]=1-p-2*b*g*v.x;
   if(bad(low,n))return false;
   if(mode==0){
     if(!clip(z,S/128,S))return false;
     I bk=norm(K);if(!clip(low[4],bk.l,bk.r))return false;
     I f=rt(low[4]);
     V e=K*(I(1)/f);
     if(!clip(e.x,-S,S)||!clip(e.y,-S,S))return false;
     I q=(sq(z)+low[4]-1)/(2*f*z);
     if(!clip(q,-S,S))return false;
     V u=e*q-rot(e)*rt(1-sq(q));
     if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
     A=u*z;low[n++]=sq(z);
     for(V X:{P,F,Q,R})low[n++]=norm(X-A);
     if(bad(low,n))return false;
     I t=z*half-p/(2*z);
     if(!clip(t,-S,S))return false;
     Y=u*t+rot(u)*rt(1-sq(t));
     for(V X:{P,K,F,Q,R})low[n++]=norm(X-Y);
   }else if(mode==1){
     I br=norm(R);
     if(!clip(low[6],br.l,br.r))return false;
     I f=rt(low[6]);
     if(!clip(f,S/128,S)||z.l>=f.r)return false;
     Y=R*half+rot(R)*(c(f)/f);
     V W=R*half-rot(R)*(c(f)/f);
     A=R+W*(delta-D*sq(z)*half)-rot(W)*(D*z*c(z));
     low[n++]=sq(delta)+D*sq(z);
     low[n++]=sq(delta)+D*sq(f*c(z)-z*c(f));
     for(V X:{P,K,F,Q})low[n++]=norm(X-A);
     for(V X:{P,K,F,Q})low[n++]=norm(X-Y);
   }else{
     if(!clip(z,S/128,S))return false;
     I f=p/z;
     if(!clip(f,S/128,S))return false;
     V u=(F*((z+f)*half)-rot(F)*c(z-f))*(I(1)/(1+p));
     A=u*z;Y=F-u*f;
     low[n++]=sq(z);low[n++]=sq(f);
     if(extra){I ka=norm(K-A);if(!clip(ka,S,S))return false;for(V X:{P,Q,R})low[n++]=norm(X-A);}else for(V X:{P,K,Q,R})low[n++]=norm(X-A);
     if(octa){I yr=norm(Y-R);if(!clip(yr,S,S))return false;for(V X:{P,K,Q})low[n++]=norm(X-Y);}else for(V X:{P,K,Q,R})low[n++]=norm(X-Y);
   }
 }
 if(bad(low,n))return false;
 if(d<3)return true;
 V pts[]={B,P,K,Y,F,Q,R,A};
 V X[8];
 auto areas=[](V u,V v){return u.x*v.y-u.y*v.x;};
 auto side=[&](int i){return pts[(i+1)%8]-pts[i];};
 for(int i=0;i<8;i++)if(areas(side(i),side((i+1)%8)).l>=0)return false;
 for(int i=0;i<7;i++){
   if(!right(pts[i],pts[(i+1)%8],X[i]))continue;
   int m=n;
   for(int k=0;k<8;k++)if(k!=i&&k!=(i+1)%8)low[m++]=norm(X[i]-pts[k]);
   if(bad(low,m))continue;
   
   for(int l=i+1;l<8;l++)if(right(pts[l],pts[(l+1)%8],X[l])){
    int r=m;
    for(int k=0;k<8;k++)if(k!=l&&k!=(l+1)%8)low[r++]=norm(X[l]-pts[k]);
    low[r++]=norm(X[l]-X[i]);
    if(bad(low,r))continue;
    if(d>=10){
      auto same=[&](int step,int need){
        I hull=norm(pts[0]-pts[step]);
        for(int t=1;t<8;t++){
          I w=norm(pts[t]-pts[(t+step)%8]);
          hull.l=min(hull.l,w.l);hull.r=max(hull.r,w.r);
        }
        int64_t prev=-1;
        for(int j=0;j<need;j++){
          int64_t best=S+1;
          for(int t=0;t<r;t++)if((low[t].l>hull.r||low[t].r<hull.l)&&low[t].l>prev)
            best=min(best,low[t].r);
          if(best>S)return false;prev=best;
        }
        return true;
      };
      if(octa ? same(1,5) : (same(1,6)&&same(2,6)))continue;
      if(mode==2&&!extra){
        auto eq=[&](initializer_list<I> xs){
          I a(*xs.begin());
          for(auto x:xs){a.l=min(a.l,x.l);a.r=max(a.r,x.r);}
          int64_t prev=-1;
          for(int i=0;i<6;i++){int64_t best=S+1;for(int t=0;t<r;t++)if((low[t].l>a.r||low[t].r<a.l)&&low[t].l>prev) best=min(best,low[t].r);
           if(best>S)return false;prev=best;}
          return true;
        };
        if(eq({sq(a),sq(b),sq(g),sq(h),sq(z),sq(p/z)})&&eq({norm(K-Y),norm(K-B)})) continue;
      }
    }
    return true;
   }
 }
 return false;
}
void go(I a,I b,I g,I z,int d){
 if(!test(a,b,g,z,d)){leaves++;return;}
 if(d==dep){opens++;return;}
 auto split=[](I x){L m=(x.l+x.r)/2;return array<I,2>{I(x.l,m),I(m,x.r)};};
 for(I x:split(a))for(I y:split(b)){
   if(d<2&&mode==1)for(I h:split(g))go(x,y,h,z,d+1);
   else if(d<2&&mode==3)for(I s:split(z))go(x,y,g,s,d+1);
   else for(I h:split(g))for(I s:split(z))go(x,y,h,s,d+1);
 }
}
int main(){
 for(int q=0;q<6;q++){extra=q>=4;octa=q==5;mode=extra?2:q;
   leaves=opens=0;I t(S/128,S);for(flp=0;flp<1+(mode==1);flp++)go(t,t,t,I(0,S),0);
   printf("chart %d leaves %lld open %lld\n",q,leaves,opens);fflush(stdout);assert(!opens);
 }
}
