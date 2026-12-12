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
constexpr int depth=16;
long long leaves,opens,extra[4];
I c(I a){return rt(1-sq(a)*half*half);}
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],T,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

// L0 = A,B,C,Q,X,E. Extend by J,R,M,O, then one single.
bool extend(V *L0,I *low,int n0,int d,I p){
 V E=L0[5],Q=L0[3],C=L0[2];
 if(bad(low,n0))return false;
 if(d<5)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V J=E+(Q-E)*(sq(h)*half)-rot(E-Q)*(h*c(h));
  int n=n0;
  for(int j=0;j<6;j++)if(j!=3)low[n++]=j==5?sq(h):norm(J-L0[j]);
  if(bad(low,n))return false;
  auto center=[&](auto&&rec,I r,int z)->bool{
      extra[1]++;
      V R=Q+(J-Q)*(sq(r)*half)-rot(Q-J)*(r*c(r));
      int k=n;
      I rc=norm(R-C);if(rc.r<S||rc.l>S)return false;
      for(int j=0;j<6;j++)if(j!=2)low[k++]=j==3?sq(r):norm(R-L0[j]);
      if(bad(low,k))return false;
      if(z>=d+1){
       if(d<7)return true;
       I D=rt(1+p);
       V G=C-R;
       auto mate=[&](auto&&rec,I y,int j)->bool{
         extra[2]++;
         V M=C+G*((D-1)-D*sq(y)*half)+rot(G)*(D*y*c(y));
         int m=k;
         for(int i=0;i<6;i++)low[m++]=i==2?sq(D-1)+D*sq(y):norm(M-L0[i]);
         low[m++]=norm(M-J);
         if(bad(low,m))return false;
         if(j>=d+2){
          I bm=low[k+1];
          V O=(M+L0[1])*half-rot((M-L0[1])*(I(1)/rt(bm)))*rt(1-bm*half*half);
          for(int i=0;i<6;i++)if(i!=1)low[m++]=norm(O-L0[i]);
          low[m++]=norm(O-J);low[m++]=norm(O-R);
          if(bad(low,m))return false;
          if(d<10)return true;
          V all[]={L0[0],L0[1],L0[2],L0[3],L0[4],L0[5],J,R,M,O};
          int anchor[]={4,4,5,5,-1,-1,-1,6,9};
          for(int j:{0,1,2,3,7,8}){
           auto single=[&](auto&&test,I w,int i)->bool{
            extra[3]++;
            V P=all[j],V0=all[anchor[j]],v=V0-P;
            V T=V0-v*(sq(w)*half)+rot(v)*((j==0||j==2?w:-w)*c(w));
            int z=m;
            for(int l=0;l<10;l++)if(l!=j)low[z++]=l==anchor[j]?sq(w):norm(T-all[l]);
            if(bad(low,z))return false;
            if(i>=d)return true;
            L h=(w.l+w.r)/2;return test(test,I(w.l,h),i+1)||test(test,I(h,w.r),i+1);
           };
           if(single(single,I(S/128,S),0))return true;
          }
          return false;
         }
         L h=(y.l+y.r)/2;
         return rec(rec,I(y.l,h),j+1)||rec(rec,I(h,y.r),j+1);
       };
       return mate(mate,I(0,S),0);
      }
      L h=(r.l+r.r)/2;
      return rec(rec,I(r.l,h),z+1)||rec(rec,I(h,r.r),z+1);
  };
  if(e>=d+1)return center(center,I(S/128,S),0);
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
}
// Row I: modes 0 (u<=v) and 1 (v<=u).
bool diameter(I x,I b,I a,int d){
 I u=mode==1?b:b*x,v=mode==1?b*x:b;
 I s=mode==1?a*x:a,t=mode==1?a:a*x;
 if(u.r<S/128||v.r<S/128||s.r<S/128||t.r<S/128)return false;
 I p=b*x*a;if(3*p.l>S)return false;
 I D=rt(1+p),q=(s+u)*half/D,w=(t+v)*half/D;
 if(!clip(q)||!clip(w))return false;
 V U={q,-rt(1-sq(q))},W={w,rt(1-sq(w))};
 V X={0,0},E={D,0},A=E-U*u,B=E-W*v,C=U*s,Q=W*t;
 V L0[6]={A,B,C,Q,X,E};
 I low[48]={sq(u),sq(v),norm(U*u-W*v),norm(C-Q),sq(s),sq(t),norm(A-Q),norm(B-C)};
 return extend(L0,low,8,d,p);
}
// Row II: modes 2 (a<=b) and 3 (b<=a).
I chord(I a,I b){return a*c(b)+b*c(a);}
bool unit(I x,I b,I s,int d){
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
 if(mode==3){swap(a,b);swap(s,t);}
 ct=c(t);cs=c(s);
 I ab=chord(a,b),cq=chord(s,t);if(!clip(ab,S/128,S)||!clip(cq,S/128,S))return false;
 V X={0,0},E={1,0},A=turn(E,a),B=turn(E,-b),C={sq(s)*half,-s*cs},Q={sq(t)*half,t*ct};
 V L0[6]={A,B,C,Q,X,E};
 I low[48]={sq(a),sq(b),sq(ab),sq(cq),sq(s),sq(t),norm(A-Q),norm(B-C)};
 return extend(L0,low,8,d,p);
}
void go(I x,I b,I s,int d){
 if(!(mode>=2 ? unit(x,b,s,d) : diameter(x,b,s,d))){leaves++;return;}
 if(d==depth){opens++;return;}
 auto halves=[](I a){
  L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};
 };
 for(I X:halves(x))for(I B:halves(b))for(I S0:halves(s))go(X,B,S0,d+1);
}
int main(){
 for(mode=0;mode<4;mode++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=extra[2]=extra[3]=0;
  go(a,a,a,0);
  printf("mode %d leaves %lld open %lld J %lld R %lld M %lld single %lld\n",mode,leaves,opens,extra[0],extra[1],extra[2],extra[3]);
  fflush(stdout);assert(!opens);
 }
}
