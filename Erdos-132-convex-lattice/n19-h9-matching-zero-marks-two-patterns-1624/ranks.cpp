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



int mode;constexpr int depth=16;
long long leaves,opens,extra[4];
I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 int z[64]{};
 for(int d=0;d<7;d++){
   bool grow=false;
   auto push=[&](int i,int j,int delta=1){if(z[j]<z[i]+delta){z[j]=z[i]+delta;grow=true;}};
   for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(low[i].r<low[j].l)push(i,j);
   push(0,1,!(mode&1));push(3,2,!(mode&1));
   push(0,3,!(mode&2));push(1,2,!(mode&2));
   push(1,4);push(2,5);push(4,5,!(mode&2));
   push(3,7);push(2,6);push(7,6,!(mode&1));
   for(int i=0;i<n;i++)if(z[i]>=7)return true;
   if(!grow)break;
 }
 return false;
}
bool possible(I x,I t,I u,int d){
 if(mode&1)x=1;
 if(mode&2)t=u;
 I s=x*t,cs=c(s),ct=c(t),cu=c(u);
 I f=x*u*(cs*cu+s*u*half*half),p=2*t*f;
 if(3*p.l>S||s.r<S/128||t.l>u.r)return false;
 I m=t*half-f;
 if(!clip(m,-S,S))return false;
 I z=rt(1-sq(m)),cv2=half*(1+ct*z+t*m*half),cv=rt(cv2);
 if(!clip(cv,rt(3).l/2,S))return false;
 I v=(t*z*half-ct*m)/cv;
 if(mode&1)v=u;
 if(mode&2)v=s;
 if(!clip(v,max(s.l,S/128),u.r))return false;
 cv=c(v);
 V X={0,0},Y={1,0},A={1-sq(s)*half,s*cs},B={1-sq(t)*half,-t*ct},F={sq(u)*half,-u*cu},Q={sq(v)*half,v*cv};
 V C[6]={A,B,F,Q,X,Y};
 I low[64]={sq(s),sq(t),sq(u),sq(v),sq(s*ct+t*cs),sq(u*cv+v*cu),norm(A-Q),norm(B-F)};
 if(bad(low,8))return false;
 if(d<5)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V Z=A+turn(X-A,h);
  int n=8;
  for(int j=1;j<6;j++)low[n++]=j==4?sq(h):norm(Z-C[j]);
  if(bad(low,n))return false;
  if(e>=d+1){
    if(d<8)return true;
    auto center=[&](auto&& rec,I r,int l)->bool{
      extra[1]++;
      V R=Z+turn(A-Z,r);
      int k=n;
      for(int j=0;j<6;j++)low[k++]=j==0?sq(r):norm(R-C[j]);
      if(bad(low,k))return false;
      if(l>=d+1){
       I qr=low[n+3];
       V E=(R-Q)*(I(1)/rt(qr));
       if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return false;
       V J=(Q+R)*half-rot(E)*rt(1-qr*half*half);
       for(int j=0;j<6;j++)if(j!=3)low[k++]=norm(J-C[j]);
       low[k++]=norm(J-Z);
       if(bad(low,k))return false;
       I D=rt(1+p);
       V G=(B-R)*(D/rt(low[n+1]));
       if(!clip(G.x,-2*S,2*S)||!clip(G.y,-2*S,2*S))return false;
       auto mate=[&](auto&&go,I y,int i)->bool{
        extra[2]++;
        if(sq(y).l>2*S)return false;
        V M=R+turn(G,-y);
        int m=k;
        for(int j=0;j<6;j++)low[m++]=norm(M-C[j]);
        low[m++]=norm(M-Z);low[m++]=norm(M-J);
        if(bad(low,m))return false;
        if(i>=d+2){
         V all[12]={A,B,F,Q,X,Y,R,M,Z,J,{},{}};
         for(int w=0;w<2;w++){
          const int a=w?7:1,b=w?2:7;
          I ab=norm(all[a]-all[b]);if(!clip(ab,T,S))return false;
          V E=(all[b]-all[a])*(I(1)/rt(ab));
          if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return false;
          all[10+w]=(all[a]+all[b])*half-rot(E)*rt(1-ab*half*half);
          for(int j=0;j<10+w;j++)if(j!=a&&j!=b)low[m++]=norm(all[10+w]-all[j]);
          if(bad(low,m))return false;
         }
         const int end[8]={4,10,5,9,-1,-1,8,11};
         for(int j:{0,1,2,3,6,7}){
          auto single=[&](auto&&f,I u,int l)->bool{
           extra[3]++;
           V T0=all[j]+turn(all[end[j]]-all[j],u);
           int r=m;
           for(int k=0;k<12;k++)if(k!=j)low[r++]=k==end[j]?sq(u):norm(T0-all[k]);
           if(bad(low,r))return false;
           if(l>=d+1)return true;
           L a=(u.l+u.r)/2;return f(f,I(u.l,a),l+1)||f(f,I(a,u.r),l+1);
          };
          if(single(single,I(S/128,S),0))return true;
         }
         return false;
        }
        L a=(y.l+y.r)/2;return go(go,I(y.l,a),i+1)||go(go,I(a,y.r),i+1);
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
void go(I x,I t,I u,int d){
 if(!possible(x,t,u,d)){leaves++;return;}
 if(d==depth){if(opens++<4)printf("open %.9f %.9f %.9f\n",x.l/double(S),t.l/double(S),u.l/double(S));return;}
 auto halves=[](I a,bool split){
  if(!split)return vector<I>{a};
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x,!(mode&1)))for(I T0:halves(t,!(mode&2)))for(I U:halves(u,true))go(X,T0,U,d+1);
}
int main(){
 for(mode=0;mode<4;mode++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=extra[2]=extra[3]=0;
  go(a,a,a,0);
  printf("mode %d leaves %lld open %lld Z %lld R %lld M %lld single %lld\n",mode,leaves,opens,extra[0],extra[1],extra[2],extra[3]);
  fflush(stdout);assert(!opens);
 }
}
