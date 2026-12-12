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
     for(int t=0;t<7;t++){
        I v=norm(W-a[t]);
        bool viable=!apart(v,r);
        for(int g=0;g<7;g++)if(!apart(v,lows[g]))viable=true;
        if(!viable){ok=false;break;}
     }
     if(!ok)continue;
     L dx=W.x.r-W.x.l,dy=W.y.r-W.y.l;
     if(!(sq(I(dx,dx))+sq(I(dy,dy))<lows[0]))return true;
     if(++count>=9)return true;
 }
 ++closed;
 return false;
}

L ct[7];
int test(Box b,int mode,int dep){
 V a[7];I r;
 try{
 auto [x,y]=b;
 if(mode==2){
   int p[]={3,0,4,1,5,2,6};
   a[3]={0,0};a[0]={1,0};
   for(int i=1;i<6;i++){
      a[p[i+1]]=a[p[i]]+cw(a[p[i-1]]-a[p[i]],i%2?x:y);
      if(!clip(a[p[i+1]]))return 1;
   }
   r=norm(a[1]);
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
 if(dep<6)return 0;
 for(int i=0;i<7;i++){
    int j=(i+1)%7;
    if(i==3||i%4<mode)continue;
    V X;
    try{X=meet(a[i],a[j],r,r,-1);}catch(reject&){continue;}
    int k=n;
    bool ok=true;
    for(int m=0;m<7;m++)if(m!=i&&m!=j){
      I z=norm(X-a[m]);
      if(65536*z<1||r<z)ok=false;
      u[k++]=z;
    }
    if(!ok||many(u,k))continue;
    {
      int m=i>=4?i-4:i+4;
      int w=(m+1)%7;
      if(dot(rot(a[w]-a[m]),X-a[m])<0)continue;
      bool found=false;
      for(int e=0;e<7&&!found;e++)for(int f=0;f<7;f++)if(e!=f){
        V Z;
        try{Z=meet(a[e],a[f],r,r,-1);}catch(reject&){continue;}
        int k2=k;bool ok2=true;
        for(int t=0;t<7;t++)if(t!=e&&t!=f){
           I z=norm(Z-a[t]);
           if(65536*z<1||r<z)ok2=false;
           u[k2++]=z;
        }
        I w2=norm(Z-X);
        if(65536*w2<1||r<w2)ok2=false;
        u[k2++]=w2;
        if(ok2&&!many(u,k2)&&(dep<14||room(u,k2,a,X,Z,r,norm(a[i]-a[j]),norm(X-a[m])))){found=true;break;}
      }
      if(!found)continue;
      return 0;
    }
 }
 return 6;
}

void go(Box b,int dep,int mode){
 int r=test(b,mode,dep);
 if(r||dep>=22){ct[r]++;return;}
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
   printf("mode %d:",mode);
   for(int i=0;i<7;i++)printf(" %ld",ct[i]);
   assert(!ct[0]);
   printf(" calls %ld closed %ld\n",calls,closed);calls=closed=0;fflush(stdout);
 }
}
