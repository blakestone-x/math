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
 assert(n<=60);
 I y[60];copy(u,u+n,y);
 sort(y,y+n,[](I x,I y){return x.r<y.r;});
 L right=-1;int k=0;
 for(int i=0;i<n;i++)if(y[i].l>right){right=y[i].r;k++;}
 return k>=8;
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
int test(Box b,int mode,int dep){
 V a[8];
 int start=(mode==0?1:mode==1?2:0),end=mode==2?4:7;
 a[start]={0,0};a[start+1]={1,0};
 for(int i=start+1;i<end;i++){
    a[i+1]=a[i]+cw(a[i-1]-a[i],-b[(i-start-1)%2]);
    if(!clip(a[i+1]))return 1;
 }
 I r=norm(a[start+3]);
 if(4*r<3||988<1000*r)return 1;
 r.l=max(r.l,3*S/4);r.r=min(r.r,S);
 try{
    if(mode==0)a[0]=meet(a[1],a[6],1,r,-1);
    if(mode==1){
       a[1]=meet(a[2],a[7],1,r,-1);
       a[0]=meet(a[1],a[3],1,r,1);
    }
    if(mode==2){
       a[6]=meet(a[0],a[3],r,r,-1);
       a[5]=meet(a[4],a[6],1,1,1);
       a[7]=meet(a[6],a[1],1,r,1);
    }
 }catch(reject&){return 2;}
 I y[60];int n=0;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
   int k=j-i;I u=norm(a[i]-a[j]);
   if(k==1){if(apart(u,1))return 3;continue;}
   if((k==3&&(mode==3||i!=mode))||(k==6&&(mode!=3||i!=0))){
        if(apart(u,r))return 3;
        continue;
   }
   if(65536*u<1||r<u)return 4;
   y[n++]=u;
 }
 assert(n==15);
 if(many(y,n))return 5;
 if(dep>=5){
    int eligible=0; V candidates[6]; int index[6];
    for(int i=1;i<7;i++){
      V z=(a[i-1]+a[i+1])*(I(1)/2);
      I q=norm(a[i+1]-a[i-1])/4;
      q.l=max(L(0),q.l);q.r=min(q.r,S/4);
      assert(q.l<=q.r);
      V X=z+(a[i]-z)*rt((r-q)/(1-q));
      if(!clip(X))continue;
      int m=n;bool ok=true;
      for(int j=0;j<8;j++)if(j!=i+1&&j!=i-1){
         I u=norm(X-a[j]);
         if(65536*u<1||r<u)ok=false;
         y[m++]=u;
      }
      if(ok&&!many(y,m)){index[eligible]=i;candidates[eligible++]=X;}
    }
    if(eligible<5)return 6;
    if(dep>=8){
      for(int skip=0;skip<=eligible;skip++){
          if(eligible==5&&skip!=5)continue;
          if(eligible==6&&skip==6)continue;
          bool ok=true;int m=n;
          for(int i=0;i<eligible;i++)if(i!=skip)
          for(int j=0;j<i;j++)if(j!=skip){
             I u=norm(candidates[i]-candidates[j]);
             if(65536*u<1||r<u)ok=false;
             y[m++]=u;
          }
          assert(m==25);
          if(!ok||many(y,m))continue;
          // Restore the six low center distances of each double.
          for(int i=0;i<eligible;i++)if(i!=skip)
          for(int j=0;j<8;j++){
             I u=norm(candidates[i]-a[j]);
             if(j!=index[i]-1&&j!=index[i]+1)y[m++]=u;
          }
          assert(m==55);if(!many(y,m))return 0;
      }
      return 7;
    }
 }
 return 0;
}
L ct[8];
void go(Box b,int dep,int mode){
 int r=test(b,mode,dep);
 if(r||dep>=18){ct[r]++;return;}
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
 for(int mode=0;mode<4;mode++){
   fill(ct,ct+8,L(0));
   go({I(S/256,S),I(S/256,S)},0,mode);
   printf("mode %d:",mode);
   for(int i=0;i<8;i++)printf(" %ld",ct[i]);
   puts("");assert(ct[0]==0);
 }
}
