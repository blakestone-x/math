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
constexpr int cap=18;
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

bool apex(V A,V B,I D,int sign,V &P){
 V d=B-A;I dd=norm(d);
 if(!clip(dd,S/16384,S))return false;
 I len=rt(dd);
 V u=d*(I(1)/len);
 if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
 I h=(sq(D)+dd-1)/(2*len);if(!clip(h,0,D.r))return false;
 I f=sq(D)-sq(h);if(f.r<0)return false;
 P=A+u*h+rot(u)*(sign*rt(f));
 return true;
}

using U=uint32_t;
int masks[20],nmask;

bool centers(Box box,V *v){
 auto [D,a,b,w]=box;
 v[2]={D,0};v[3]=dir(a)*D;
 if(mode<2){
  v[5]=v[2]-dir(-b)*D;
 }else{
  I x=2*D*a;if(!clip(x,S/128,S))return false;
  V u={-a,rt(1-sq(a))};
  I h=x/2+(sq(D)-1)/(2*x);if(!clip(h,0,D.r))return false;
  v[5]=v[2]+u*h+rot(u)*rt(sq(D)-sq(h));
 }
 if(!clip(v[5].x)||!clip(v[5].y))return false;
 if(mode==0||mode==5){
  if(mode==0){
   I d2=norm(v[5]-v[3]);if(!clip(d2,S/16384,S))return false;
   V u=(v[5]-v[3])*(I(1)/rt(d2));
   if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
   v[1]=(v[5]+v[3])*(I(1)/2)+rot(u)*rt(1-d2/4);
  }else v[1]=(v[5]+v[3])*(I(1)/2)+rot(v[5]-v[3])*(rt(3)/2);
  if(!clip(v[1].x)||!clip(v[1].y,-S,0))return false;
  if(mode==0){
   if(!apex(v[1],v[0],D,-1,v[4]))return false;
  }else{
   I h=2*b-1;v[4]=v[1]+V{h,rt(1-sq(h))}*D;
  }
 }else{
   I h=D/2+b/2;
   if(!clip(h))return false;
   v[4]={h,rt(1-sq(h))};
   if(!apex(v[4],v[mode==3?5:3],D,mode==3?1:-1,v[1]))return false;
 }
 if(!clip(v[1].x)||!clip(v[1].y,-S,0)||!clip(v[4].x)||!clip(v[4].y))return false;
 return true;
}
U test(Box box,U st){
 I D=box[0],m(S/13,S/2);if(!clip(m,D.l-S,((D-1)*50/43).r))return 0;I m2=sq(m);
 V v[12];if(!centers(box,v))return 0;
 I low[48],ee[6][12];int n=0;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  int k=10*i+j;
  if(k==2||k==3||k==14||k==25)continue;
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;
  bool mark=(mode==0&&(k==4||k==13||k==15))||(mode==2&&(k==4||k==13||k==35))||(mode==3&&(k==4||k==15||k==35))||(mode==5&&(k==13||k==15||k==35));
  if(mark){if(g.r<S)return 0;}else low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 int valid=0;
 for(int i=0;i<6;i++){
  V &X=v[6+i];
  if(i==2||i==5){if(!flank(v[i],v[(i+1)%6],v[i==2?0:2],D,m,X))continue;}
  else if(!junction(v[i],v[(i+1)%6],m,X))continue;
  bool ok=true;
  for(int j=0;j<6;j++)if(j!=i&&j!=(i+1)%6){
    auto &g=ee[i][j];g=norm(X-v[j]);if(!clip(g,m2.l,S)){ok=false;break;}
  }
  if(!ok)continue;
  for(int j=0;j<i;j++)if(valid>>j&1)ee[i][6+j]=norm(X-v[6+j]);
  valid|=1<<i;
 }
 U out=0;
 while(st){
  int id=__builtin_ctz(st);st&=st-1;
  int mask=masks[id];if(mask&~valid)continue;
  int k=n;bool ok=true;
  for(int i=0;i<6&&ok;i++)if(mask>>i&1){
   for(int j=0;j<6;j++)if(j!=i&&j!=(i+1)%6)low[k++]=ee[i][j];
   for(int j=0;j<i;j++)if(mask>>j&1){
    I g=ee[i][6+j];if(!clip(g,m2.l,S)){ok=false;break;}
    low[k++]=g;
   }
  }
  if(ok&&!ranktest(m2,low,k))out|=1u<<id;
 }
 return out;
}
long long ct[2];
void go(Box box,int depth,U st){
 st=test(box,st);
 if(!st){ct[0]++;return;}
 if(depth>=cap){
   ct[1]++;
   return;
 }
 for(int i=0;i<8;i++){
  Box c=box;
  for(int j=0;j<3;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}
int main(){
 for(int i=0;i<64;i++)if(__builtin_popcount(i)==3)masks[nmask++]=i;
 assert(nmask==20);
 for(mode=0;mode<6;mode++){
  if(mode==1||mode==4)continue;
  ct[0]=ct[1]=0;
  I d(S/512,S/2);
  go({I(S*106/100,(S*6+4)/5),d,I(0,mode<2?S/2:S),I(0)},0,(1u<<nmask)-1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);
 }
}
