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
constexpr int cap=15;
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
int masks[2],nmask;
bool centers(Box box,V *v,I &D,I &m){
 auto [q,r,a,b]=box;
 if(mode==0){
  I p=q*r;if(!clip(p,0,(11*S+24)/25))return false;
  D=rt(1+p);
  I t=rt(1-sq(q-r)/4);
  v[0]={-q/2,0};v[1]={q/2,0};v[3]={r/2,t};v[4]={-r/2,t};
  v[2]=v[0]+dir(a)*D;
  v[5]=v[0]+(v[2]-v[0])*(2*sq(b))+rot(v[2]-v[0])*(2*b*rt(1-sq(b)));
  if(!clip(v[2].y)||!clip(v[5].y)||v[2].x.r<v[3].x.l)return false;
 }else{
  D=q;I s=r;
  v[0]={0,0};v[3]={D,0};v[2]=dir(-s)*D;
  I x=2*D*s;if(!clip(x,S/128,S))return false;
  V u={s,rt(1-sq(s))};
  I h=x/2+(sq(D)-1)/(2*x);if(!clip(h,0,D.r))return false;
  I j=(sq(D)-1)/(2*x)-x/2;if(!clip(j,-S,S))return false;
  v[5]=v[3]+u*j+rot(u)*rt(1-sq(j));
  if(!clip(v[5].x)||!clip(v[5].y))return false;
  V w=dir(a),t=w*(1-D+2*D*sq(b))-rot(w)*(2*D*b*rt(1-sq(b)));
  if(!clip(t.x)||!clip(t.y,-S,0))return false;
  if(mode==1){v[4]=w;v[1]=t;}
  else {v[4]=v[3]-t;v[1]=v[3]-w;}
 }
 I p=sq(D)-1;I lower=p/(rt(sq(D)-I(1)/4)+rt(3)/2);
 return clip(m,lower.l,S/2);
}
U test(Box box,U st){
 I D,m(S/128,S/2);V v[12];if(!centers(box,v,D,m))return 0;I m2=sq(m);
 I low[48],ee[6][12];int n=0;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  int k=10*i+j;
  if(k==2||k==3||k==14||k==25)continue;
  I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;
  bool mark=(mode==0&&(k==4||k==13))||(mode==1&&(k==4||k==35))||(mode==2&&(k==13||k==35));
  if(mark){if(g.r<S)return 0;}else low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 int valid=0;
 for(int i=0;i<6;i++){
  V &X=v[6+i];
  if(i==2||i==5)continue;
  else if(mode==0&&i==0)X={0,rt(1-sq(box[0])/4)};
  else if(mode==0&&i==3)X={0,v[3].y-rt(1-sq(box[1])/4)};
  else if(mode>0&&(i==0||i==3)){
    bool w=(i==0)==(mode==1);
    I z=box[w?3:2];
    I d2=sq(D-1)+4*D*sq(z);
    if(!clip(d2,m2.l,S))continue;
    V u;
    if(z.l>0){
     I h=(D-1)/(2*z),f=rt(1-sq(z)),len=rt(sq(h)+D);
     if(w){V e=dir(box[2]);u=(e*(D*z-h)-rot(e)*(D*f))*(I(1)/len);}
     else u={-(z+h)/len,f/len};
     if(mode==2)u=u*I(-1);
    }else u=(v[i+1]-v[i])*(I(1)/rt(d2));
    if(!clip(u.x,-S,S)||!clip(u.y,-S,S))continue;
    X=(v[i]+v[i+1])*(I(1)/2)+rot(u)*rt(1-d2/4);
  }else if(!junction(v[i],v[(i+1)%6],m,X))continue;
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
 masks[0]=11;masks[1]=25;nmask=2;
 for(mode=0;mode<3;mode++){
  ct[0]=ct[1]=0;
  I D(S,(6*S+4)/5),d(S/128,S),ang(0,(708*S+999)/1000),half(0,S/2);
  U st=(1u<<nmask)-1;
  if(mode==0)go({d,d,ang,half},0,st);
  else go({D,I(S/512,S/2),half,half},0,st);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);assert(ct[1]==0);
 }
}
