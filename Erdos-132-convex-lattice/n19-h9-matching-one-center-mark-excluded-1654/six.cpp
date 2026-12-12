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


constexpr int depth=14;
long long leaves,opens,extra[4];
I c(I a){return rt(1-sq(a)*half*half);}
L tiny;
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],tiny,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

I opp(I a,I b){return 1-2*a*b*(c(a)*c(b)-a*b*half*half);}
I chord(I a,I b){return a*c(b)+b*c(a);}
bool possible(I b,I t,I s,I z,int d){
 I cs=c(s),ct=c(t),p=2*b*t*(c(b)*ct+b*t*half*half);
 if(3*p.l>S)return false;
 tiny=max(T,sq((rt(3+4*p)-rt(3))*half).l);
 I be=chord(b,z);if(!clip(be,S/128,S))return false;
 V X={0,0},E={1,0},F=turn(E,-z),B=turn(E,-be),C={sq(s)*half,-s*cs},Q=turn({sq(t)*half,t*ct},-z);
 V L0[6]={B,C,Q,X,E,F};
 I low[80]={sq(b),sq(be),norm(C-Q),sq(z),sq(s),sq(t),opp(be,s),opp(z,s),opp(z,t)};
 if(bad(low,9))return false;
 if(d<5)return true;
 auto add=[&](auto&&self,I h,int e)->bool{
  extra[0]++;
  V W=B*(sq(h)*half)+rot(B)*(h*c(h));
  int n=9;
  low[n++]=norm(W-C);low[n++]=norm(W-Q);low[n++]=sq(h);
  low[n++]=opp(be,h);low[n++]=opp(b,h);
  if(bad(low,n))return false;
  if(e>=d+1){
   if(d<8)return true;
   auto center=[&](auto&& rec,I r,int l)->bool{
      extra[1]++;
      V M=B+(W-B)*(sq(r)*half)-rot(B-W)*(r*c(r));
      int k=n;
      for(int j=0;j<6;j++){
         I val=j==0?sq(r):norm(M-L0[j]);
         if(j==2&&val.l<=S&&val.r>=S)val=sq(r);
         low[k++]=val;
      }
      if(bad(low,k))return false;
      if(l>=d+1){
       I mc=low[n+1];
       V G=(C-M)*(I(1)/rt(mc));
       if(!clip(G.x,-S,S)||!clip(G.y,-S,S))return false;
       V L=(C+M)*half-rot(G)*rt(1-mc*half*half);
       for(int j=0;j<6;j++)if(j!=1)low[k++]=norm(L-L0[j]);
       low[k++]=norm(L-W);
       if(bad(low,k))return false;
       if(d<9)return true;
       I mq=norm(Q-M);if(!clip(mq,T,S))return false;
       V G0=(Q-M)*(rt(1+p)/rt(mq));
       if(!clip(G0.x,-2*S,2*S)||!clip(G0.y,-2*S,2*S))return false;
       auto mate=[&](auto&&mt,I y,int i)->bool{
        extra[2]++;
        if(sq(y).l>2*S)return false;
        V R=M+turn(G0,-y);
        int m=k;
        for(int j=0;j<6;j++){
          I val=norm(R-L0[j]);
          if((j==0||j==1)&&val.l<=S&&val.r>=S)val=sq(r);
          low[m++]=val;
        }
        low[m++]=norm(R-W);low[m++]=norm(R-L);
        if(bad(low,m))return false;
        if(i>=d+2){
          I qr=low[k+2];
          V V0=(R-Q)*(I(1)/rt(qr));if(!clip(V0.x,-S,S)||!clip(V0.y,-S,S))return false;
          V J=(Q+R)*half-rot(V0)*rt(1-qr*half*half);
          for(int j=0;j<6;j++)if(j!=2)low[m++]=norm(J-L0[j]);
          low[m++]=norm(J-L);low[m++]=norm(J-W);low[m++]=norm(J-M);
          if(bad(low,m))return false;
          if(d<12)return true;
          I D=rt(1+p);
          auto last=[&](auto&&fn,I v,int u)->bool{
            extra[3]++;
            V A=C+turn(E-C,v)*D;
            int nn=m;
            for(int j=0;j<6;j++)if(j!=1)low[nn++]=(j==4?sq(D-1)+D*sq(v):norm(A-L0[j]));
            I am=norm(A-M);
            low[nn++]=(am.l<=S&&am.r>=S)?sq(r):am;
            low[nn++]=norm(A-J);low[nn++]=norm(A-L);low[nn++]=norm(A-W);
            low[nn++]=norm(A-R);
            if(bad(low,nn))return false;
            if(u>=d+1)return true;
            auto mid=(v.l+v.r)/2;return fn(fn,I(v.l,mid),u+1)||fn(fn,I(mid,v.r),u+1);
          };
          return last(last,I(0,S),0);
        }
        auto h=(y.l+y.r)/2;return mt(mt,I(y.l,h),i+1)||mt(mt,I(h,y.r),i+1);
       };
       return mate(mate,I(0,2*S),0);
      }
      auto a=(r.l+r.r)/2;return rec(rec,I(r.l,a),l+1)||rec(rec,I(a,r.r),l+1);
    };
    return center(center,I(S/128,S),0);
  }
  L a=(h.l+h.r)/2;return self(self,I(h.l,a),e+1)||self(self,I(a,h.r),e+1);
 };
 return add(add,I(S/128,S),0);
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
  I a(S/128,S);
  go(a,a,a,a,0);
  printf("six primary leaves %lld open %lld W %lld M %lld R %lld A %lld\n",leaves,opens,extra[0],extra[1],extra[2],extra[3]);
  assert(!opens);
}
