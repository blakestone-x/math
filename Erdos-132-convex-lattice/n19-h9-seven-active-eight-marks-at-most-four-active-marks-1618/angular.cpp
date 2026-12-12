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
   if(*u<I(-2)||I(2)<*u)return false;
   u->l=max(u->l,-2*S);u->r=min(u->r,2*S);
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
 if(q.r<S/16384||q.l>S)throw reject{};
 q.l=max(q.l,S/16384);q.r=min(q.r,S);
 return q;
}
bool apart(I x,I y){return (x<y||y<x);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}


bool anchors(I *u,int n,V *a,I r,V X){
 V W[42];I lows[42][6];int lcount=0;
 for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(i!=j){
    V v;
    try{
      V d=a[j]-a[i];I q=norm(d);
      if(q.r<S/16384||q.l>4*S)continue;
      q.l=max(q.l,S/16384);q.r=min(q.r,4*S);
      if(4*r<q)continue;
      v=(a[i]+a[j])*I(S/2,S/2)-rot(d)*rt(r/q-I(1)/4);
      if(!clip(v))continue;
    }catch(reject&){continue;}
    bool good=true;int t=n;
    for(int k=0;k<7;k++)if(k!=i&&k!=j){
       I z=norm(a[k]-v);
       if(r<z||16384*z<1){good=false;break;}
       u[t++]=z;
    }
    if(!good||many(u,t))continue;
    I zm=norm(v-X);if(16384*zm<1||r<zm)continue;
    u[t++]=zm;if(many(u,t))continue;
    copy(u+n,u+t,lows[lcount]);W[lcount++]=v;
 }
 for(int i=0;i<lcount;i++)for(int j=0;j<i;j++){
    I z=norm(W[i]-W[j]);if(r<z||16384*z<1)continue;
    int t=n;
    for(int s:{i,j})for(int k=0;k<6;k++)u[t++]=lows[s][k];
    u[t++]=z;if(many(u,t))continue;
     return true;
 }
 return false;
}
L ct[6];
I half(S/2,S/2);

int test(Box b,int dep,int mode){
 auto [x,y,z]=b;

 I p=x*z,w;
 if(mode!=3){
    w=p/y;
    if(w.r<S/128||w.l>S)return 1;
    w.l=max(w.l,S/128);w.r=min(w.r,S);
    if(mode==2)swap(y,w);
 }
 V a[7],U,VV;I r=1;

 auto rotby=[](V v,I c,int s){return v*c+rot(v)*(s*rt(1-sq(c)));};
 try{
    if(mode==3){
       a[0]={0,0};a[2]={1,0};a[5]={half,-rt(I(3)/4)};
       U=rotby(a[5],(x-z)*half,1);
       a[1]=U*x;a[4]=a[5]+U*z;
       V e=a[2]-a[1];I q=clip(norm(e));
       if(q<sq(p))return 2;
       a[6]=a[5]-e*(p/q);
       if(!clip(a[6]))return 2;
       I h=y/rt(1+p);a[3]=a[4]*(1-sq(h)*half)+rot(a[4])*(h*l(h));
    }else if(mode==2){
       I D=rt(1+p);a[2]={0,0};a[6]={D,0};
       U={(x+z)*half/D,-l((x+z)/D)};
       VV={(y+w)*half/D,l((y+w)/D)};
       a[1]=U*x;a[5]=a[6]-U*z;
       a[3]=VV*y;a[0]=a[6]-VV*w;
       V d=a[1]-a[0];
       if(D*(1-norm(a[3]-a[1]))*32<x*dot(rot(a[3]-a[0]),d))return 2;
       I q=clip(norm(d));
       I h=p/q;if(h.l>512*S)return 2;h.r=min(h.r,512*S);
       I b=half+h*half;
       I g=(1+p)/q-sq(b);if(g<0)return 2;
       a[4]=(a[0]+a[1])*half+d*(h*half)-rot(d)*rt(g);
       if(!clip(a[4]))return 2;
    }else{
       a[0]={0,0};
       if(mode==0){
          if(x+y<1)return 1;
          I c=(sq(x)+sq(y)-1)/(2*x*y);
          if(c.r<-S||c.l>S)return 1;
          c.l=max(c.l,-S);c.r=min(c.r,S);
          U={1,0};VV={c,-rt(1-sq(c))};
          a[5]=rotby(U,(x-z)*half,-1);a[2]=rotby(VV,(y-w)*half,1);
       }else{
          a[2]={1,0};a[5]={half,-rt(I(3)/4)};
          U=rotby(a[5],(x-z)*half,1);VV=rotby(a[2],(y-w)*half,-1);
       }
       a[1]=U*x;a[6]=VV*y;
       a[4]=a[5]+U*z;a[3]=a[2]+VV*w;
    }
 }catch(reject&){return 2;}
 I wid[7];V dir[7];bool fullside[7]={};
 auto side=[&](int i,I a,V d){
   wid[i]=a;dir[i]=d;fullside[i]=true;
 };
 if(mode==3){side(0,x,U);side(4,z,U*I(-1));}
 else if(mode==2){
    side(1,x,U*I(-1));side(5,z,U);side(2,y,VV);side(6,w,VV*I(-1));
 }else{
    side(0,x,U);side(4,z,U*I(-1));side(6,y,VV*I(-1));side(2,w,VV);
 }
 I u[36];int n=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   I z=norm(a[i]-a[j]);int e=10*i+j;
   if(j==i+1&&fullside[i])z=sq(wid[i]);
   if(e==34&&mode==3)z=sq(y);
   if(e==6&&fullside[6])z=sq(wid[6]);
   if(e==3||e==4||e==15||e==26){
      if(apart(z,1+p))return 3;
   }else if(e==2||(mode!=2&&e==5)||e==14||(mode!=3&&e==36)||(mode!=0&&e==25)||(mode!=1&&e==16)){
      if(apart(z,r))return 3;
   }else{
      if(16384*z<1||r<z)return 3;
      u[n++]=z;
   }
 }
 if(many(u,n))return 4;
 for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(i!=j&&j!=(i+1)%7){
    if(I(0)<dot(rot(a[(i+1)%7]-a[i]),a[j]-a[i]))return 3;
 }

 for(int i:{0,1,2,4,5,6}){
   int j=(i+1)%7, k=i<3?i+4:i-4,m=(k+1)%7;

   V W;
   if(fullside[i]){
      if(wid[k]<2*wid[i])continue;
      W=(a[i]+a[j])*half-rot(dir[i])*l(wid[i]);
   }else{
      I q;
      try{q=clip(norm(a[i]-a[j]));}catch(reject&){continue;}
      W=(a[i]+a[j])*half-rot(a[j]-a[i])*rt(I(1)/q-I(1)/4);
   }
   if(!clip(W))continue;
   if(dot(rot(a[m]-a[k]),W-a[k])<0)continue;
   bool good=true;int g=0;
   for(int t=0;t<7;t++)if(t!=i&&t!=j){
     I z=norm(a[t]-W);
     if(16384*z<1||r<z){good=false;break;}
     u[n+g]=z;g++;
   }
   if(!good||many(u,n+g))continue;
   if(dep<8||anchors(u,n+g,a,r,W))return 0;
 }
 return 5;
}
void go(Box b,int dep,int mode){
 int r=test(b,dep,mode);
 if(r||dep>=16){ct[r]++;return;}
 for(int i=0;i<8;i++){
   auto t=b;
   for(int j=0;j<3;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1,mode);
 }
}
int main(){
 for(int mode:{0,1,2,3}){
    fill(ct,ct+6,L(0));go({I(S/128,S),I(S/128,S),I(S/128,S)},0,mode);
    printf("mode %d:",mode);
    for(int i=0;i<6;i++)printf(" %ld",ct[i]);
    puts("");fflush(stdout);assert(ct[0]==0);
 }
}
