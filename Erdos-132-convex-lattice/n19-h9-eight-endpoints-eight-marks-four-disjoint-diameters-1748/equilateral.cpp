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


#include <string>
#include <array>
long long leaves,opens;
int mode,cls[8][8];
string Gs[]={"030405151627","0304051627","030414152627","0304151627","0304152627"};
string Ms[]={"020614172637","020615172637","020513162537","020514172637","020514162537"};
vector<pair<int,int>> masks[]={{{2,7},{1,6},{6,1},{7,2}},{{2,7},{1,6},{0,5}},{{2,7},{1,5},{7,2},{5,1}},{{2,7},{7,2},{0,4},{4,0}},{{7,2},{0,4},{4,0}}};
bool bad(I*v,int n){
 for(int i=0;i<n;i++)if(!clip(v[i],T,S))return true;
 return ranktest(I(T,S),v,n);
}
bool test(I p,I x,I z,int d){
 V P[8];P[0]={};P[2]={1,0};I t=rt(3)*half;
 I y=mode==3?z:rt(1+p-sq(x-half))-t;
 if(!clip(y))return false;
 P[1]={x,y};
 if(mode<2)P[6]={half,-t};
 if(mode==2||mode==4)P[5]={half,-t};
 I low[64]={norm(P[1]),norm(P[1]-P[2])};
 int n=2;
 if(bad(low,n))return false;
 auto place=[&](int i,int j,int k){
    assert(cls[i][k]&&cls[j][k]);V U=P[i],W=P[j];I f2=norm(W-U);
    if(mode==4&&i==2&&j==3){I D=rt(1+p);f2=sq(p/(1+D))+D*sq(z);}
    I m=cls[i][k]==2?1+p:I(1),w=cls[j][k]==2?1+p:I(1);
    if(cls[i][j]){I a=cls[i][j]==2?1+p:I(1);if(!clip(f2,a.l,a.r))return false;}
    else if(!clip(f2,T,S))return false;
    I f=rt(f2);
    V e=(W-U)*(I(1)/f);if(!clip(e.x,-S,S)||!clip(e.y,-S,S))return false;
    I q=f*half+(cls[i][k]==cls[j][k]?I(0):m-w)/(2*f);
    I l=m-sq(q);
    if(l.r<0)return false;
    int sign=((k-i+8)%8<(j-i+8)%8)?1:-1;
    P[k]=U+e*q+rot(e)*(sign*rt(l));
    return clip(P[k].x,-2*S,2*S)&&clip(P[k].y,-2*S,2*S);
 };
 if(mode<2||mode==3){
   if(!place(1,2,7)||!place(0,7,3)||!place(0,1,5))return false;
   if(mode==3&&!place(1,2,6))return false;
 }else{
   if(!place(1,2,6))return false;
 }
 if(mode!=1&&!place(0,1,4))return false;
 if(mode==2&&!place(0,1,3))return false;
 if(mode==4){
    I D=rt(1+p);
    P[3]=turn(V{D,0},-z);
    if((P[3].x-(1+p)*half).r<=0||P[3].x.r<=P[4].x.l)return false;
 }
 if((mode==2||mode==4)&&!place(2,3,7))return false;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   if(mode==1&&(i==4||j==4))continue;
   I q=norm(P[i]-P[j]);
   if(cls[i][j]){
    I a=cls[i][j]==2?1+p:I(1);if(!clip(q,a.l,a.r))return false;
   }else low[n++]=q;
 }
 if(bad(low,n))return false;
 if(d<3)return true;
 auto next=[](int k){return k==3&&mode<2?5:(k+1)%8;};
 V X[8];bool hit[8]={};
 for(int i=0;i<8;i++){
  if(i==4&&mode<2)continue;
  int j=next(i);
  V v=P[j]-P[i];I f=rt(norm(v));
  if(!clip(f,S/128,S))continue;
  v=v*(I(1)/f);if(!clip(v.x,-S,S)||!clip(v.y,-S,S))continue;
  X[i]=(P[i]+P[j])*half-rot(v)*rt(1-sq(f)*half*half);
  int l=n;
  for(int k=0;k<8;k++)if(k!=i&&k!=j&&(mode!=1||k!=4))low[l++]=norm(P[k]-X[i]);
  if(!bad(low,l))hit[i]=true;
 }
 for(auto [i,j]:masks[mode])if(hit[i]){
   V u=P[(j+1)%8]-P[j],t0=X[i]-P[j];
   if((u.x*t0.y-u.y*t0.x).r<=0)continue;
   int l=n,ok=0;
   for(int k=0;k<8;k++)if(k!=i&&k!=next(i)&&(mode!=1||k!=4))low[l++]=norm(P[k]-X[i]);
   for(int a=0;a<8;a++)if(a!=i&&hit[a]){
    int r=l;
    for(int k=0;k<8;k++)if(k!=a&&k!=next(a)&&(mode!=1||k!=4))low[r++]=norm(X[a]-P[k]);
    low[r++]=norm(X[a]-X[i]);
    if(!bad(low,r)&&++ok==2)return true;
   }
 }
 return false;
}
void go(I a,I b,I g,int d){
 if(!test(a,b,g,d)){leaves++;return;}
 if(d==21){if(opens++<3){printf("open %.6f %.6f %.6f\n",a.l/double(S),b.l/double(S),g.l/double(S));}return;}
 auto split=[](I x){L m=(x.l+x.r)/2;return vector<I>{I(x.l,m),I(m,x.r)};};
 for(I x:split(a))for(I y:split(b))for(I z:mode<3?vector<I>{g}:split(g))go(x,y,z,d+1);
}
int main(){
 for(mode=0;mode<5;mode++){
   for(auto&row:cls)for(int&x:row)x=0;
   auto put=[](string e,int n){for(size_t i=0;i<e.size();i+=2){int a=e[i]-48,b=e[i+1]-48;cls[a][b]=cls[b][a]=n;}};
   put(Gs[mode],2);put(Ms[mode],1);
   leaves=opens=0;
   I z(0,S);go(z,z,z,0);
   printf("mode %d leaves %lld open %lld\n",mode,leaves,opens);fflush(stdout);assert(!opens);
 }
}
