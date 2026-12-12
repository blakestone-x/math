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
long long leaves,opens,extra[2];
I c(I a){return rt(1-sq(a)*half*half);}
L tiny;
bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],tiny,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

int kind;
bool extend(V *L0,I *low,int n0,int d,I p){
 V X=L0[4],E=L0[5],Q=L0[3],C=L0[2],A=L0[0],B=L0[1];
 tiny=max(T,sq((rt(3+4*p)-rt(3))*half).l);
 if(bad(low,n0))return false;
 if(d<4)return true;
 I D=rt(1+p),cq=rt(low[3]),bc=rt(low[7]);
 V R0=(B+C)*half-rot((C-B)*(I(1)/bc))*c(bc);
 int start=n0;
 if(kind==0){
  for(int l:{0,3,4,5})low[start++]=norm(R0-L0[l]);
  if(bad(low,start))return false;
 }
 auto mate1=[&](auto&&rec1,I h,int i)->bool{
  extra[0]++;
  int m=start;
  V R,M;
  if(kind==0){
   R=R0;
   V H=C-R;
   M=C+H*((D-1)-D*sq(h)*half)+rot(H)*(D*h*c(h));
   for(int l=0;l<6;l++)low[m++]=l==2?sq(D-1)+D*sq(h):norm(M-L0[l]);
  }
  if(kind==1){
   I q=p/h;if(!clip(q,S/128,S))return false;
   I f=(h+q)*half/D;if(!clip(f))return false;
   V Z=(C-A)*(I(1)/D);
   V U=Z*f-rot(Z)*rt(1-sq(f));
   R=A+U*h;M=C-U*q;
   for(int l=0;l<6;l++)if(l!=2)low[m++]=l==0?sq(h):norm(R-L0[l]);
   for(int l=1;l<6;l++)low[m++]=l==2?sq(q):norm(M-L0[l]);
  }
  if(kind==2){
   R=E-(E-C)*(sq(h)*half)+rot(E-C)*(h*c(h));
   I rq=1-2*cq*h*(c(cq)*c(h)-cq*h*half*half);if(!clip(rq,tiny,S))return false;
   for(int l=0;l<6;l++)if(l!=2)low[m++]=l==3?rq:l==5?sq(h):norm(R-L0[l]);
   if(bad(low,m))return false;
   I f=(rq+p)*half/rt(rq);if(!clip(f,0,D.r))return false;
   V U=(Q-R)*(I(1)/rt(rq));if(!clip(U.x,-S,S)||!clip(U.y,-S,S))return false;
   M=R+U*f+rot(U)*rt(1+p-sq(f));
   for(int l=0;l<6;l++)if(l!=3)low[m++]=norm(M-L0[l]);
  }
  if(bad(low,m))return false;
  if(i>=d+2){
     V all[]={L0[0],L0[1],L0[2],L0[3],X,E,R,M};
     int aa[4]={1,7,3,6},bb[4]={7,2,6,0};
     V J[4];bool ok[4]={};int count=0;
     for(int o=0;o<4;o++){
      V H=all[bb[o]]-all[aa[o]];
      I dist=norm(H);if(!clip(dist,T,S))continue;
      V O=(all[bb[o]]+all[aa[o]])*half-rot(H*(I(1)/rt(dist)))*c(rt(dist));
      int n=m;
      for(int l=0;l<8;l++)if(l!=aa[o]&&l!=bb[o])low[n++]=norm(O-all[l]);
      if(!bad(low,n)){J[o]=O;ok[o]=true;count++;}
     }
     if(count<2)return false;
     for(int a=0;a<4;a++)if(ok[a])for(int b=0;b<a;b++)if(ok[b]){
      int n=m;
      for(int o:{a,b})for(int l=0;l<8;l++)if(l!=aa[o]&&l!=bb[o])low[n++]=norm(J[o]-all[l]);
      low[n++]=norm(J[a]-J[b]);
      if(bad(low,n))continue;
      if(d<9)return true;
      for(int ij:{0,1,2,3}){
       auto single=[&](auto&&test,I w,int i)->bool{
        extra[1]++;
        int anchor=4+ij/2;
        V P=all[ij],V0=all[anchor],v=V0-P;
        V T=V0-v*(sq(w)*half)+rot(v)*((ij%2==0?w:-w)*c(w));
        int z=n;
        for(int l=0;l<8;l++)if(l!=ij)low[z++]=l==anchor?sq(w):norm(T-all[l]);
        low[z++]=norm(T-J[a]);low[z++]=norm(T-J[b]);
        if(bad(low,z))return false;
        if(i>=d)return true;
        L h=(w.l+w.r)/2;return test(test,I(w.l,h),i+1)||test(test,I(h,w.r),i+1);
       };
       if(single(single,I(S/128,S),0))return true;
      }
     }
     return false;
    }
  L a=(h.l+h.r)/2;return rec1(rec1,I(h.l,a),i+1)||rec1(rec1,I(a,h.r),i+1);
 };
 return mate1(mate1,I(kind?S/128:0,S),0);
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
 for(kind=0;kind<3;kind++)
 for(mode=0;mode<4;mode++){
  I a(S/128,S);leaves=opens=extra[0]=extra[1]=0;
  go(a,a,a,0);
  printf("kind %d mode %d leaves %lld open %lld extension %lld single %lld\n",kind,mode,leaves,opens,extra[0],extra[1]);
  fflush(stdout);assert(!opens);
 }
}
