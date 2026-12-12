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
L ct[5];
I half(S/2,S/2);

int test(Box b,int dep,int mode){
 auto [x,y,z]=b;
 I p=2*x*z;
 if(2*x<p||2*y<p)return 1;
 V a[9];I r;
 try{
   r=I(1);
   I d=1;
   a[7]={0,0};a[8]={d,0};
   auto pairUV=[&](int i,int j,I u,int s){
      V e={-u*half,s*l(u)};
      a[i]=a[8]+e*(d*u);
      I w=u*half-(s==1?z:x*z/y);
      if(w.r<-S||w.l>S)throw reject{};
      w.l=max(w.l,-S);w.r=min(w.r,S);
      a[j]=a[8]+(e*w+rot(e)*(s*rt(1-sq(w))))*d;
      if(!clip(a[i])||!clip(a[j]))throw reject{};
   };
   if(mode==2){
      pairUV(5,1,x,1);pairUV(6,2,y,-1);
   }else{
      pairUV(6,2,x,1);pairUV(0,3,y,-1);
   }
   auto place=[&](int v,int i,int j,I s){
     int sign=(j-i+7)%7<(v-i+7)%7?-1:1;
     V e=a[j]-a[i];I q=clip(norm(e));
     if(r<q)throw reject{};
     I z=s/q-I(1)/4;
     if(z<0)throw reject{};
     a[v]=(a[i]+a[j])*half+rot(e)*(sign*rt(z));
     if(!clip(a[v]))throw reject{};
   };
   auto para=[&](int v,int i,int j,int k){
      V d=a[k]-a[j];
      I q=clip(norm(d));
      if(q<sq(p))throw reject{};
      a[v]=a[i]+d*(p/q);
      if(!clip(a[v]))throw reject{};
   };
   if(mode==2){
     place(0,5,2,r);
     para(4,5,0,1);
     para(3,2,0,6);
   }else{
     place(5,0,2,r);
     if(mode==0){
       place(1,3,6,r);
       place(4,0,1,1+p);
     }else{
       para(1,2,5,6);
       para(4,5,0,1);
     }
   }
 }catch(reject&){return 2;}
 I u[36];int n=0;
 int order[]={0,1,2,7,3,4,5,6,8,0};
 if(mode==2)swap(order[2],order[3]),swap(order[7],order[8]);
 for(int j=0;j<9;j++){
    int s=order[j],k=order[j+1];
    for(int t=0;t<9;t++)if(t!=s&&t!=k){
       if(I(0)<dot(rot(a[k]-a[s]),a[t]-a[s]))return 3;
    }
 }
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   I z=norm(a[i]-a[j]);int e=10*i+j;
   if(e==3||e==4||e==15||e==26||(mode==0&&e==14)){
      if(apart(z,1+p))return 3;
   }else if(e==5||e==78||e==67||e==28||(mode==0&&e==13)||(mode!=0&&e==14)
   ||(mode<2&&(e==16||e==25||e==7||e==38))||(mode==2&&(e==2||e==36||e==57||e==18))){
      if(apart(z,r))return 3;
   }else{
      if(65536*z<1||r<z)return 3;
      u[n++]=z;
   }
 }
 if(many(u,n))return 4;
 return 0;
}
void go(Box b,int dep,int mode){
 int r=test(b,dep,mode);
 if(r||dep>=14){ct[r]++;return;}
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
    fill(ct,ct+5,L(0));go({I(S/128,S),I(S/128,S),I(0,S)},0,mode);
    
    assert(!ct[0]);
    printf("mode %d:",mode);
    for(int i=0;i<5;i++)printf(" %ld",ct[i]);puts("");fflush(stdout);
 }
}
