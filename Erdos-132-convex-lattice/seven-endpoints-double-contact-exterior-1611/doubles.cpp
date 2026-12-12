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

L fills=0;
bool room(I *u,V *a,V X,V Z,I r){
 I lows[7];copy(u,u+7,lows);
 sort(lows,lows+7,[](I a,I b){return a.l<b.l;});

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
     return true;
 }
 ++fills;return false;
}

L caps=0;
bool outside(V *a,I r){
 int J[]={4,5,0,0,1,1,2},K[]={4,6,6,0,1,2,3};
 I half(S/2,S/2),mu(S/256,S/256);
 for(int i=0;i<7;i++){
   V u=a[J[i]],v=a[K[i]],C=(u+v)*half;
   V n=rot(a[(i+1)%7]-a[i]);
   I q=clip(norm(n));
   I h=dot(a[i]-C,n);
   if(h.l<=0)return true;
   I delta=r-norm(u-v)/4-sq(h)/q;
   if(delta<0)continue;
   V T=C+n*(h/q);
   if(!(rt(delta)+rt(norm(T-a[7]))<mu||rt(delta)+rt(norm(T-a[8]))<mu))return true;
 }
 ++caps;return false;
}
L ct[7];
int test(Box b,int mode,int dep){
 V a[9];I r;
 try{
 auto [x,y]=b;
 if(mode==2){
   a[1]={0,0};a[4]={x/2,-l(x)};
   a[0]=a[4]+cw(a[1]-a[4],-y);
   a[3]=a[0]+cw(a[4]-a[0],-x);
   if(!clip(a[0])||!clip(a[3]))return 1;
   auto mirror=[](V t){return V{-t.x,t.y};};
   a[2]=mirror(a[0]);a[6]=mirror(a[3]);a[5]=mirror(a[4]);
   r=norm(a[3]);
   if(4*r<1||1<r)return 1;
   r.l=max(r.l,S/4);r.r=min(r.r,S);
 }else{
   // chord lengths x,y in diameter units, r=1-xy
   r=1-x*y;
   if(4*r<1)return 1;
   r.l=max(r.l,S/4);
   if(r<sq(x)||r<sq(y))return 1;
   I lxy=l(x+y);
   a[1]={0,0};a[2]={x,0};a[5]={(x+y)/2,-lxy};a[6]={(x-y)/2,-lxy};
   a[0]=(a[2]+a[5])*I(S/2,S/2)-rot(a[5]-a[2])*rt(I(3)/4);
   I a2=clip(norm(a[0]));
   if(mode==0&&a2<sq(x*y))return 1;
   if(mode==0){
     a[4]=a[5]-a[0]*(x*y/a2);
   }else{
     a[4]=a[0]*I(S/2,S/2)+rot(a[0])*rt(I(1)/a2-I(1)/4);
   }
   if(!clip(a[4]))return 1;
   a[3]=meet(a[0],a[6],1,r,1);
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
    I z=norm(a[i]-a[j]);int e=10*i+j;
    if(e==3||e==4||e==15||e==26||(mode>0&&e==14)||(mode==2&&e==25)){
      if(apart(z,1))return 3;
    }else if(e==2||e==5||e==16||e==36||(mode==0&&e==14)||(mode>0&&e==13)||(mode!=2&&e==25)||(mode==2&&e==24)){
      if(apart(z,r))return 3;
    }else{
      if(65536*z<1||r<z)return 4;
      u[n++]=z;
    }
 }
 if(many(u,n))return 5;

 if(dep<7)return 0;
 V W[42];I lows[42][5];int lcount=0;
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
    copy(u+n,u+t,lows[lcount]);W[lcount++]=v;
 }
 for(int i=0;i<lcount;i++)for(int j=0;j<i;j++){
    I z=norm(W[i]-W[j]);if(r<z||65536*z<1)continue;
    int t=n;
    for(int s:{i,j})for(int k=0;k<5;k++)u[t++]=lows[s][k];
    u[t++]=z;if(many(u,t))continue;
    if(dep>=11){
       I a1[36];copy(u,u+t,a1);
       sort(a1,a1+t,[](I v,I w){return v.r<w.r;});
       I p[8];int k=0;
       for(int m=0;m<t;m++)if(!k||p[k-1]<a1[m])p[k++]=a1[m];
       a[7]=W[i];a[8]=W[j];
       if(k==7&&!room(p,a,a[7],a[8],r))continue;
       if(dep>=16){try{if(!outside(a,r))continue;}catch(reject&){continue;}}
    }
    return 0;
 }
 return 6;
}
void go(Box b,int dep,int mode){
 int r=test(b,mode,dep);
 if(r||dep>=26){ct[r]++;return;}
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
 for(int mode=0;mode<3;mode++){
   fill(ct,ct+7,L(0));go({I(S/256,S),I(S/256,S)},0,mode);
   assert(!ct[0]);
   printf("mode %d:",mode);
   for(int i=0;i<7;i++)printf(" %ld",ct[i]);

   printf(" no-anchor %ld caps %ld\n",fills,caps);fills=caps=0;fflush(stdout);
 }
}
