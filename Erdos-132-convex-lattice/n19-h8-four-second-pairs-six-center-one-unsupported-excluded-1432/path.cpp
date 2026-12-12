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

struct Reject{int why;};
I cut(I v,L a=0,L b=S){
 if(v.l>b||v.r<a) throw Reject{0};
 return {max(v.l,a),min(v.r,b)};
}
I cross(V a,V b){return a.x*b.y-a.y*b.x;}
constexpr L low=S/128,low2=S/16384;

using Box=array<I,5>;
long long counts[6];
int test(Box box){
 I D=box[0],d=sq(D),e=D-1,mlo=I(0),mhi=sq(e*I(116)/100);
 I t[6],l[6],w[6],f[6],a[60];int n=0;
 auto lowdist=[&](I x){a[n++]=cut(x,max(mlo.l,low2));};
 auto hu=[&](I x){
   x=cut(x,mlo.l);
   if(x.r<S)lowdist(x);
 };
 for(int i=1;i<=4;i++){
   t[i]=box[i];l[i]=rt(1-sq(t[i])/4);
   f[i]=cut(D*t[i],low);
   hu(sq(f[i]));
   w[i]=(d-1)/(D*l[i]+rt(1-sq(f[i])/4));
   lowdist(sq(w[i]));
   mhi.r=min(mhi.r,sq(w[i]).r);
 }
 for(int i=1;i<=3;i++){
  hu(d*(1+sq(t[i]*t[i+1])/2-2*t[i]*t[i+1]*l[i]*l[i+1]));
 }
 for(int i=1;i<=2;i++){
   I X=l[i]*l[i+2]-t[i]*t[i+2]/4,Y=(l[i]*t[i+2]+l[i+2]*t[i])/2;
   I Z=X*(1-sq(t[i+1])/2)-Y*t[i+1]*l[i+1];
   hu(sq(f[i])+sq(f[i+2])+2*f[i]*f[i+2]*Z);
 }
 for(int i=0;i<=3;i++){
   V r{0,0},u{1,0},p{0,0};
   if(i>0)p=V{l[i],t[i]/2}*w[i];
   for(int j=i+1;j<=5;j++){
     r=r+u*D;
     if(j<=4){
       V q=r-u*(l[j]*w[j])+rot(u)*(t[j]*w[j]/2);
       if(j>i+1)lowdist(norm(q));
       if(i>0)lowdist(norm(q-p));
       u=u*(sq(t[j])/2-1)+rot(u)*(t[j]*l[j]);
     }
     if(i>0 && j>i+1)lowdist(norm(r-p));
     if(i==0 && j==5)hu(norm(r));
   }
 }
 
 for(int i=0;i<=1;i++){
   int j=5-i;
   V r{0,0},u{1,0};
   for(int k=i+1;k<=j;k++){
     r=r+u*D;
     if(k<j)u=u*(sq(t[k])/2-1)+rot(u)*(t[k]*l[k]);
   }
   I m=rt(cut(norm(r),max(mlo.l,low2)));
   V unit{cut(r.x/m,-S,S),cut(r.y/m,-S,S)};
   V q=r*(I(1)/2)+rot(unit)*rt(1-sq(m)/4);
   V x{0,0};u={1,0};
   if(i==1){
       V pre{1-sq(t[i])/2,t[i]*l[i]};
       lowdist(norm(q-pre*D));
       lowdist(norm(q-V{l[i],t[i]/2}*w[i]));
   }
   for(int k=i+1;k<=5;k++){
      x=x+u*D;
      if(k!=j)lowdist(norm(q-x));
      if(k<=4){
       V y=x-u*(l[k]*w[k])+rot(u)*(t[k]*w[k]/2);
       lowdist(norm(q-y));
       u=u*(sq(t[k])/2-1)+rot(u)*(t[k]*l[k]);
      }
   }
 }
 if(mhi.r<mlo.l)return 0;
 lowdist(I(mlo.l,mhi.r));
 assert(n<=60);
 sort(a,a+n,[](I a,I b){return a.r<b.r;});
 int z=0;L prev=S+1;

 // z descending disjoint intervals: the last can use at most low rank 8-z.
 I qv[60];copy(a,a+n,qv);sort(qv,qv+n,[](I a,I b){return a.l>b.l;});
 for(int k=0;k<n;k++)if(qv[k].r<prev){
   prev=qv[k].l;if(++z>7||qv[k].l>mhi.r*(1LL<<(2*(7-z))))return 2;
 }
 // q ascending disjoint intervals: the last uses at least low rank q.
 int q=0;L stop=-1;
 for(int k=0;k<n;k++)if(a[k].l>stop){stop=a[k].r;if(++q>7||a[k].r*(1LL<<(2*(8-q)))<S)return 2; }
 return 3;
}
void go(Box b,int depth){
 int k;
 try{k=test(b);}catch(Reject q){k=q.why;}
 if(k!=3){counts[k]++;return;}
 if(!depth){
    counts[3]++;
    return;
 }
 int i=depth%5;
 L m=(b[i].l+b[i].r)/2;
 Box t=b;t[i].r=m;b[i].l=m;
 go(t,depth-1);go(b,depth-1);
}

int main(){
 I t(0,S);go({I(S,142*S/100+1),t,t,t,t},45);
 printf("P6: %lld %lld %lld %lld\n",counts[0],counts[1],counts[2],counts[3]);
 assert(!counts[3]);
}

