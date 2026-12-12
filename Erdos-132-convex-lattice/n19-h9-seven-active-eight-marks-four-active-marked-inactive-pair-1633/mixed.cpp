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
bool operator<(I x,I y){return x.r<y.l;}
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
I l(I a){return rt(1-sq(a)/4);}
bool clip(V &v){
 for(I* u:{&v.x,&v.y}){
   if(*u<I(-1)||I(1)<*u)return false;
   u->l=max(u->l,-S);u->r=min(u->r,S);
 }
 return true;
}
bool many(I *u,int n){
 assert(n<=60);
 I y[60];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 L right=-1;int k=0;
 for(int i=0;i<n;i++)if(y[i].l>right){right=y[i].r;k++;}
 if(k>=8)return true;
 int rank[60]{};
 for(int i=0;i<n;i++){
   for(int j=0;j<i;j++){
     if(!(y[j]<y[i]))continue;
     int gap=1;
     while(gap<7 && (LL(y[j].r)<<(2*gap)) < y[i].l)gap++;
     rank[i]=max(rank[i],rank[j]+gap);
   }
   if(rank[i]>=7||(LL(y[i].r)<<(2*(7-rank[i])))<S/4)return true;
 }
 return false;
}

struct reject {};
I clip(I q){
 if(q.r<S/65536||q.l>S)throw reject{};
 q.l=max(q.l,S/65536);q.r=min(q.r,S);
 return q;
}
bool apart(I x,I y){return (x<y||y<x);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
#include <string>
#include <iostream>
L ct[8];
int G[9][9];
int X,Y,B,P,Z,mode;
I half(S/2,S/2);
int sg(int i,int j,int v){return (j-i+9)%9<(v-i+9)%9?-1:1;}
bool anchors(I *u,int n,V *a,I r){
 V W[42];I lows[42][7];int lcount=0;
 for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(i!=j&&i!=X&&i!=Y&&j!=X&&j!=Y){
    V v;
    try{
      V d=a[j]-a[i];I q=clip(norm(d));
      if(4*r<q)continue;
      v=(a[i]+a[j])*I(S/2,S/2)-rot(d)*rt(r/q-I(1)/4);
      if(!clip(v))continue;
    }catch(reject&){continue;}
    bool good=true;int t=n;
    for(int k=0;k<9;k++)if(k!=i&&k!=j){
       I z=norm(a[k]-v);
       if(r<z||65536*z<1){good=false;break;}
       u[t++]=z;
    }
    if(!good||many(u,t))continue;
    copy(u+n,u+t,lows[lcount]);W[lcount++]=v;
 }
 for(int i=0;i<lcount;i++)for(int j=0;j<i;j++){
    I z=norm(W[i]-W[j]);if(r<z||65536*z<1)continue;
    int t=n;
    for(int s:{i,j})for(int k=0;k<7;k++)u[t++]=lows[s][k];
    u[t++]=z;if(many(u,t))continue;
     return true;
 }
 return false;
}
void add(V *a,int v,int i,int j,I r){
   V b=a[j]-a[i];
   I q=G[i][j]?(G[i][j]==1?r:I(1)):clip(norm(b));
   if(4*r<q)throw reject{};
   a[v]=(a[i]+a[j])*half+rot(b)*(sg(i,j,v)*rt(r/q-I(1)/4));
   if(!clip(a[v]))throw reject{};
}
bool fail(V *a,int i,int j,I *u,int &n,I r){
   I z=norm(a[i]-a[j]);
   if(G[i][j])return apart(z,G[i][j]==1?r:I(1));
   if(65536*z<1||r<z)return true;
   u[n++]=z;
   return false;
}
int test(Box b,int dep){
 auto [x,y,z]=b;
 I p=x*y,r=1-p;
 if(mode>=2&&(4*r<1||r<sq(x)||r<sq(y)))return 1;
 r.l=max(r.l,S/4);
 V a[9];
 try{
    if(mode<2){
      auto ccw=[](V a,I x){return a*(1-sq(x)*half)+rot(a)*(x*l(x));};
      a[1]={0,0};a[5]={x*half,-l(x)};
      a[0]=a[5]+ccw(a[1]-a[5],y);
      a[4]=a[0]+ccw(a[5]-a[0],x);
      if(!clip(a[0])||!clip(a[4]))return 1;
      auto mirror=[](V t){return V{-t.x,t.y};};
      a[2]=mirror(a[0]);a[7]=mirror(a[4]);a[6]=mirror(a[5]);
      r=norm(a[4]);
      if(4*r<1||1<r)return 1;
      r.l=max(r.l,S/4);r.r=min(r.r,S);
    }else{
      I w=p/z;if(w.l>S||w.r<S/256||r<sq(w)||r<sq(z))return 2;
      w.r=min(w.r,S);w.l=max(w.l,S/256);
      V U={(x+y)*half,-l(x+y)},V0={(z+w)*half,l(z+w)};
      a[1]={0,0};a[6]={1,0};
      a[0]=U*x;a[4]=a[6]-U*y;a[2]=V0*z;a[7]=a[6]-V0*w;
      a[5]=U*(x*half)+rot(U)*l(x);
    }
 }catch(reject&){return 2;}
 I u[60];int n=0;
 for(int i=0;i<9;i++)if(i!=X&&i!=Y)for(int j=i+1;j<9;j++)if(j!=X&&j!=Y){
    if(fail(a,i,j,u,n,r))return 3;
 }
 if(many(u,n))return 4;
 try{add(a,X,B,P,r);add(a,Y,X,Z,r);}catch(reject&){return 5;}
 for(int j=0;j<9;j++){
    int i=(j+1)%9;
    for(int k=0;k<9;k++)if(k!=i&&k!=j){
       if(I(0)<dot(rot(a[i]-a[j]),a[k]-a[j]))return 5;
    }
 }
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if(i==X||i==Y||j==X||j==Y)if(fail(a,i,j,u,n,r))return 5;
 if(many(u,n))return 6;
 if(dep>=11&&!anchors(u,n,a,r))return 7;
 return 0;
}
void go(Box b,int dep){
 int r=test(b,dep);
 if(r||dep>=17){ct[r]++;return;}
 int m=mode<2?2:3;
 for(int i=0;i<(1<<m);i++){
   auto t=b;
   for(int j=0;j<m;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1);
 }
}
int main(){
 string g,m,r;mode=0;
 while(cin>>g>>m>>r){
    for(auto &h:G)fill(h,h+9,0);
    for(auto a:{g,m})for(int i=0;i<int(a.size());i+=2){
      int j=a[i]-48,k=a[i+1]-48;G[j][k]=G[k][j]=(a==g?2:1);
    }
    X=r[0]-48;Y=r[1]-48;B=r[2]-48;P=r[3]-48;Z=r[4]-48;
    fill(ct,ct+8,L(0));go({I(S/256,S),I(S/256,S),I(S/256,S)},0);
    printf("mode %d:",mode++);
    for(int i=0;i<8;i++)printf(" %ld",ct[i]);
    puts("");fflush(stdout);assert(!ct[0]);
 }
 assert(mode==6);
}
