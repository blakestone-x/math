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

using Box=array<I,4>;

int mode;
int cap;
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



bool unit(V U,V &E,I m2){
 I q=norm(U);if(!clip(q,m2.l,S))return false;
 E=U*(1/rt(q));return clip(E.x,-S,S)&&clip(E.y,-S,S);
}

struct Link{I x,y,c,s;};
bool link(I z,I p,I D,I m2,Link &l){
 I f=rt(p+sq(z));I x=f+z,y=f-z;
 if(!clip(x,S/128,S)||!clip(y,S/128,S))return false;
 if(z.l>=0)y=p/x;else if(z.r<=0)x=p/y;
 if(!clip(x,S/128,S)||!clip(y,S/128,S))return false;
 if(sq(x).r<m2.l||sq(y).r<m2.l)return false;
 l={x,y,rt(1-sq(z))/D,f/D};return true;
}
V turn(V U,V R){return U*R.x+rot(U)*R.y;}
V direction(I a){return {1-2*sq(a),2*a*rt(1-sq(a))};}
long long extra;
bool refine(I a,V *v,I p,I D,V E,I m2,I *low,int n,int dep){
 int k=n;Link L;
 if(!link(a,p,D,m2,L))return false;
 V W=turn(E,{L.c,L.s});
 if(!clip(W.x,-S,S)||!clip(W.y,-S,S))return false;
 v[3]=v[2]+W*L.x;v[8]=v[7]-W*L.y;
 low[n++]=sq(L.x);low[n++]=sq(L.y);
 for(int j:{3,8}){
   if(!clip(v[j].y,D.l-S,S))return false;
   for(int i:{0,1,5,6,9,10}){
    I g=norm(v[j]-v[i]);if(!clip(g,m2.l,S))return false;
    low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return false;
 bool ok=false;
 for(int i:{2,7}){
  V X=(v[i]+v[i+1])*(I(1)/2)+rot(W)*((i==2?1:-1)*rt(1-sq(i==2?L.x:L.y)/4));
  int m=n;
  for(int j:{0,1,2,3,5,6,7,8,9,10})if(j!=i&&j!=i+1){
   I g=norm(v[j]-X);if(!clip(g,m2.l,S))break;
   low[m++]=g;
  }
  if(m==n+8&&!ranktest(m2,low,m)){ok=true;break;}
 }
 if(!ok)return false;
 if(!dep)return true;
 auto mid=(a.l+a.r)/2;extra++;
 return refine({a.l,mid},v,p,D,E,m2,low,k,dep-1)||refine({mid,a.r},v,p,D,E,m2,low,k,dep-1);
}
int test(Box box,int dep){
 auto [w,z,a,b]=box;
 I p=sq(w),D2=1+p,D=rt(D2),m2(S/16384,S/4);
 I m=p/(rt(D2-I(1)/4)+rt(I(3)/4));m2.l=max(m2.l,sq(m).l);
 Link L;if(!link(z,p,D,m2,L))return 0;
 V A=direction(a),B=direction(b),E=turn(A,B);
 if(!clip(E.x,-S,S)||!clip(E.y,0,S))return 0;
 V F={L.c,-L.s};
 V v[16];v[1]={0,0};v[6]={0,D};v[0]=v[1]-F*L.x;v[5]=v[6]+F*L.y;
 V T=turn(V{D*B.y,1-D*B.x},A);
 if(mode==17){v[7]=rot(A);v[2]=T;}
 else {v[2]=v[6]-rot(A);v[7]=v[6]-T;}
 if(!clip(v[2].x)||!clip(v[7].x,-S,0))return 0;
 for(int j:{0,5,2,7})if(!clip(v[j].y,D.l-S,S))return 0;
 I low[100];int n=0;
 auto add=[&](I g){
  if(!clip(g,m2.l,S))return false;
  low[n++]=g;return true;
 };
 if(!add(sq(L.x))||!add(sq(L.y)))return 0;
 I g=sq(D-1)+4*D*sq(a),h=sq(D-1)+4*D*sq(b);
 if(!add(g)||!add(h))return 0;
 if(!add(sq(D*(B.y-A.y))+sq(1-D*(A.x+B.x))))return 0;
 for(int j:{0,5})for(int k:{2,7})if(!add(norm(v[j]-v[k])))return 0;
 v[9]=(v[5]+v[6])*(I(1)/2)-rot(F)*rt(1-sq(L.y)/4);
 for(int j:{0,1,2,7})if(!add(norm(v[9]-v[j])))return 0;
 if(ranktest(m2,low,n))return 0;
 for(int i:{1,6}){
  I len2=((i==1)==(mode==17))?h:g;
  if(!clip(len2,m2.l,S))continue;
  V d=v[i+1]-v[i],u=d*(1/rt(len2));if(!clip(u.x,-S,S)||!clip(u.y,-S,S))continue;
  v[10]=(v[i+1]+v[i])*(I(1)/2)+rot(u)*rt(1-len2/4);
  int t=n;bool ok=true;
  for(int j:{0,1,2,5,6,7,9})if(j!=i&&j!=i+1&&!add(norm(v[10]-v[j])))ok=false;
  if(ok&&!ranktest(m2,low,n)&&(dep<7||refine({-S/2,S/2},v,p,D,E,m2,low,n,dep+1)))return 1;
  n=t;
 }
 return 0;
}
long long ct[2];void go(Box box,int depth){
 if(!(test(box,depth))){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}


int main(){
 cap=18;I z(-S/2,S/2),w(S/128,415*S/1000),t(0,S/2);
 for(mode=17;mode<=26;mode+=9){
  ct[0]=ct[1]=extra=0;
  go({w,z,t,t},0);
  printf("mark %d closed %lld open %lld additional bisections %lld\n",mode,ct[0],ct[1],extra);
  fflush(stdout);assert(!ct[1]);
 }
}
