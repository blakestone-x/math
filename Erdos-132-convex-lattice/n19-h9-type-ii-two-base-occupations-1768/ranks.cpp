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
using Box=array<I,3>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
int mode;
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 assert(n>0&&n<=50);
 L upper=d2.r;
 L tiny=max(T,d2.l/16384);
 if(mode>=4)tiny=max(tiny,sq((1-d2)/(rt(1-d2/4)+rt(3*d2/4))).l);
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



int test0(Box box,int depth){
 auto [u,v,b]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<b)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(b+p/b)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2};
 V W{0,0},A{1,0},Q=A-D*u,P=D*v,B=A-G*b;
 I z=rt(d2-sq(u)/4),w=rt(d2-sq(b)/4);
 V Z=D*(v/2)+rot(D)*((p/2-sq(v)/4)/(L1+z));
 V U=A-G*(b/2)+rot(G)*w;
 V J=mode&1?U:Z;
 I low[64]={sq(v),sq(u),sq(b),norm(B-P),norm(B-Q),norm(J),norm(J-(mode&1?Q:B)),norm(J-P)};
 if(bad(low,8,d2))return 1;
 if(depth<4)return 0;
 auto check=[&](auto &&rec,I t,int j)->bool{
    I k=1-sq(t)/2;
    if((2*d*k)<1)return false;
    V F=B*((d-k)/d)+rot(B)*(t*l(t)/d);
    I r=norm(F-Q);
    low[8]=r;low[9]=sq(1-d)+d*sq(t);
    int n=10;
    for(V X:{P,J})low[n++]=norm(F-X);
    I af=norm(A-F);
    if(mode<2)low[n++]=af;
    else if(af<d2||d2<af)return false;
    if(bad(low,n,d2))return false;
    if(j>=3||j==depth+2){
      V Y=(F+Q)*(I(1)/2)+rot(F-Q)*(rt(d2-low[8]/4)/rt(low[8]));
      for(V X:{B,P,W,A,J})low[n++]=norm(Y-X);
      if(bad(low,n,d2))return false;
      if(j==depth+2&&depth>=7){
       auto need=[&](auto&& sub,I y,int s)->bool{
        V E=B+(F-B)*(sq(y)/2)+rot(F-B)*(y*l(y));
        int k=n;
        low[k++]=sq(y);
        for(V H:{W,A,P,Q,J,Y})low[k++]=norm(E-H);
        if(bad(low,k,d2))return false;
        if(s>=4){
         I q=rt(norm(P-E));
         if(q.r<S/256)return false;
         q.l=max(q.l,S/256);
         V X=(E+P)*(I(1)/2)+rot(E-P)*(rt(d2-sq(q)/4)/q);
         for(V H:{W,A,B,F,Q,J,Y})low[k++]=norm(X-H);
         if(bad(low,k,d2))return false;
        }
        if(s==depth)return true;
        L m=(y.l+y.r)/2;
        return sub(sub,I(y.l,m),s+1)||sub(sub,I(m,y.r),s+1);
       };
       if(!need(need,I(S/256,S),0))return false;
      }
    }
    if(j==depth+2)return true;
    L m=(t.l+t.r)/2;
    return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(0,S),0)?0:2;
}

int test1(Box box,int depth){
 auto [u,v,b]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<b)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(b+p/b)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2};
 V W{0,0},A{1,0},Q=A-D*u,P=D*v,B=A-G*b;
 I z=rt(d2-sq(u)/4),w=rt(d2-sq(b)/4);
 V Z=D*(v/2)+rot(D)*((p/2-sq(v)/4)/(L1+z));
 V U=A-G*(b/2)+rot(G)*w;
 I low[64]={sq(v),sq(u),sq(b),norm(B-P),norm(B-Q),norm(U),norm(Z),norm(U-Q),norm(Z-B),norm(U-P),norm(U-Z)};
 if(bad(low,11,d2))return 1;
 if(depth<4)return 0;
 auto check=[&](auto &&rec,I t,int j)->bool{
    I k=1-sq(t)/2;
    if((2*d*k)<1)return false;
    V F=B*((d-k)/d)+rot(B)*(t*l(t)/d);
    I r=norm(F-Q);
    low[11]=r;low[12]=sq(1-d)+d*sq(t);
    int n=13;
    for(V X:{P,Z,U})low[n++]=norm(F-X);
    I af=norm(A-F);
    low[n++]=af;
    if(bad(low,n,d2))return false;
    if(j>=3||j==depth+2){
      V Y=(B+P)*(I(1)/2)+rot(B-P)*(rt(d2-low[3]/4)/rt(low[3]));
      for(V X:{F,Q,W,A,Z,U})low[n++]=norm(Y-X);
      if(bad(low,n,d2))return false;
      if(j==depth+2&&depth>=7){
       auto need=[&](auto&& sub,I y,int s)->bool{
        V E=Q+(P-Q)*(sq(y)/2)-rot(P-Q)*(y*l(y));
        int k=n;
        low[k++]=sq(y);
        for(V H:{W,A,B,F,U,Z,Y})low[k++]=norm(E-H);
        if(bad(low,k,d2))return false;
        if(s==depth)return true;
        L m=(y.l+y.r)/2;
        return sub(sub,I(y.l,m),s+1)||sub(sub,I(m,y.r),s+1);
       };
       if(!need(need,I(S/256,S),0))return false;
      }
    }
    if(j==depth+2)return true;
    L m=(t.l+t.r)/2;
    return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(0,S),0)?0:2;
}

int test2(Box box,int depth){
 auto [u,v,b]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<b)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(b+p/b)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V D{h,-L1},G{k,L2};
 V W{0,0},A{1,0},Q=A-D*u,P=D*v;
 I z=rt(d2-sq(u)/4),w=rt(d2-sq(b)/4);
 V Z=D*(v/2)+rot(D)*((p/2-sq(v)/4)/(L1+z));
 I y=p/b;
 if(d<y)return 1;
 I low[64]={sq(v),sq(u),sq(b),sq(y),norm(Z),sq(y)/4+sq((sq(y)/4-p/2)/(w+L2))};
 if(bad(low,6,d2))return 1;
 if(depth<3)return 0;
 auto check=[&](auto &&rec,I t,int j)->bool{
   I x=1-sq(t)/2,r=t*l(t);
   V T{sq(t)/2,r},H=G*x-rot(G)*r;
   if(H.y.r<0)return false;
   V B=A-H*b,E=T+H*y,U=T+H*(y/2)+rot(H)*((sq(y)/4-p/2)/(w+L2));
   int n=6;
   low[n++]=sq(t);
   for(V M:{T,B,E,U})for(V N:{W,Q,P,Z}){
    low[n++]=norm(M-N);
   }
   if(bad(low,n,d2))return false;
   if(j>=3){
    I i=rt(norm(B-P));
    if(i.r<S/256)return false;
    i.l=max(i.l,S/256);
    V X=(B+P)*(I(1)/2)+rot(B-P)*(rt(d2-sq(i)/4)/i);
    for(V M:{W,T,A,Q,E,U,Z})low[n++]=norm(M-X);
    if(bad(low,n,d2))return false;
   }
   if(j==depth+1)return true;
   L m=(t.l+t.r)/2;
   return rec(rec,I(t.l,m),j+1)||rec(rec,I(m,t.r),j+1);
 };
 return check(check,I(S/256,S),0)?0:2;
}

int test3(Box box,int depth){
 auto [u,v,a]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<a)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(a+p/a)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V G{h,L1},H{k,-L2};
 V W{0,0},F{1,0},A=F-G*u,T=G*v,E=F-H*a;
 V B=F-H*(a/2)-rot(H)*l(a),U=F-G*(u/2)+rot(G)*rt(d2-sq(u)/4);
 if(B.y.l>0)return 1;
 I low[64]={sq(v),sq(u),sq(a),norm(B),norm(B-T),norm(B-A),norm(B-U),norm(U),norm(U-E),norm(T-U),norm(T-E),norm(E-A)};
 if(bad(low,12,d2))return 1;
 if(depth<4)return 0;
 auto check=[&](auto &&rec,I r,int depth2)->bool{
  int n=12;
  V o=mode==6?A:T,H=mode==6?T-A:A-T;
  V J=o+H*(d*(1-sq(r)/2))-rot(H)*(d*r*l(r));
  low[n++]=sq(d-1)+d*sq(r);
  for(V N:{W,F,E,B,U})low[n++]=norm(J-N);
  if(bad(low,n,d2))return false;
  if(depth2>=3){
   auto add=[&](V P,V Q)->V{
    I s=rt(norm(P-Q));s.l=max(s.l,S/256);s.r=max(s.l,s.r);
    return (P+Q)*(I(1)/2)+rot(P-Q)*(rt(d2-sq(s)/4)/s);
   };
   if(mode==6){
    V X=add(J,E);
    for(V N:{W,T,A,B,F,U})low[n++]=norm(X-N);
   }else{
    V X=add(A,J),Y=add(J,B);
    for(V N:{W,T,B,E,F,U})low[n++]=norm(X-N);
    for(V N:{W,T,A,E,F,U,X})low[n++]=norm(Y-N);
   }
   if(bad(low,n,d2))return false;
  }
  if(depth2==depth+1)return true;
  L m=(r.l+r.r)/2;
  return rec(rec,I(r.l,m),depth2+1)||rec(rec,I(m,r.r),depth2+1);
 };
 return check(check,I(0,S),0)?0:2;
}

int test4(Box box,int depth){
 auto [u,v,a]=box;
 I p=u*v;
 if(p.l>31*S/100)return 1;
 p.r=min(p.r,31*S/100);
 I d2=1-p,d=rt(d2);
 if(d<u||d<v||d<a)return 1;
 I h=(u+v)/2,L1=rt(1-sq(h));
 I k=(a+p/a)/2;
 if(k.l>S)return 1;
 k.r=min(k.r,S);
 I L2=rt(1-sq(k));
 V G{h,L1},H{k,-L2};
 V W{0,0},F{1,0},A=F-G*u,E=F-H*a;
 V B=F-H*(a/2)-rot(H)*l(a),U=F-G*(u/2)+rot(G)*rt(d2-sq(u)/4);
 if(B.y.l>0)return 1;
 I low[64]={sq(u),sq(a),norm(B),norm(B-A),norm(B-U),norm(U),norm(U-E),norm(E-A)};
 if(bad(low,8,d2))return 1;
 if(depth<3)return 0;
 auto check=[&](auto &&rec,I r,int depth2)->bool{
  int m=8;
  V T=A*((d-1+sq(r)/2)/d)+rot(A)*(r*l(r)/d);
  if(T.y.r<0)return false;
  I wt=sq(d-1)+d*sq(r);
  if(wt<sq(v))return false;
  low[m++]=wt;
  for(V N:{F,E,B,U})low[m++]=norm(T-N);
  if(bad(low,m,d2))return false;
  if(depth2==depth+1){
   if(depth<5)return true;
   auto need=[&](auto&& sub,I b,int j)->bool{
    I y=p/b;
    if(y.l>d.r||y.r<S/256)return false;
    y.l=max(y.l,S/256);
    y.r=min(y.r,d.r);
    I h=(b+y)/2;
    V e=A-T,D=e*h+rot(e)*rt(1-sq(h));
    V Q=A-D*b,P=T+D*y;
    int n=m;
    low[n++]=sq(y);low[n++]=sq(b);
    for(V H:{P,Q})for(V N:{W,F,E,B,U})low[n++]=norm(H-N);
    if(bad(low,n,d2))return false;
    if(j>=3){
     auto add=[&](V P,V Q)->V{
      I s=rt(norm(P-Q));s.l=max(s.l,S/256);s.r=max(s.l,s.r);
      return (P+Q)*(I(1)/2)+rot(P-Q)*(rt(d2-sq(s)/4)/s);
     };
     V X=add(P,E),Y=add(A,Q),Z=add(Q,B);
     for(V N:{W,T,A,B,F,Q,U})low[n++]=norm(X-N);
     for(V N:{W,T,B,E,F,P,U,X})low[n++]=norm(Y-N);
     for(V N:{W,T,A,E,F,P,U,X,Y})low[n++]=norm(Z-N);
     if(bad(low,n,d2))return false;
    }
    if(j==depth+1)return true;
    L x=(b.l+b.r)/2;
    return sub(sub,I(b.l,x),j+1)||sub(sub,I(x,b.r),j+1);
   };
   return need(need,I(S/256,S),0);
  }
  L x=(r.l+r.r)/2;
  return rec(rec,I(r.l,x),depth2+1)||rec(rec,I(x,r.r),depth2+1);
 };
 return check(check,I(0,S),0)?0:2;
}
constexpr int lim=17;
void run(Box box,int depth){
 int r=mode<=3 ? test0(box,depth) : mode==4 ? test1(box,depth) : mode==5 ? test2(box,depth) : mode<=7 ? test3(box,depth) : test4(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 for(int mask=0;mask<8;mask++){
  auto b=box;
  for(int k=0;k<3;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){
 for(mode=0;mode<=8;mode++){
   fill(totals,totals+5,0);
   I a(S/256,S);run({a,mode==8?I(0,S):a,a},0);
   printf("mode %d open %lld core %lld extra %lld\n",mode,totals[0],totals[1],totals[2]);
   fflush(stdout);assert(!totals[0]);
 }
}
