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

using Box=array<I,2>;
I l(I a){return rt(1-sq(a)/4);}
V cw(V a,I h){return a*(1-sq(h)/2)-rot(a)*(h*l(h));}
bool clip(V &v){
 for(I* u:{&v.x,&v.y}){
   if(*u<I(-1)||I(1)<*u)return false;
   u->l=max(u->l,-S);u->r=min(u->r,S);
 }
 return true;
}
bool many(I *u,int n){
 assert(n<=36);
 I y[60];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 L right=-1;int k=0;
 for(int i=0;i<n;i++)if(y[i].l>right){right=y[i].r;k++;}
 if(k>=8)return true;
 int rank[36]{};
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
V meet(V a,V b,I x,I y,int s){
 V d=b-a;
 I q=clip(norm(d)),t=(x-y+q)/2;
 if(x*q<sq(t))throw reject{};
 V v=a+d*(t/q)+rot(d)*(s*rt(x*q-sq(t))/q);
 if(!clip(v))throw reject{};
 return v;
}
bool apart(I x,I y){return (x<y||y<x);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}

L calls=0,closed=0;
bool room(I *u,int n,V *a,V X,V Z,I r,I f,I g){
 assert(n<=36);
 I y[40];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 I lows[8];int k=0;
 for(int i=0;i<n;i++)if(!k||lows[k-1]<y[i]){
   if(k==7)return false;
   lows[k++]=y[i];
 }
 if(k<7){
    I bridge(min(f.l,g.l),max(f.r,g.r));
    k=0;
    for(int z=0;z<n;z++)if(apart(y[z],bridge)&&(!k||lows[k-1]<y[z])){
       if(k==5)return false;
       lows[k++]=y[z];
    }
    if(k!=5)return true;
    lows[5]=f;lows[6]=g;k=7;
    sort(lows,lows+7,[](I a,I b){return a.l<b.l;});
 }

 ++calls;
 int count=0;
 for(int i=0;i<7;i++)for(int j=0;j<7;j++)for(int sign:{1,-1}){
     V W;
     try{W=meet(X,Z,lows[i],lows[j],sign);}catch(reject&){continue;}
     bool ok=true;
     for(int t=0;t<9;t++){
        I v=norm(W-a[t]);
        bool viable=!apart(v,r);
        for(int g=0;g<7;g++)if(!apart(v,lows[g]))viable=true;
        if(!viable){ok=false;break;}
     }
     if(!ok)continue;
     L dx=W.x.r-W.x.l,dy=W.y.r-W.y.l;
     if(!(sq(I(dx,dx))+sq(I(dy,dy))<lows[0]))return true;
     if(++count>=10)return true;
 }
 ++closed;
 return false;
}

#include <iostream>
#include <string>
int h[9][9],B,P,F,Q,X,Z,seq[4][3];
L ct[7];
int sgn(int i,int j,int k){return (j-i+9)%9<(k-i+9)%9?-1:1;}
int test(Box b,int dep){
 auto [x,y]=b;
 if(y<2*x)return 1;
 I r=1-x*y;if(4*r<1||r<sq(y)||r<sq(x))return 1;
 r.l=max(r.l,S/4);
 V a[9];
 a[B]={0,0};a[P]={x,0};a[F]={(x+y)/2,-l(x+y)};a[Q]={(x-y)/2,-l(x+y)};
 a[X]={x/2,-rt(r-sq(x)/4)};
 I u[36];int n=0;
 auto radius=[&](int i,int j){assert(h[i][j]);return h[i][j]==1?r:I(1);};
 try{
   for(auto [v,i,j]:seq){
      a[v]=meet(a[i],a[j],radius(v,i),radius(v,j),sgn(i,j,v));
   }
 }catch(reject&){return 2;}
 for(int i=0;i<9;i++){
   for(int j=i+1;j<9;j++){
     I z=norm(a[i]-a[j]);
     if(h[i][j]){
       if(apart(z,radius(i,j)))return 3;
     }else{
       if(r<z||65536*z<1)return 4;
       u[n++]=z;
     }
   }
 }
 if(many(u,n))return 5;
 for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(j!=i&&j!=(i+1)%9){
   if(I(0)<dot(rot(a[(i+1)%9]-a[i]),a[j]-a[i]))return 4;
 }
 if(dep>=12&&!room(u,n,a,a[X],a[Z],r,sq(x),norm(a[X]-a[F])))return 6;
 return 0;
}
void go(Box b,int dep){
 int r=test(b,dep);
 if(r||dep>=18){ct[r]++;return;}
 for(int i=0;i<4;i++){
   auto t=b;
   for(int j=0;j<2;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1);
 }
}
int main(){
 string g,m,v,w;
 int num=0;
 while(cin>>g>>m>>v){
    for(auto &q:h)fill(q,q+9,0);
    for(auto &s:{g,m})for(int k=0;k<int(s.size());k+=2){
      int i=s[k]-'0',j=s[k+1]-'0';
      h[i][j]=h[j][i]=(s==g?2:1);
    }
    B=v[0]-48;P=v[1]-48;F=v[2]-48;Q=v[3]-48;X=v[4]-48;
    Z=-1;
    for(int i=0;i<9;i++)if(i!=X&&count(h[i],h[i]+9,2)==0)Z=i;
    assert(Z>=0);
    for(auto &s:seq){cin>>w;assert(cin && w.size()==3);for(int i=0;i<3;i++)s[i]=w[i]-'0';}
    fill(ct,ct+7,L(0));go({I(S/256,S/2),I(S/256,S)},0);
    assert(!ct[0]);
    printf("row %d:",num++);
    for(int i=0;i<7;i++)printf(" %ld",ct[i]);
    printf(" calls %ld closed %ld\n",calls,closed);calls=closed=0;fflush(stdout);
 }
 assert(num==22);
}
