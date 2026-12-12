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

int gap;
constexpr int cap=14;
constexpr int dims=4;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
V dir(I s){return {1-2*sq(s),2*s*rt(1-sq(s))};}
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

bool flank(V a,V b,V P,I D,I m,V &X) {
 I f=norm(b-a)/4;if(!clip(f,0,S/4))return false;
 I l=rt(sq(D)-f);
 I t=(sq(D)-1)/(l+rt(1-f));if(!clip(t,m.l,S))return false;
 X=P+(a+b-P*2)*(t/(2*l));return true;
}
bool junction(V U,V T,I m,V &X){
    V d=T-U;
    I d2=norm(d);
    if(!clip(d2,sq(m).l,S))return false;
    I len=rt(d2);if(!clip(len,m.l,S))return false;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return false;
    X=(U+T)*(I(1)/2)+p*rt(1-d2/4);
    return true;
}
long long trials=0;
long long singleTrials;
L startChord;
bool single(V *v,int c,int j,int sign,I m2,I*lows,int n,I d,int dep){
 singleTrials++;
 int n0=n;
 V u=v[j]-v[c];
 V Y=v[j]-u*(sq(d)/2)+rot(u)*(sign*d*rt(1-sq(d)/4));
 for(int i=0;i<12;i++)if(i!=c&&i!=gap+5){
  I g=i==j?sq(d):norm(Y-v[i]);
  if(!clip(g,m2.l,S))return false;
  lows[n++]=g;
 }
 assert(n<=52);
 if(ranktest(m2,lows,n))return false;
 if(!dep){
  startChord=min(startChord,d.l);
  return 4*(d.r-startChord)>=3*root(m2.l);
 }
 L mid=(d.l+d.r)/2;
 return single(v,c,j,sign,m2,lows,n0,{d.l,mid},dep-1)||single(v,c,j,sign,m2,lows,n0,{mid,d.r},dep-1);
}
bool more(V *v,I D,I m,I*lows,int n,I z,int dep){
 int n0=n;trials++;
 I m2=sq(m),r=sq(z)*2;
 v[9]=v[2]*r+rot(v[2])*(2*z*rt(1-sq(z)));
 I x=sq(2*D*z);if(!clip(x,m2.l,S))return false;
 for(int i=0;i<9;i++)if(i!=2&&i!=gap+5){
   I g=i==0?x:norm(v[9]-v[i]);
   if(!clip(g,m2.l,S))return false;
   if(i>=5||g.r<S)lows[n++]=g;
 }
 if(!flank(v[9],v[0],v[2],D,m,v[10]))return false;
 if(!junction(v[4],v[9],m,v[11]))return false;
 for(int i=10;i<=11;i++)for(int j=0;j<i;j++)if(j!=9&&j!=(i==10?0:4)&&j!=gap+5){
   I g=norm(v[i]-v[j]);
   if(!clip(g,m2.l,S))return false;
   lows[n++]=g;
 }
 assert(n<=52);
 if(ranktest(m2,lows,n))return false;
 if(!dep){
   int X[6]={5,6,7,8,11,10};
   int possible=0;
   for(int i=0;i<6;i++){
    int j=i==gap?(i+5)%6:i;
    int c=i==5?9:i;
    startChord=2*S;
    if(single(v,c,X[j],i==gap?1:-1,m2,lows,n,{m.l,S},12))return true;
    if(startChord<=S)possible++;
   }
   return possible>=5;
 }
 L mid=(z.l+z.r)/2;
 return more(v,D,m,lows,n0,{z.l,mid},dep-1)||more(v,D,m,lows,n0,{mid,z.r},dep-1);
}
int test(Box box,int depth){
 auto [D,a,q,c]=box;
 I r=D-1,m(r.l,(r*I(50)/43).r);
 if(!clip(m,S/128,S*316/1000))return 1;
 I m2=sq(m);
 V v[12]{};
 if(!clip(q,m.l,S))return 1;
 V A=dir(a),B,T=dir(c);
 I h=q/(2*D);
 if(!clip(h))return 1;
 B={h,rt(1-sq(h))};
 if(B.y.r<A.y.l||A.x.r<B.x.l)return 1;
 v[1]={q,0}; v[2]=A*D;v[3]=B*D;
 v[4]=v[1]+V{-T.x,T.y}*D;
 I lows[52];int n=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
   if((i==0&&(j==2||j==3))||(i==1&&(j==4||j==3)))continue;
   I g=norm(v[j]-v[i]);
   if(!clip(g,m2.l,S))return 1;
   if(g.r<S)lows[n++]=g;
 }

 if(!flank(v[2],v[3],v[0],D,m,v[7]))return 1;
 if(!flank(v[3],v[4],v[1],D,m,v[8]))return 1;
 if(gap==0&&!junction(v[1],v[2],m,v[6]))return 1;
 if(gap==1&&!flank(v[0],v[1],v[3],D,m,v[5]))return 1;
 for(int i=5;i<10;i++)for(int j=0;j<i;j++){
  if(i==9||i==gap+5||j==gap+5)continue;
  if(j==i-5||j==(i-4)%5)continue;
  I g=norm(v[j]-v[i]);
  if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 assert(n<=32);

 if(ranktest(m2,lows,n))return 2;
 if(depth>=7&&!more(v,D,m,lows,n,{S/512,S/2},depth+1))return 3;
 return 0;
}
long long ct[4];
void go(Box box,int depth){
 int t=test(box,depth);if(t||depth>=cap){ct[t]++;return;}
 for(int i=0;i<(1<<dims);i++){
  Box c=box;
  for(int j=0;j<dims;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
int main(){
 long long total=0;
 for(gap=0;gap<=1;gap++) {
  I s(0,S*708/1000);
  Box box{I(S,S*1316/1000),s,I(S/128,S),s};
  for(auto &c:ct)c=0;
  singleTrials=trials=0;go(box,0);
  printf("gap %d bounds %lld rank %lld extension %lld open %lld trials %lld singles %lld\n",gap,ct[1],ct[2],ct[3],ct[0],trials,singleTrials);
  total+=ct[1]+ct[2]+ct[3];
  assert(ct[0]==0);
 }
 printf("total leaves %lld\n",total);
}
