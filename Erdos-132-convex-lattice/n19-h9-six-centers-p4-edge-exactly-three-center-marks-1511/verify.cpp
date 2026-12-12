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

using Box=array<I,2>;

int mode,extra;
int cap;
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
bool equalD(V A,V B,I D,int sign,V &P){
 V d=B-A;I dd=norm(d);
 if(!clip(dd,S/16384,S))return false;
 V u=d*(I(1)/rt(dd));
 if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
 P=(A+B)*(I(1)/2)+rot(u)*(sign*rt(sq(D)-dd/4));return true;
}
bool reflect(V &P,I D,V Q,I a){
 I f=sq(D-1)+4*D*sq(a);
 if(!clip(f,S/16384,S))return false;
 I x=rt(f),r=(sq(D)-1)/x;if(!clip(r,S/128,S))return false;
 V u={D-1+2*sq(a),-Q.y};
 P=u*(r/x);return true;
}
bool centers(Box box,V *v){
 auto [D,a]=box;
 I d=mode==1?I(1)/2:D/2;
 I b=d*rt(1-sq(a))-a*rt(1-sq(d));
 if(!clip(b,0,d.r))return false;
 V X=dir(-a),Y=dir(b),Z={D,0};
 if(mode==1){
   v[4]=Z;v[3]=X;v[5]=Y;
   if(!reflect(v[0],D,X,a))return false;
   if(!equalD(v[0],v[5],D,-1,v[2]))return false;
   if(!clip(v[2].x)||!clip(v[2].y,-S,0))return false;
 }else{
   v[1]=Z;v[0]=X;v[2]=Y;
   if(!reflect(v[3],D,X,a))return false;
   if(mode==0){
    if(!reflect(v[5],D,Y,b))return false;
   }else if(!apex(v[2],v[3],D,1,v[5]))return false;
   if(!clip(v[5].x)||!clip(v[5].y,-S,0))return false;
 }
 return true;
}
bool single(V *v,int i,int mask,I m2,I *low,int k,int sign,I y,int depth){
 V T=v[i]+V{sign*rt(1-sq(y)),y};int n=k;
 for(int r=0;r<12;r++)if(r!=i&&(r<6||((mask>>(r-6))&1))){
  I g=norm(v[r]-T);if(!clip(g,m2.l,S))return false;
  low[n++]=g;
 }
 if(ranktest(m2,low,n))return false;
 if(!depth)return true;
 L mid=(y.l+y.r)/2;
 return single(v,i,mask,m2,low,k,sign,I(y.l,mid),depth-1)||single(v,i,mask,m2,low,k,sign,I(mid,y.r),depth-1);
}
U test(Box box,U st,int depth){
 I D=box[0],m(S/128,S/2),m2=sq(m);
 V v[12];if(!centers(box,v))return 0;
 I low[48],ee[6][12];int n=0;
 if(extra){
 V Y;
 if(extra==1)Y=(v[0]+v[4])*(I(1)/2)-rot(v[4]-v[0])*(rt(3)/2);
 else if(!equalD(v[3],v[4],D,1,Y))return 0;
 for(int i=0;i<6;i++){
  I g=norm(Y-v[i]);
  if((extra==1&&i==5)||(extra==2&&(i==3||i==4))){
    I d=sq(D);if(!clip(g,d.l,d.r))return 0;
  }else if((extra==1&&(i==0||i==4))||(extra==2&&i==2)){
    if(!clip(g,S,S))return 0;
  }else{if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 }
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  int k=10*i+j;
  if(k==2||k==3||k==14||k==25)continue;
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;
  if(g.r<S||j==i+1||k==5)low[n++]=g;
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
  if(ok&&!ranktest(m2,low,k)){
    if(depth>=cap-(extra?3:2)){
     for(int i=0;i<6;i++)if(!(mask>>i&1)&&!(mask>>((i+5)%6)&1)){
      if(!single(v,i,mask,m2,low,k,1,I(-S,S),17)&&!single(v,i,mask,m2,low,k,-1,I(-S,S),17)){ok=false;break;}
     }
    }
    if(ok)out|=1u<<id;
   }
 }
 return out;
}
long long ct[2];
void go(Box box,int depth,U st){
 st=test(box,st,depth);
 if(!st){ct[0]++;return;}
 if(depth>=cap){
   ct[1]++;
   return;
 }
 for(int i=0;i<4;i++){
  Box c=box;
  for(int j=0;j<2;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}
int main(){
 for(extra=0;extra<=2;extra++){
  int need=extra?1:2;
  nmask=0;
  for(int i=0;i<64;i++)if(__builtin_popcount(i)==need)masks[nmask++]=i;
  assert(nmask==(extra?6:15));
  cap=extra?18:23;
  for(mode=0;mode<3;mode++){
   if(extra&&mode!=1)continue;
   ct[0]=ct[1]=0;
   I d(0,(mode!=1)?(3*S+4)/5:S/2);
   go({I(S,(S*6+4)/5),d},0,(1u<<nmask)-1);
   printf("extra %d mode %d closed %lld open %lld\n",extra,mode,ct[0],ct[1]);fflush(stdout);
   assert(ct[1]==0);
  }
 }
}
