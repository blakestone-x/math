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
V meet(V a,V b,I x,I y,int s){
 V d=b-a;
 I q=norm(d);
 if(q.r<S/16384||q.l>4*S)throw reject{};
 q.l=max(q.l,S/16384);q.r=min(q.r,4*S);
 I t=(x-y+q)/2;
 if(x*q<sq(t))throw reject{};
 V v=a+d*(t/q)+rot(d)*(s*rt(x*q-sq(t))/q);
 if(!clip(v))throw reject{};
 return v;
}
bool apart(I x,I y){return (x<y||y<x);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}


L calls=0,fail=0;

bool room(I *u,V *a,V X,V Z,I r){
 ++calls;
 I lows[7];copy(u,u+7,lows);
 sort(lows,lows+7,[](I a,I b){return a.l<b.l;});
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
 ++fail;
 return false;
}

L ct[6];
I half(S/2,S/2);

int test(Box b,int dep,int mode){
 auto [x,y,z]=b;

 I p=x*z,w=p/y;
 if(w.r<S/128||w.l>S)return 1;
 w.l=max(w.l,S/128);w.r=min(w.r,S);
 V a[9],U,VV;I r=1;

 auto rotby=[](V v,I c,int s){return v*c+rot(v)*(s*rt(1-sq(c)));};
 try{
    if(mode==2){
       I D=rt(1+p);a[2]={0,0};a[6]={D,0};
       U={(x+z)*half/D,-l((x+z)/D)};
       VV={(y+w)*half/D,l((y+w)/D)};
       a[1]=U*x;a[5]=a[6]-U*z;
       a[3]=VV*y;a[0]=a[6]-VV*w;
       V d=a[1]-a[0];I q=clip(norm(d));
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
 if(mode==2){
    side(1,x,U*I(-1));side(5,z,U);side(2,y,VV);side(6,w,VV*I(-1));
 }else{
    side(0,x,U);side(4,z,U*I(-1));side(6,y,VV*I(-1));side(2,w,VV);
 }
 I u[36];int n=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   I z=norm(a[i]-a[j]);int e=10*i+j;
   if(j==i+1&&fullside[i])z=sq(wid[i]);
   if(e==6&&fullside[6])z=sq(wid[6]);
   if(e==3||e==4||e==15||e==26){
      if(apart(z,1+p))return 3;
   }else if(e==2||(mode!=2&&e==5)||e==14||e==36||(mode!=0&&e==25)||(mode!=1&&e==16)){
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
 bool valid[7]={}; I distances[7][7];V X[7];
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
     distances[i][g]=u[n+g]=z;g++;
   }
   if(!good||many(u,n+g))continue;
   X[i]=W;valid[i]=true;
 }
 auto pass=[&](int e){
    int i=e/10,j=e%10;
    if(!valid[i]||!valid[j])return false;
    I z=norm(X[i]-X[j]);
    if(16384*z<1||r<z)return false;
    int k=n;
    for(int t:{i,j})for(int l=0;l<5;l++)u[k++]=distances[t][l];
    u[k++]=z;
    if(many(u,k))return false;
    if(dep<11)return true;
    I h[36];copy(u,u+k,h);
    sort(h,h+k,[](I a,I b){return a.r<b.r;});
    I w[8];int g=0;
    for(int t=0;t<k;t++)if(!g||w[g-1]<h[t])w[g++]=h[t];
    a[7]=X[i];a[8]=X[j];
    assert(g<=7);
    if(g==7)return room(w,a,a[7],a[8],1);
    return true;
 };
 if(mode<2){for(int c:{12,2,10,6,16,14,24})if(pass(c))return 0;}
 else{for(int c:{12,45,2,46,1,56,6,16,5,25,41,42})if(pass(c))return 0;}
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
 for(int mode:{0,1,2}){
    fill(ct,ct+6,L(0));go({I(S/128,S),I(S/128,S),I(S/128,S)},0,mode);



    assert(!ct[0]);
    printf("mode %d:",mode);
    for(int i=0;i<6;i++)printf(" %ld",ct[i]);
    printf(" calls %ld rejected %ld\n",calls,fail);calls=fail=0;fflush(stdout);
 }
}
