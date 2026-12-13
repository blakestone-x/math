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


int n[10],mode;
bool match(I a,I b){return a.r>=b.l&&a.l<=b.r;}
int test(I m,I d,I u){
 if(d.l>7*m.r||d.r>S*121/100+1||d.r*1000<S*1000+866*m.l||d.l>S+m.r)return 1;
 I a=sq(m),e=sq(d),p=e-1;
 if((p-a-rt(3)*m).r<0)return 1;
 V J{d,0},Q=turn(J,m/d),R{Q.x,-Q.y};
 V B{rt(1-a/4),m/2},C{B.x,-B.y};
 if(!match(norm(Q-B),a))return 2;
 I z=(e+a-1)/(2*d*m);if(!clip(z))return 3;
 V H{z,rt(1-sq(z))};
 V X;
 if(mode==0) X=V{Q.x*z-Q.y*H.y,Q.y*z+Q.x*H.y}*(m/d);
 if(mode==1) X=V{Q.x*z+Q.y*H.y,Q.y*z-Q.x*H.y}*(m/d);
 if(mode==2) X=V{rt(1-sq(u)),u}*m;
 if(norm(X-Q).l>S||norm(X-R).l>S||norm(X-J).l>S)return 3;
 I lows[40]={a,norm(Q-C),norm(Q-R),norm(J-B),norm(X-J),norm(X-B),norm(X-C)};int k=7;
 if(norm(X-R).r<S)lows[k++]=norm(X-R);
 if(norm(X-Q).r<S)lows[k++]=norm(X-Q);
 if(mode==2){
  V W=V{X.x*z-X.y*H.y,X.x*H.y+X.y*z}*(d/m);
  if(W.y.r<Q.y.l||norm(W-Q).r<a.l)return 3;
  for(V Y:{Q,R,J,B,C})if(norm(W-Y).r<S)lows[k++]=norm(W-Y);
 }
 for(int i=0;i<k;i++)if(!clip(lows[i],a.l,S))return 4;
 if(ranktest(a,lows,k))return 5;
 return 0;
}
void go(I m,I d,I u,int dep){
 int k=test(m,d,u);
 if(dep==0||k){n[k]++;return;}
 L a=(m.l+m.r)/2,b=(d.l+d.r)/2,c=(u.l+u.r)/2;
 for(I x:{I(m.l,a),I(a,m.r)})for(I y:{I(d.l,b),I(b,d.r)}){
  if(mode<2)go(x,y,u,dep-1);
  else{go(x,y,{u.l,c},dep-1);go(x,y,{c,u.r},dep-1);}
 }
}
int main(){
 for(mode=0;mode<3;mode++){
 fill(n,n+10,0);go({S*16/100,S/4},{S*113/100,S*121/100+1},{-S/2,S/2},12);
 printf("mode %d open %d bounds %d turn %d support %d low %d ranks %d\n",mode,n[0],n[1],n[2],n[3],n[4],n[5]);
 assert(!n[0]);
 }
}

