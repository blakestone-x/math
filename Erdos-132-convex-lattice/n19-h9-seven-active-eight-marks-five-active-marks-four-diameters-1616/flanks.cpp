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
bool apart(I x,I y){return (x<y||y<x);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}


#include <string>
#include <iostream>
int h[7][7],seq[3][3],B,P,F,Q;
string possible;
L ct[7];
int sgn(int i,int j,int k){return (j-i+7)%7<(k-i+7)%7?-1:1;}
bool anchors(I *u,int n,V *a,I r,V X){
 V W[42];I lows[42][6];int lcount=0;
 for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(i!=j){
    V v;
    try{
      V d=a[j]-a[i];I q=clip(norm(d));
      if(4*r<q)continue;
      v=(a[i]+a[j])*I(S/2,S/2)-rot(d)*rt(r/q-I(1)/4);
      if(!clip(v))continue;
    }catch(reject&){continue;}
    bool good=true;int t=n;
    for(int k=0;k<7;k++)if(k!=i&&k!=j){
       I z=norm(a[k]-v);
       if(r<z||65536*z<1){good=false;break;}
       u[t++]=z;
    }
    if(!good||many(u,t))continue;
    I zm=norm(v-X);if(65536*zm<1||r<zm)continue;
    u[t++]=zm;if(many(u,t))continue;
    copy(u+n,u+t,lows[lcount]);W[lcount++]=v;
 }
 for(int i=0;i<lcount;i++)for(int j=0;j<i;j++){
    I z=norm(W[i]-W[j]);if(r<z||65536*z<1)continue;
    int t=n;
    for(int s:{i,j})for(int k=0;k<6;k++)u[t++]=lows[s][k];
    u[t++]=z;if(many(u,t))continue;
     return true;
 }
 return false;
}
int test(Box b,int mode,int dep){
 V a[9];I r;
 try{
   auto [x,y]=b;
   if(possible.size()==2&&y<2*x)return 1;
   r=1-x*y;
   if(4*r<1)return 1;
   r.l=max(r.l,S/4);
   if(r<sq(x)||r<sq(y))return 1;
   I lxy=l(x+y);
   a[B]={0,0};a[P]={x,0};a[F]={(x+y)/2,-lxy};a[Q]={(x-y)/2,-lxy};
   auto rad=[&](int v,int w){return h[v][w]==1?r:I(1);};
   for(auto [v,i,j]:seq){
      V d=a[j]-a[i];
      I q=h[i][j]?rad(i,j):clip(norm(d));
      if((i==B&&j==P)||(j==B&&i==P))q=sq(x);
      if((i==F&&j==Q)||(j==F&&i==Q))q=sq(y);
      I p=(h[v][i]-h[v][j])*x*y/q;
      if(p.l>513*S||p.r<-513*S)return 2;
      p.l=max(p.l,-513*S);p.r=min(p.r,513*S);
      I z=rad(v,i)/q-sq((1+p)/2);
      if(z<0)return 2;
      a[v]=(a[i]+a[j])*I(S/2,S/2)+d*(p/2)+rot(d)*(sgn(i,j,v)*rt(z));
      if(!clip(a[v]))return 2;
   }
 }catch(reject&){return 2;}
 I u[60];int n=0;
 for(int i=0;i<7;i++){
   V d=a[(i+1)%7]-a[i];
   for(int j=0;j<7;j++)if(j!=i&&j!=(i+1)%7){
      if(I(0)<dot(rot(d),a[j]-a[i]))return 4;
   }
 }
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   I z=norm(a[i]-a[j]);
   if(h[i][j]){
      if(apart(z,h[i][j]==1?r:I(1)))return 3;
   }else{
      if(65536*z<1||r<z)return 4;
      u[n++]=z;
   }
 }
 if(many(u,n))return 5;
 if(dep<6)return 0;
 for(int s=0;s<int(possible.size());s+=2){
    int i=possible[s]-48,j=(i+1)%7,k=possible[s+1]-48,l=(k+1)%7;
    V v;
    try{
      V d=a[j]-a[i];I q=clip(norm(d));
      if(4*r<q)continue;
      if(possible.size()==2)v={b[0]/2,-rt(r-sq(b[0])/4)};
      else v=(a[i]+a[j])*I(S/2,S/2)-rot(d)*rt(r/q-I(1)/4);
      if(!clip(v)||dot(rot(a[l]-a[k]),v-a[k])<0)continue;
    }catch(reject&){continue;}
    bool good=true;int t=n;
    for(int g=0;g<7;g++)if(g!=i&&g!=j){
       I z=norm(a[g]-v);
       if(r<z||65536*z<1){good=false;break;}
       u[t++]=z;
    }
    if(!good||many(u,t))continue;
    if(dep<9||anchors(u,t,a,r,v))return 0;
 }
 return 6;
}
void go(Box b,int dep,int mode){
 int r=test(b,mode,dep);
 if(r||dep>=23){ct[r]++;return;}
 for(int i=0;i<4;i++){
   auto t=b;
   for(int j=0;j<2;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1,mode);
 }
}

int main(){
 string g,m,t;
 int mode=0;
 while(cin>>g>>m>>t){
    for(auto &s:h)fill(s,s+7,0);
    for(auto s:{g,m})for(int b=0;b<(int)s.size();b+=2){
        int i=s[b]-48,j=s[b+1]-48;
        h[i][j]=h[j][i]=s==g?2:1;
    }
    B=t[0]-48;P=t[1]-48;F=t[2]-48;Q=t[3]-48;
    for(auto &v:seq){cin>>t;for(int i=0;i<3;i++)v[i]=t[i]-48;}
    cin>>possible;
    fill(ct,ct+7,L(0));go({I(S/256,possible.size()==2?S/2:S),I(S/256,S)},0,mode);
    printf("mode %d:",mode++);
    for(int i=0;i<7;i++)printf(" %ld",ct[i]);
    puts("");fflush(stdout);assert(ct[0]==0);
 }
 assert(mode==15);
}
