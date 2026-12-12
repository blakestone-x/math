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

using Box=array<I,3>;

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
 {"030414152627","0205131625283738","0756"},
 {"030414152728","0205131617252638","0857"},
 {"030414152728","0205131617252638","2357"},
 {"030415162627","0205141725283738","0745"},
 {"0304151627","0205141726283738","0745"},
 {"0304151627","0205141726283738","0767"},
 {"0304151627","0205141726283738","1245"},
 {"0304151628","0205141718262738","0845"},
 {"0304151628","0205141718262738","0868"},
 {"0304161728","0205061415182738","0846"},
 {"0304161728","0205061415182738","0878"},
 {"04051516262738","0306141725283748","0878"},
 {"0405162737","0306151726384748","0112"},
 {"0405162738","0306151726283748","0108"},
};
int which[]={0,1,2,3,4,4,4,5,5,9,9,11,12,13};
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
 auto [r,s,t]=box;
 I p=mode>=12?sq(r):r*s;if(3*p.l>S)return 0;
 I D2=1+p,D=rt(D2),m2(S/16384,S/10);m2.l=max(m2.l,sq(p/(rt(D2-I(1)/4)+rt(I(3)/4))).l);if(m2.r<m2.l)return 0;
 V v[14];bool have[14]={};I low[100];int n=0;
 auto push=[&](int i,V P){
  assert(!have[i]);
  if(mode<12&&i<9&&i>1&&(!clip(P.y,0,D.r)||!clip(P.x,-D.r,D.r)))return false;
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
 if(mode>=12){
  I z[2]={s,t},x[2],y[2];V E[2];
  for(int i=0;i<2;i++){
    I f=rt(p+sq(z[i])); x[i]=f+z[i];y[i]=f-z[i];
    if(!clip(x[i],S/128,S)||!clip(y[i],S/128,S))return 0;
    if(z[i].l>=0)y[i]=p/x[i];else if(z[i].r<=0)x[i]=p/y[i];
    if(!clip(x[i],S/128,S)||!clip(y[i],S/128,S))return 0;
    low[n++]=sq(x[i]);low[n++]=sq(y[i]);
    E[i]={rt(1-sq(z[i]))/D,(i==0?-1:1)*f/D};
  }
  if(!push(1,{0,0})||!push(6,{0,D})||!push(0,E[0]*(-x[0]))||!push(5,v[6]+E[0]*y[0])||!push(2,E[1]*x[1])||!push(7,v[6]-E[1]*y[1]))return 0;
  if(ranktest(m2,low,n))return 0;
  if(!push(9,(v[0]+v[1])*(I(1)/2)+rot(E[0])*rt(1-sq(x[0])/4)))return 0;
  if(mode==12&&!push(10,(v[1]+v[2])*(I(1)/2)+rot(E[1])*rt(1-sq(x[1])/4)))return 0;
  if(ranktest(m2,low,n))return 0;
  if(!build(3,0,7))return 0;
  if(mode==12){
    if(!build(4,0,7)||!build(8,3,4))return 0;
  }else if(!build(8,2,3)||!build(4,0,8)||!build(10,8,0))return 0;
  return ranktest(m2,low,n)?0:1;
 }
 I a=(r+s)/2,b=(r-s)/2,h=rt(1-sq(b)); V A={a,h},B={b,h};
 low[n++]=sq(s);
 if(!push(0,{0,0})||!push(1,{r,0}))return 0;
 if(mode<3){
   if(!push(3,A)||!push(5,B)||!push(4,{r/2,rt(D2-sq(r)/4)}))return 0;
 }else if(mode<9){
   if(!push(4,A)||!push(5,B))return 0;
 }else{
   if(!push(4,A)||!push(6,B)||!push(5,{r/2,rt((mode==9?I(1):D2)-sq(r)/4)}))return 0;
 }
 if(mode<=3||mode==6||mode==7||mode==8){
   if(!push(2,v[5]*(I(1)/2)-rot(v[5])*rt(I(3)/4)))return 0;
 }
 if(mode>=6&&mode<=9){
  if(!push(3,A*(1-2*sq(t))-rot(A)*(2*t*rt(1-sq(t)))))return 0;
 }
 if(mode==4||mode==5){
  if(!push(2,{1-2*sq(t),2*t*rt(1-sq(t))}))return 0;
 }
 if(ranktest(m2,low,n))return 0;
 if(mode==4||mode==5){
  I l2=sq(1-r)+4*r*sq(t);if(!clip(l2,m2.l,S))return 0;
  I l=rt(l2),y=p/l;if(!clip(y,S/128,S))return 0;
  low[n++]=l2;low[n++]=sq(y);
  V E=(v[2]-v[1])*(I(1)/l);if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return 0;
  V T=(v[1]+v[2])*(I(1)/2)+rot(E)*rt(1-sq(l-y)/4);
  if(!push(6,T+E*(y/2))||!push(mode==4?7:8,T-E*(y/2)))return 0;
  if(mode==5&&!push(7,(v[1]+v[2])*(I(1)/2)+rot(E)*rt(1-l2/4)))return 0;
  if(!build(3,0,mode==4?7:8))return 0;
  if(mode==4&&!build(8,2,3))return 0;
 }else if(mode<9){
  if(!build(6,1,2))return 0;
  if(mode==0||mode==6){if(!build(7,2,3))return 0;}
  else if(!build(7,1,2))return 0;
  if(mode==3){if(!build(3,0,7))return 0;}
  if(!build(8,2,3))return 0;
 }else if(mode==9){
   if(!build(8,1,3)||!build(2,0,8)||!build(7,1,2))return 0;
 }else{
   V L=v[6]-v[1];
   if(!push(2,v[1]+L*(sq(r)/(2*D2))-rot(L)*(r*v[5].y/D2)))return 0;
   I ell=rt(sq(s)/4+sq(v[5].y-h));
   if(!clip(ell,S/128,S))return 0;
   L=v[6]-v[2];
   if(!push(7,v[2]+L*(1-sq(ell)/(2*D2))+rot(L)*(ell*rt(D2-sq(ell)/4)/D2)))return 0;
   if(!build(3,0,7)||!build(8,2,4))return 0;
 }
 if(ranktest(m2,low,n))return 0;
 for(int j=0;j<2;j++){
  if(!build(9+j,data0[row][2][2*j]-'0',data0[row][2][2*j+1]-'0'))return 0;
  if(ranktest(m2,low,n))return 0;
 }
 return 1;
}
long long ct[2];
void go(Box box,int depth){
 if(!test(box)){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 int dim=(mode>=4&&mode<=9)||mode>=12?3:2;
 for(int i=0;i<(1<<dim);i++){
  Box c=box;
  for(int j=0;j<dim;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }go(c,depth+1);
 }
}
int main(){
 cap=13;I q(S/128,S);
 for(row=0;row<14;row++){
  mode=which[row];init(row);ct[0]=ct[1]=0;if(mode>=12)go({I(S/128,578*S/1000),I(-S/2,S/2),I(-S/2,S/2)},0);else go({q,q,I(0,mode<6?3*S/4:S/2)},0);
  printf("mode %d closed %lld open %lld\n",row,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}
