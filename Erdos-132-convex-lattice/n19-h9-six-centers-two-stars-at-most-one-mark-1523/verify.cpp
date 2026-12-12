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

using U=uint64_t;
int masks[50],nmask;
constexpr U group[3]={(1ul<<20)-1,((1ul<<15)-1)<<20,((1ul<<15)-1)<<35};
bool centers(Box box,V *v,I &D,I &m){
 auto [d,a,b,c]=box;
 D=d;I r=a;
 v[1]={0,0};v[3]={1,0};v[4]=dir(c)*D;
 V w,n;I f;
 if(mode==3){
   w=dir(-b);v[2]=w*r;
   f=sq(1-r)+4*r*sq(b);if(!clip(f,S/4,S))return false;
   n=(v[3]-v[2])*(I(1)/rt(f));if(!clip(n.x,0,S)||!clip(n.y,0,S))return false;
 }else{
   n=dir(b);v[2]=v[3]-n*a;
   f=sq(a);
   I g=sq(1-a)+4*a*sq(b);if(!clip(g,S/4,S))return false;
   r=rt(g);
   w=v[2]*(I(1)/r);if(!clip(w.x,0,S)||!clip(w.y,-S,0))return false;
 }
 v[0]=(v[2]+v[3])*(I(1)/2)+rot(n)*rt(sq(D)-f/4);
 I h=r/2+(sq(D)-1)/(2*r);if(!clip(h,0,D.r))return false;
 v[5]=w*h+rot(w)*rt(sq(D)-sq(h));
 if(!clip(v[0].y)||!clip(v[0].x,-S,S)||v[5].y.r<0||v[4].x.r<v[5].x.l)return false;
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
 if(__builtin_popcount(mask)==2){I g=norm(T-v[12]);if(!clip(g,m2.l,S))return;low[n++]=g;}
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
  bool mark=k==13||k==25;
  if(mark){if(g.r<S)return 0;}else low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 int valid=0;
 for(int i=0;i<6;i++){
  V &X=v[6+i];
  if(i==2||i==4){if(!flank(v[i],v[(i+1)%6],v[i==2?0:1],D,m,X))continue;}
  else if(mode==3&&i==1)X=v[2]*(I(1)/2)+rot(dir(-box[2]))*rt(1-sq(box[1])/4);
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
 for(int jgroup=0;jgroup<3;jgroup++){
 U rem=st&group[jgroup];if(!rem)continue;
 int z=n;
 if(jgroup){
   V &Y=v[12];int alt=jgroup-1;
   if(!junction(v[2],v[4+alt],m,Y))continue;
   bool validY=true;
   for(int i=0;i<6;i++){
     I g=norm(Y-v[i]);
     if(i==3||(i==4&&alt)){
       if(!clip(g,sq(D).l,sq(D).r))validY=false;
     }else{
       if(!clip(g,m2.l,S)){validY=false;break;}
       if(i==2||i==4+alt){if(g.r<S)validY=false;}
       else low[z++]=g;
     }
   }
   if(!validY||ranktest(m2,low,z))continue;
 }
 while(rem){
  int id=__builtin_ctzll(rem);rem&=rem-1;
  int mask=masks[id];if(mask&~valid)continue;
  int k=z;bool ok=true;
  for(int i=0;i<6&&ok;i++)if(mask>>i&1){
   for(int j=0;j<6;j++)if(j!=i&&j!=(i+1)%6)low[k++]=ee[i][j];
   for(int j=0;j<i;j++)if(mask>>j&1){
    I g=ee[i][6+j];if(!clip(g,m2.l,S)){ok=false;break;}
    low[k++]=g;
   }
  }
  if(ok&&!ranktest(m2,low,k)){
    if(depth>=cap){
     Cover ct;ct.limit=jgroup?6:2;
     for(int i=0;i<6;i++){
      single(v,i,mask,m2,low,k,1,I(-S,S),17,ct);
      single(v,i,mask,m2,low,k,-1,I(-S,S),17,ct);
     }
     if(ct.num<ct.limit)ok=false;
    }
    if(ok)out|=U(1)<<id;
   }
 }
 }
 return out;
}
long long ct[2];
void go(Box box,int depth,U st){
 st=test(box,st,depth);
 if(!st){ct[0]++;return;}
 if(depth>=cap){
   if(ct[1]++<3)printf("open %.7f %.7f %.7f %.7f %llx\n",box[0].l*1./S,box[1].l*1./S,box[2].l*1./S,box[3].l*1./S,(unsigned long long)st);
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
 for(int need:{3,2,2})for(int i=0;i<64;i++)if(__builtin_popcount(i)==need)masks[nmask++]=i;
 assert(nmask==50);
 for(mode=3;mode<=4;mode++){
  cap=16;
  ct[0]=ct[1]=0;
  I D(S,(1415*S+999)/1000),half(0,S/2);
  I z(S/128,S),ang(0,(708*S+999)/1000);
  go({D,I(z.l,mode==3?S:S/2),ang,half},0,(U(1)<<nmask)-1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);
 }
 assert(!ct[1]);
}
