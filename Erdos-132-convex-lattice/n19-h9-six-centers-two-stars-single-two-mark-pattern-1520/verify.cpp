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

int mode,need;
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

using U=uint32_t;
int masks[20],nmask;
bool centers(Box box,V *v,I &D,I &m){
 auto [d,a,b,c]=box;D=d;
 if(mode==0){
  v[0]={0,0};v[1]={1,0};v[2]=dir(a)*D;
  V w=dir(b);v[4]={1-D*w.x,D*w.y};
  v[3]={sq(D)/2,D*rt(1-sq(D)/4)};
  V z=dir(c);v[5]={1-D*z.x,D*z.y};
  if(c.l>b.r)return false;
  if(!clip(v[5].y)||!clip(v[5].x,-S,S)||!clip(v[4].x,-S,S)||!clip(v[4].y))return false;
 }else if(mode==1){
  I x=d,y=a,t=rt(1-sq(x-y)/4);D=rt(1+x*y);
  v[1]={-x/2,0};v[2]={x/2,0};v[5]={y/2,t};v[0]={-y/2,t};
  v[3]=v[0]+dir(-b)*D;v[4]=v[1]+dir(c)*D;
  return clip(v[3].y,0,t.r)&&clip(v[4].y,0,t.r);
 }else{
  I q=d,r=a,p=q*r;
  D=rt(1+p);
  I t=rt(1-sq(q-r)/4);
  v[0]={-q/2,0};v[1]={q/2,0};
  v[3]={r/2,t};
  v[2]=v[0]+dir(b)*D;
  V w=dir(c);V ray={-D*w.x,D*w.y};
  v[4]={-r/2,t};v[5]=v[1]+ray;
  if(!clip(v[2].y)||!clip(v[4].y)||!clip(v[5].y))return false;
 }
 if(v[4].x.r<v[5].x.l||v[2].x.r<v[3].x.l)return false;
 return true;
}
V hull(V a,V b){return {{min(a.x.l,b.x.l),max(a.x.r,b.x.r)},{min(a.y.l,b.y.l),max(a.y.r,b.y.r)}};}
struct Cover{
  int num=0;
  V boxes[16];
  int limit;
  void add(V t,I m2){
    for(int j=0;j<num;j++){
      V a=hull(boxes[j],t);
      if(norm(a-a).r<m2.l){boxes[j]=a;return;}
    }
    if(norm(t-t).r>=m2.l)num=limit;
    else boxes[num++]=t;
  }
};
void single(V *v,int i,int mask,I m2,I *low,int k,int sign,I y,int depth,Cover &ct){
 if(ct.num>=ct.limit)return;
 V T=v[i]+V{sign*rt(1-sq(y)),y};int n=k;
 for(int r=0;r<12;r++)if(r!=i&&(r<6||((mask>>(r-6))&1))){
  I g=norm(v[r]-T);if(!clip(g,m2.l,S))return;
  low[n++]=g;
 }
 if(need==2){I g=norm(T-v[12]);if(!clip(g,m2.l,S))return;low[n++]=g;}
 if(ranktest(m2,low,n))return;
 if(!depth){ct.add(T,m2);return;}
 L mid=(y.l+y.r)/2;
 single(v,i,mask,m2,low,k,sign,I(y.l,mid),depth-1,ct);
 single(v,i,mask,m2,low,k,sign,I(mid,y.r),depth-1,ct);
}
U test(Box box,U st,int depth){

 I D,m(S/128,S/2);V v[13];if(!centers(box,v,D,m))return 0;I m2=sq(m);
 I low[48],ee[6][12];int n=0;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  int k=10*i+j;
  if(k==2||k==3||k==14||k==15)continue;
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;
  bool mark=(mode<2&&k==1)||(mode!=1&&k==13)||((mode&1)&&k==25)||(mode==2&&k==4);
  if(mark){if(g.r<S)return 0;}else low[n++]=g;
 }
 if(need==2){
   V &Y=v[12];
   if(mode==1){
     if(!junction(v[2],v[4],m,Y))return 0;
     I t=norm(Y-v[3]);if(!clip(t,sq(D).l,sq(D).r))return 0;
   }else{
     Y={0,v[3].y-rt(sq(D)-sq(box[1])/4)};
     if(!clip(Y.y,-S,0))return 0;
   }
   for(int i=0;i<6;i++){
     if(i==3||(i==4&&mode==2))continue;
     I g=norm(Y-v[i]);if(!clip(g,m2.l,S))return 0;
     if(i==2||i==(mode==1?4:5)){if(g.r<S)return 0;}
     else low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return 0;
 int valid=0;
 for(int i=0;i<6;i++){
  V &X=v[6+i];
  if(i==2||i==4){if(!flank(v[i],v[(i+1)%6],v[i==2?0:1],D,m,X))continue;}
  else if(mode>=2&&i==0)X={0,rt(1-sq(box[0])/4)};
  else if(mode==2&&i==3)X={0,v[3].y-rt(1-sq(box[1])/4)};
  else if(mode==1&&i==1)X={0,rt(1-sq(box[0])/4)};
  else if(mode==1&&i==5)X={0,v[5].y-rt(1-sq(box[1])/4)};
  else if(mode==0&&i==0)X={I(1)/2,rt(3)/2};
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
    if(depth>=cap&&__builtin_popcount(mask)<4){
     Cover ct;ct.limit=need==2?6:2;
     for(int i=0;i<6;i++){
      single(v,i,mask,m2,low,k,1,I(-S,S),17,ct);
      single(v,i,mask,m2,low,k,-1,I(-S,S),17,ct);
     }
     if(ct.num<ct.limit)ok=false;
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
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}
int main(){
 for(need=2;need<=3;need++){
 nmask=0;for(int i=0;i<64;i++)if(__builtin_popcount(i)==need)masks[nmask++]=i;
 for(mode=0;mode<3;mode++){
  
  if(mode==0&&need==2)continue;cap=mode==2&&need==2?17:12;
  ct[0]=ct[1]=0;
  I D(S,(1415*S+999)/1000),half(0,S/2);
  I z(S/128,S),ang(0,(708*S+999)/1000);
  if(mode>=1)go({z,z,ang,ang},0,(1u<<nmask)-1);
  else go({D,half,half,half},0,(1u<<nmask)-1);
  printf("mode %d need %d closed %lld open %lld\n",mode,need,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}
}
