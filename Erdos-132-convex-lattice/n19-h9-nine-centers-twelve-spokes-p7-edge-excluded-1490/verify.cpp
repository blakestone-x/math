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
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

using Box=array<I,2>;
I l(I a){return rt(1-sq(a)/4);}
V ref(V a){return {-a.x,a.y};}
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
 I y[36];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 L right=-1;int k=0;
 for(int i=0;i<n;i++)if(y[i].l>right){right=y[i].r;k++;}
 return k>=8;
}
int check(Box b,int dep){
 auto [h,g]=b;
 V A{h/2,l(h)},B=A-cw(A,g),C=B+cw(A-B,h);
 I rr=norm(C);
 if(I(1)<rr||4*rr<3)return 1;
 rr.r=min(rr.r,S); V a[9]={ref(B),{},B,{},ref(C),ref(A),A,C,{}};
 V d=C-a[0]; I q=norm(d);
 if(65536*q<1||rr<q)return 2;
 q.l=max(q.l,S/65536);q.r=min(q.r,S);assert(q.l<=q.r);
 V Z=(a[0]+C)*(I(1)/2)+rot(d)*rt(rr/q-I(1)/4);
 if(!clip(Z))return 3;
 if(sq(Z.x)<I(1)/4||I(1)/4<sq(Z.x))return 3;
 a[3]=Z;a[8]=ref(Z);
 I y[36];int n=0;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   int ij=i*10+j;
   if(ij==4||ij==5||ij==15||ij==16||ij==26||ij==27||ij==38) continue;
   if(ij==3||ij==6||ij==14||ij==17||ij==25||ij==28||ij==37||ij==48)continue;
   I u=norm(a[i]-a[j]);
   if(65536*u<1||rr<u)return 4;
   y[n++]=u;
 }
 assert(n==21);
 if(many(y,n))return 5;
 if(dep>=8){
    int possible=0; V X0[9]; I past[9][7]; bool compatible=false;
    for(int i=0;i<9;i++){
      int j=(i+1)%9;
      V d=a[j]-a[i];I side=norm(d);
      side.l=max(side.l,S/65536);side.r=min(side.r,S);assert(side.l<=side.r);
      V X=(a[i]+a[j])*(I(1)/2)-rot(d)*rt(rr/side-I(1)/4);
      if(!clip(X))continue;
      int m=n;bool ok=true;
      for(int t=0;t<9;t++)if(t!=i&&t!=j){
        I u=norm(X-a[t]);
        if(65536*u<1||rr<u)ok=false;
        y[m++]=u;
      }
      if(!ok)continue;
      assert(m==28);
      if(!many(y,m)){
        I tmp[36];
        for(int t=0;t<possible;t++){
           copy(y,y+m,tmp);copy(past[t],past[t]+7,tmp+m);tmp[m+7]=norm(X-X0[t]);
           if(65536*tmp[m+7]<1||rr<tmp[m+7])continue;
           if(!many(tmp,m+8))compatible=true;
        }
        X0[possible]=X;copy(y+n,y+m,past[possible]);possible++;
      }
    }
    if(!compatible)return 6;
 }
 return 0;
}
int ct[10];
void go(Box b,int dep){
 int r=check(b,dep);
 if(r||dep>=18){
  if(!r&&ct[0]<20)printf("open %.9f %.9f\n",double(b[0].l)/S,double(b[1].l)/S);
  ct[r]++;return;
 }
 for(int i=0;i<4;i++){
  auto v=b;
  for(int j=0;j<2;j++){
   L x=(v[j].l+v[j].r)/2;
   if(i>>j&1)v[j].l=x;else v[j].r=x;
  }
  go(v,dep+1);
 }
}
int main(){
 go({I(S/256,S),I(S/256,S)},0);
 for(int i=0;i<7;i++)printf("%d ",ct[i]);
 puts("");assert(ct[0]==0);
}
