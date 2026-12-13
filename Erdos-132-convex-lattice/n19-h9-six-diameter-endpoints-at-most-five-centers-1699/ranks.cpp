#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <utility>
#include <vector>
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

bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
int ranktest(I m2,I *lows,int n){
 L upper=m2.r;
 for(int i=0;i<n;i++)upper=min(upper,lows[i].r);

 for(int r=1;r<=6;r++){
   L next=min(4*upper,S);
   for(int i=0;i<n;i++)if(lows[i].l>upper)next=min(next,lows[i].r);
   upper=next;
 }
 if(4*upper<S)return 2;
 for(int i=0;i<n;i++)if(lows[i].l>upper)return 2;
 return 0;
}

I half=I(1)/2;
V turn(V x,I chord){return x*(1-sq(chord)*half)+rot(x)*(chord*rt(1-sq(chord)*half*half));}
constexpr L T=S/16384;

I c(I a){return rt(1-sq(a)*half*half);}
L cut;bool bad(I *low,int n){
 for(int i=0;i<n;i++)if(!clip(low[i],cut,S))return true;
 if(ranktest(I(T,S),low,n))return true;
 return false;
}

long long leaves,visited,opens;
int mode,depth,i0,i1;
V H[6],W[6];I a,b,z,p,D;
bool right(V A,V B,V &X){
 V q=B-A;I g=norm(q);if(!clip(g,T,S))return false;q=q*(1/rt(g));
 if(!clip(q.x,-S,S)||!clip(q.y,-S,S))return false;
 X=(A+B)*half-rot(q)*rt(1-g*half*half);return true;
}
int add(I*low,int n,int j,int end){
 for(int i=0;i<end;i++)if(i!=j&&i!=(j+1)%6)low[n++]=norm(W[j]-H[i]);
 return n;
}
bool strict(V a,V b,V c){V x=b-a,y=c-b;return (x.x*y.y-x.y*y.x).l<0;}
bool costs8(I *a,int n,int i,int j){
 int n1=0;L x=-1;
 while(true){
   L y=2*S;
   for(int k=0;k<n;k++)if(a[k].l>x&&(a[k].r<min(a[i].l,a[j].l)||a[k].l>max(a[i].r,a[j].r)))y=min(y,a[k].r);
   if(y==2*S)return false;
   if(++n1>=6)return true;
   x=y;
 }
}
// At least one pair must differ, by the missing fourth mark.
bool octagon(I *a,int n){
 return costs8(a,n,0,1)&&costs8(a,n,0,4)&&costs8(a,n,0,5)&&costs8(a,n,2,3);
}
bool go4(I y,int d,int u,I *low,int n,int mask){
 visited++;
 V &Q=H[5], B=H[2];Q=B*(1-D+D*sq(y)*half)-rot(B)*(D*y*c(y));
 int k=n;
 low[k++]=sq(D-1)+D*sq(y);
 for(int i:{1,3,4})low[k++]=norm(Q-H[i]);
 if(bad(low,k)||!strict(H[3],H[4],Q)||!strict(H[4],Q,H[0])||Q.y.l>=0)return false;
 V r=Q;I l=rt(low[n]);r=r*(1/l);
 if(!clip(r.x,-S,S)||!clip(r.y,-S,S))return false;
 W[5]=Q*half+rot(r)*c(l);


 for(int i:{0,2,3,5})if(mask>>i&1){
  int f=add(low,k,i,6);if(bad(low,f))continue;
  if(mode==0){
   if(i!=2&&i!=5)continue;
   int t=add(low,f,0,6);t=add(low,t,3,6);
   low[t++]=norm(W[0]-W[3]);low[t++]=norm(W[i]-W[0]);low[t++]=norm(W[i]-W[3]);
   if(!bad(low,t))goto works;
  }
  if(mode==1){
   V X; if(i0==1)X=W[1];else if(!right(H[4],H[5],X))continue;W[i0]=X;
   int t=add(low,f,i0,6);low[t++]=norm(W[i]-X);if(bad(low,t))continue;
   V E0,F0;
   if(!right(H[i1],X,E0)||!right(X,H[i1+1],F0)||norm(E0-F0).r<T)continue;
   for(int aux:{i1,i1+1}){
    V E;
    E=aux==i1?E0:F0;
    int n1=t;
    for(int j=0;j<6;j++)if(j!=aux)low[n1++]=norm(E-H[j]);
    low[n1++]=norm(E-W[i]);
    if(!bad(low,n1)&&strict(H[i0],E,H[i0+1])&&strict(H[i1],X,H[i1+1])&&!octagon(low,n1))goto works;
   }
  }
  if(mode!=2)continue;
  for(int j:{2,3,5})if(j>i&&(mask>>j&1)){
   int t=add(low,f,j,6);low[t++]=norm(W[i]-W[j]);if(bad(low,t))continue;
   if(u<d+1)goto works;
   for(int aux:{i0,i0+1}){
    auto extend=[&](auto&&self,I h,int dep)->bool{
     V X=H[aux]+turn((H[(aux+3)%6]-H[aux])*(1/D),(aux==i0?-1:1)*h);
     int nf=t;
     for(int k0=0;k0<6;k0++)if(k0!=aux)low[nf++]=k0==(aux+3)%6?sq(D-1)+D*sq(h):norm(X-H[k0]);
     low[nf++]=norm(X-W[i]);low[nf++]=norm(X-W[j]);
     if(bad(low,nf))return false;
     if(dep>=5){
      V E,F;if(!right(H[i1],X,E)||!right(X,H[i1+1],F)||!strict(H[i1],X,H[i1+1])||!strict(H[i0],E,F)||!strict(E,F,H[i0+1]))return false;
      for(int k0=0;k0<6;k0++)if(k0!=i1)low[nf++]=norm(E-H[k0]);
      for(int k0=0;k0<6;k0++)if(k0!=i1+1)low[nf++]=norm(F-H[k0]);
      low[nf++]=norm(E-F);
      for(int l:{i,j}){low[nf++]=norm(E-W[l]);low[nf++]=norm(F-W[l]);}
      if(bad(low,nf)||octagon(low,nf))return false;
     }
     if(dep>=d+1)return true;
     L m=(h.l+h.r)/2;
     return self(self,I(h.l,m),dep+1)||self(self,I(m,h.r),dep+1);
    };
    if(extend(extend,I(0,S),0))goto works;
   }
  }
 }
 return false;
 works:
 if(u==d+1)return true;
 L m=(y.l+y.r)/2;
 return go4(I(y.l,m),d,u+1,low,n,mask)||go4(I(m,y.r),d,u+1,low,n,mask);
}
bool possible(int d){
 p=a*b;if(p.l>S/4)return false;D=rt(1+p);cut=mode!=2?T:max(T,sq(rt(p+I(3)*half*half)-rt(I(3)*half*half)).l);
 V &R=H[0],&A=H[1],&B=H[2],&M=H[3],&C=H[4];R={0,0};A={a,0};
 I g=c(a-b);M={(a+b)*half,-g};C={(a-b)*half,-g};I x=z;
 I t=b*rt((1-sq(a/(1+D)))/D);
 z=x*c(t)+t*c(x);if(!clip(z,S/128,S))return false;
 B=turn(M,x)*(1/D);
 if(!clip(B.x)||!clip(B.y,-S,0))return false;
 I low[48]={sq(a),sq(b),sq(z),1+sq(a)-2*a*B.x,sq(D-1)+D*sq(x)};
 if(sq(x).l>2*S||bad(low,5)||!strict(A,B,M)||!strict(B,M,C))return false;
 if(d<3)return true;
 int mask=45; // indices 0,2,3,5: possible nonvertex junctions
 W[0]={a*half,-c(a)};W[3]={a*half,c(b)-g};
 if(mode==1&&i0==1&&!right(H[1],H[2],W[1]))return false;
 V u=rot(B)*(x*c(x)*D)+B*(1-D+D*sq(x)*half);
 // B−M = B-(D turn(B,−x))
 u=u*(1/rt(low[4]));
 if(!clip(u.x,-S,S)||!clip(u.y,-S,S))return false;
 W[2]=(H[2]+H[3])*half+rot(u)*rt(1-low[4]*half*half);
 for(int i=0;i<4;i++)if(mask>>i&1){int n=add(low,5,i,5);if(bad(low,n))mask&=~(1<<i);}
 if(mode==0&&(mask&9)!=9)return false;
 if(mode==1&&i0==1&&bad(low,add(low,5,1,5)))return false;
 if(mode==2&&!(mask&13))return false;
 return go4(I(0,S),d,0,low,5,mask);
}
void go(I x,I y,I w,int d){
 a=x;b=y;z=w;
 if(!possible(d)){leaves++;return;}
 if(d==depth){opens++;return;}
 auto halves=[](I a){L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};};
 for(I xx:halves(x))for(I yy:halves(y))for(I ww:halves(w))go(xx,yy,ww,d+1);
}
int main(){
 I a0(S/128,S);
 for(mode=0;mode<=2;mode++)for(i0=1;i0<=(mode?4:1);i0+=3){
  i1=5-i0;
  depth=mode==0?11:15;
  leaves=opens=visited=0;
  go(a0,a0,I(0,S),0);
  printf("mode %d i %d leaves %lld opens %lld visits %lld\n",mode,i0,leaves,opens,visited);fflush(stdout);
  assert(!opens);
 }
}
