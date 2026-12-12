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
 I y[36];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 L right=-1;int k=0;
 for(int i=0;i<n;i++)if(y[i].l>right){right=y[i].r;k++;}
 return k>=8;
}

int chart0(Box b,int dep){
 auto [h,g]=b;
 V a[8];int p[6]={7,3,0,4,1,5};
 a[7]={0,0};a[3]={1,0};
 for(int i=1;i<5;i++)a[p[i+1]]=a[p[i]]+cw(a[p[i-1]]-a[p[i]],i%2?-h:-g);
 I rr=norm(a[4]);
 if(I(1)<rr||4*rr<3)return 1;
 rr.r=min(rr.r,S);
 for(int i:{2,6}){
    V u=a[i==2?7:3],v=a[i==2?5:1],d=v-u;
    I q=norm(d);
    if(65536*q<1||rr<q)return 2;
    q.l=max(q.l,S/65536);q.r=min(q.r,S);
    a[i]=(u+v)*(I(1)/2)-rot(d)*rt(rr/q-I(1)/4);
    if(!clip(a[i]))return 3;
 }
 if(norm(a[2]-a[6])<I(1)||I(1)<norm(a[2]-a[6]))return 3;
 I y[36];int n=0;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   int ij=i*10+j;
   if(ij==3||ij==4||ij==14||ij==15||ij==26||ij==37) continue;
   if(ij==5||ij==13||ij==16||ij==25||ij==27||ij==36||ij==47) continue;
   I u=norm(a[i]-a[j]);
   if(65536*u<1||rr<u)return 4;
   y[n++]=u;
 }
 assert(n==15);
 if(many(y,n))return 5;
 if(dep>=7){
    int eligible=0;
    for(int i=0;i<8;i++)for(int s:{1,-1}){
       int j=(i+1)%8;
       V d=a[j]-a[i];I side=norm(d);
       side.l=max(side.l,S/65536);side.r=min(side.r,S);assert(side.l<=side.r);
       V X=(a[i]+a[j])*(I(1)/2)+rot(d)*s*rt(rr/side-I(1)/4);
       if(!clip(X))continue;
       int m=n;bool ok=true;
       for(int t=0;t<8;t++)if(t!=i&&t!=j){
         I u=norm(X-a[t]);
         if(65536*u<1||rr<u)ok=false;
         y[m++]=u;
       }
       if(ok&&!many(y,m))eligible++;
    }
    if(eligible<5)return 6;
 }
 return 0;
}

int chart1(Box b,int dep){
 auto [h,z]=b;I g=h;
 V a[8];a[3]={0,0};a[0]={1,0};a[7]=cw(a[0],h);a[4]=a[0]-cw(a[0],-g);
 I rr=norm(a[4]-a[7]);
 if(I(1)<rr||4*rr<3)return 1;
 if(988<1000*rr)return 1;
 rr.r=min(rr.r,S);
 a[5]=a[0]+cw(a[4]-a[0],-z)*rt(rr);
 if(!clip(a[5]))return 1;
 for(int i:{1,2,6}){
    V u=a[i==6?1:5],v=a[i==1?4:i==2?7:3],d=v-u;
    I q=norm(d);
    if(65536*q<1||rr<q)return 2;
    q.l=max(q.l,S/65536);q.r=min(q.r,S);
    I t=i==1?I(1):rr, x=(t-rr+q)/2;
    if(t*q<sq(x))return 2;
    a[i]=u+d*(x/q)+rot(d)*((i==1?-1:1)*rt(t*q-sq(x))/q);
    if(!clip(a[i]))return 3;
 }
 if(norm(a[2]-a[6])<I(1)||I(1)<norm(a[2]-a[6]))return 3;
 I y[36];int n=0;y[n++]=sq(l(h)-rt(rr-sq(h)/4));
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   int ij=i*10+j;
   if(ij==3||ij==4||ij==15||ij==26||ij==37) continue;
   if(ij==5||ij==14||ij==16||ij==25||ij==27||ij==36||ij==47) continue;
   I u=norm(a[i]-a[j]);
   if(65536*u<1||rr<u)return 4;
   y[n++]=u;
 }
 assert(n==17);
 if(many(y,n))return 5;
 if(dep>=7){
    int eligible=0;
    for(int i=0;i<8;i++)for(int s:{1,-1}){
       int j=(i+1)%8;
       V d=a[j]-a[i];I side=norm(d);
       side.l=max(side.l,S/65536);side.r=min(side.r,S);assert(side.l<=side.r);
       V X=(a[i]+a[j])*(I(1)/2)+rot(d)*s*rt(rr/side-I(1)/4);
       if(!clip(X))continue;
       int m=n;bool ok=true;
       for(int t=0;t<8;t++)if(t!=i&&t!=j){
         I u=norm(X-a[t]);
         if(65536*u<1||rr<u)ok=false;
         y[m++]=u;
       }
       if(ok&&!many(y,m))eligible++;
    }
    if(eligible<5)return 6;
 }
 return 0;
}

int chart2(Box b,int dep){
 auto [h,g]=b;
 V a[8];a[3]={0,0};a[0]={1,0};a[7]=cw(a[0],h);a[4]=a[0]-cw(a[0],-g);
 I rr=1-2*h*g*(l(h)*l(g)-h*g/4);
 if(988<1000*rr||4*rr<3)return 1;
 rr.r=min(rr.r,S);rr.l=max(rr.l,3*S/4);
 I m=(1-rr)/(l(h)+rt(rr-sq(h)/4));
 if(m<I(S/256,S/256)||h<m||g<m)return 1;
 V X={l(h)*m,-h*m/2};
 I z=m/rt(rr);
 V W=a[7]-X;
 V Y=X+W*(sq(z)/2)+rot(W)*(z*l(z));
 for(int sign:{-1,1}){
    I d2=norm(Y);
    if(d2<sq(m)||4*rr<d2)return 2;
    d2.l=max({d2.l,S/65536,sq(m).l});
    a[6]=Y*(I(1)/2)+rot(Y)*sign*rt(rr/d2-I(1)/4);
    if(!clip(a[6]))continue;
    bool bad=false;
    for(int i:{2,1,5}){
      V u=a[i==2?6:i==1?4:0],v=a[i==2?7:i==1?6:2],d=v-u;
      I q=norm(d);
      if(q<sq(m)||rr<q){bad=true;break;}
      q.l=max({q.l,S/65536,sq(m).l});q.r=min(q.r,S);
      I t=i==2?I(1):rr,x=(t-rr+q)/2;
      if(t*q<sq(x)){bad=true;break;}
      a[i]=u+d*(x/q)+rot(d)*(rt(t*q-sq(x))/q);
      if(!clip(a[i])){bad=true;break;}
    }
    if(bad||norm(a[1]-a[5])<I(1)||I(1)<norm(a[1]-a[5]))continue;
    I y[36];int n=0;y[n++]=sq(m);
    for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
      int ij=i*10+j;
      if(ij==3||ij==4||ij==15||ij==26||ij==37)continue;
      if(ij==5||ij==14||ij==16||ij==25||ij==27||ij==36||ij==47)continue;
      I u=norm(a[i]-a[j]);
      if(u<sq(m)||rr<u)bad=true;
      y[n++]=u;
    }
    for(int i=0;i<8;i++){
      if(i!=7&&i!=0)y[n++]=norm(a[i]-X);
      if(i!=7&&i!=6)y[n++]=norm(a[i]-Y);
    }
    assert(n==29);
    for(int i=0;i<n;i++)if(y[i]<sq(m)||rr<y[i])bad=true;
    if(!bad&&!many(y,n))return 0;
 }
 return 3;
}


L ct[7];
void go(Box b,int dep,int mode){
 int r=(mode==0?chart0:mode==1?chart1:chart2)(b,dep);
 if(r||dep>=(mode==1?21:18)){ct[r]++;return;}
 for(int i=0;i<4;i++){
  auto v=b;
  for(int j=0;j<2;j++){
   L x=(v[j].l+v[j].r)/2;
   if(i>>j&1)v[j].l=x;else v[j].r=x;
  }
  go(v,dep+1,mode);
 }
}
int main(){
 for(int mode=0;mode<3;mode++){
    fill(ct,ct+7,L(0));
    go({I(S/256,S),I(mode==1?0:S/256,S)},0,mode);
    printf("mode %d:",mode);
    for(int i=0;i<7;i++)printf(" %ld",ct[i]);
    puts("");assert(ct[0]==0);
 }
}
