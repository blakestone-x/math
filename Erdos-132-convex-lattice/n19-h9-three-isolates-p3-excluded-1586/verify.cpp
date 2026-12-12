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

// Link with A=2,A'=3,B=7,B'=0, F=P2-P0 a unit vector.
V direction23(V F,I t){
 return F*(-t)+rot(F)*rt(1-sq(t));
}
void signcheck(){
 for(int a:{45,23}){
  I x=I(a)/61,y=I(68-a)/61,t=(x-y)/2;
  V F={1,0};I want=1+x*y;
  for(int side:{1,-1}){
   V E=direction23(F,t*side);
   I d03=norm(F+E*x),d27=norm(E*y-F);
   for(I d:{d03,d27})assert((d.l<=want.r&&d.r>=want.l)==(side==1));
  }
 }
}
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


const char *data0[][3]={
 {"0304151627","0205141726","074567"},
 {"0304151627","0205141737","074567"},
 {"0304151627","0205142637","074567"},
 {"0304151627","0205172637","074567"},
 {"0304151627","0214172637","074567"},
 {"0304151627","0514172637","074567"},
 {"0304151627","0205141726","122345"},
 {"0304151627","0205142637","122345"},
 {"0304151627","0205172637","122345"},
};
int row;
int level[16][16];
void init(int t){
 for(auto&r:level)for(auto&x:r)x=0;
 for(int k=0;k<3;k++){
   const char*c=data0[t][k];
   for(int j=0;c[2*j];j++){
    int a=c[2*j]-'0',b=c[2*j+1]-'0';
    if(k<2)level[a][b]=level[b][a]=2-k;
    else for(int v:{a,b})level[v][9+j]=level[9+j][v]=1;
   }
 }
}
int test(Box box){
 auto [r,s,t,u]=box;
 I p=mode>=3?sq(r):r*s;if(3*p.l>S)return 0;
 I D2=1+p,D=rt(D2),m2(S/16384,S/10);m2.l=max(m2.l,sq(p/(rt(D2-I(1)/4)+rt(I(3)/4))).l);if(m2.r<m2.l)return 0;
 V v[14];bool have[14]={};I low[100];int n=0;
 auto push=[&](int i,V P){
  assert(!have[i]);
  if(mode<=2&&i<9&&i>1&&(!clip(P.y,0,D.r)||!clip(P.x,-D.r,D.r)))return false;
  for(int j=0;j<14;j++)if(have[j]){
    I g=norm(P-v[j]);
    if(!level[i][j]){if(!clip(g,m2.l,S))return false;low[n++]=g;}
    else if(level[i][j]==1){if(!clip(g,S,S))return false;}
    else if(!clip(g,D2.l,D2.r))return false;
    if(i<9&&j<9)for(int k=j+1;k<9;k++)if(have[k]){
      V a=v[k]-v[j],b=P-v[j];
      I det=a.x*b.y-a.y*b.x;
      if((j<i&&i<k)?det.l>=0:det.r<=0)return false;
    }
  }
  v[i]=P;have[i]=true;return true;
 };
 auto build=[&](int i,int A,int B){
  if(i<9){if((i-A+9)%9<(B-A+9)%9)swap(A,B);}
  else if((B-A+9)%9>4)swap(A,B);
  assert(have[A]&&have[B]&&level[i][A]&&level[i][B]);
  V L=v[B]-v[A];I l2=norm(L);
  if(!level[A][B]){if(!clip(l2,m2.l,S))return false;}
  else l2=level[A][B]==2?D2:I(1);
  I l=rt(l2);V e=L*(I(1)/l);if(!clip(e.x,-S,S)||!clip(e.y,-S,S))return false;
  I h=(l2+(level[i][A]-level[i][B])*p)/(2*l);
  if(level[i][A]==level[i][B])h=l/2;
  I u=(level[i][A]==2?D2:I(1))-sq(h);if(u.r<0)return false;
  return push(i,v[A]+e*h+rot(e)*rt(u));
 };

 auto turn=[&](V W,I a){return W*(1-2*sq(a))+rot(W)*(2*a*rt(1-sq(a)));};
 auto junction=[&](int a,int b,V E,I x){
  for(int j=9;j<12;j++)if(level[j][a]&&level[j][b]){
   return push(j,(v[a]+v[b])*(I(1)/2)+rot(E)*rt(1-sq(x)/4));
  }
  assert(false);return false;
 };
 bool right=row<6;
 if(mode>=3){
  I z[2]={s,t},x[2],y[2];V E[2];
  for(int i=0;i<2;i++){
    I f=rt(p+sq(z[i])); x[i]=f+z[i];y[i]=f-z[i];
    if(!clip(x[i],S/128,S)||!clip(y[i],S/128,S))return 0;
    if(z[i].l>=0)y[i]=p/x[i];else if(z[i].r<=0)x[i]=p/y[i];
    if(!clip(x[i],S/128,S)||!clip(y[i],S/128,S))return 0;
    if(right?2*y[i].r<x[i].l:2*x[i].r<y[i].l)return 0;
    low[n++]=sq(x[i]);low[n++]=sq(y[i]);
    E[i]={rt(1-sq(z[i]))/D,(i==0?-1:1)*f/D};
  }
  if(mode==5){
   if(!push(1,{0,0})||!push(5,{0,D})||!push(0,E[0]*(-x[0]))||!push(4,v[5]+E[0]*y[0]))return 0;
   if(!push(6,turn(v[5],u)))return 0;
   E[1]=turn(E[1],u);
   if(!push(2,E[1]*x[1])||!push(7,v[6]-E[1]*y[1]))return 0;
   low[n++]=4*D2*sq(u);
   if(!junction(4,5,E[0]*(-1),y[0])||!junction(6,7,E[1]*(-1),y[1]))return 0;
   if(ranktest(m2,low,n)||!build(3,0,7)||!build(9,7,0))return 0;
  }else{
   if(!push(2,{0,0})||!push(7,{0,D})||!push(1,E[0]*(-x[0]))||!push(6,v[7]+E[0]*y[0])||!push(3,E[1]*x[1])||!push(0,v[7]-E[1]*y[1]))return 0;
   if(!build(mode==3?5:4,0,1))return 0;
   for(int i=0;i<2;i++){
    if(right){if(!junction(6+i,(7+i)%8,E[i]*(-1),y[i]))return 0;}
    else if(!junction(1+i,2+i,E[i],x[i]))return 0;
   }
  }
 }else{
  I a=(r+s)/2,b=(r-s)/2,h=rt(1-sq(b));
  if(2*s.r<r.l)return 0;
  if(!push(0,{0,0})||!push(1,{r,0})||!push(4,{a,h})||!push(5,{b,h}))return 0;
  if(!junction(4,5,{-1,0},s))return 0;
  V F=turn({1,0},mode?u:t);if(!push(2,F))return 0;
  I l2=sq(1-r)+4*r*sq(mode?u:t);
  if(!clip(l2,m2.l,S))return 0;low[n++]=l2;
  I l=rt(l2);V U=(v[2]-v[1])*(I(1)/l);if(!clip(U.x,-S,S)||!clip(U.y,-S,S))return 0;
  if(mode==0){
   I k=p/l;if(!clip(k,S/128,S))return 0;low[n++]=sq(k);
   if(right?2*k.r<l.l:2*l.r<k.l)return 0;
   V T=(v[1]+v[2])*(I(1)/2)+rot(U)*rt(1-sq(l-k)/4);
   if(!push(6,T+U*(k/2))||!push(7,T-U*(k/2)))return 0;
   if(right){if(!junction(6,7,U*(-1),k)||!build(9,7,0))return 0;}
   else if(!junction(1,2,U,l))return 0;
  }else{
   I f=rt(p+sq(t)),x=f+t,y=f-t;
   if(!clip(x,S/128,S)||!clip(y,S/128,S))return 0;
   if(t.l>=0)y=p/x;else if(t.r<=0)x=p/y;
   if(!clip(x,S/128,S)||!clip(y,S/128,S))return 0;
   if(right?2*y.r<x.l:2*x.r<y.l)return 0;low[n++]=sq(x);low[n++]=sq(y);
   V E=direction23(F,t);
   if(!push(3,v[2]+E*x)||!push(7,v[0]+E*y))return 0;
   if(right){if(!junction(7,0,E*(-1),y))return 0;}
   else if(!junction(2,3,E,x))return 0;
   if(ranktest(m2,low,n))return 0;
   if(mode==2){
    if(!build(6,1,2))return 0;
    if(right){if(!build(11,6,7))return 0;}
    else if(!junction(1,2,U,l))return 0;
   }
  }
 }
 return ranktest(m2,low,n)?0:1;
}
long long ct[2];
void go(Box box,int depth){
 if(!test(box)){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 int dim=mode==1||mode==2||mode==5?4:3;
 for(int i=0;i<(1<<dim);i++){
  Box c=box;
  for(int j=0;j<dim;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }go(c,depth+1);
 }
}

int main(){
 signcheck();
 int which[]={0,1,2,3,4,5,0,2,3};
 cap=15;I q(S/128,S),z(-S/2,S/2),t(0,S/2),u(0,3*S/4);
 for(row=0;row<9;row++){
  mode=which[row];init(row);ct[0]=ct[1]=0;
  if(mode>=3)go({I(S/128,578*S/1000),z,z,t},0);
  else go({q,q,mode==0?u:z,u},0);
  printf("row %d closed %lld open %lld\n",row,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}