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

using Box=array<I,4>;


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



namespace Adjacent{
int mode,cap;
bool unit(V U,V &E,I m2){
 I q=norm(U);if(!clip(q,m2.l,S))return false;
 E=U*(1/rt(q));return clip(E.x,-S,S)&&clip(E.y,-S,S);
}
int test(Box box,int st){
 I w=box[0],p=sq(w),d2=1+p,D=rt(d2),m2(S/16384,S/10);
 I b=p/(rt(d2-I(1)/4)+rt(I(3)/4));
 m2.l=max(m2.l,sq(b).l);
 I x[3],y[3],c[3],s[3],low[60];int n=0;
 for(int j=0;j<2;j++){
   I z=box[j+1],f=rt(p+sq(z));x[j]=f+z;y[j]=f-z;
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   if(z.l>=0)y[j]=p/x[j];else if(z.r<=0)x[j]=p/y[j];
   if(!clip(x[j],S/128,S)||!clip(y[j],S/128,S))return 0;
   low[n++]=sq(x[j]);low[n++]=sq(y[j]);
   s[j]=f/D;c[j]=rt(1-sq(z))/D;
 }
 if(ranktest(m2,low,n))return 0;
 V v[8];v[1]={0,0};v[5]={0,D};
 V F={c[0],-s[0]},G={c[1],s[1]},J;
 v[0]=v[1]-F*x[0];v[4]=v[5]+F*y[0];
 if(mode!=4){v[2]=v[1]+G*x[1];v[6]=v[5]-G*y[1];}
 I t=box[3],C=1-2*sq(t),S1=2*t*rt(1-sq(t));
 if(mode==1){
   V E={2*c[0]*s[0],1-2*sq(s[0])};
   v[3]=v[0]+E*C-rot(E)*S1;

 }else{
   if(mode==4)v[6]={-S1,C};
   V L=v[6]-v[0],U;if(!unit(L,U,m2))return 0;
   I z=norm(L);if(!clip(z,m2.l,S))return 0;
   v[3]=(v[0]+v[6])*(I(1)/2)-rot(U)*rt(1-z/4);
   V E=v[6]-v[3];if(!clip(E.x,-S,S)||!clip(E.y,-S,S))return 0;
   if(mode==2)v[7]=v[3]+(E*C+rot(E)*S1)*D;
   else{
     J=E*(-box[2])-rot(E)*rt(1-sq(box[2]));
     if(!clip(J.x,-S,S)||!clip(J.y,-S,S))return 0;
     v[2]=v[3]-J*x[1];v[7]=v[6]-J*y[1];
   }
 }
 int N=mode==1?7:8;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
   if(j-i==4)continue;
   int k=10*i+j;
   I g=norm(v[i]-v[j]);
   bool mark=k==5||k==14||k==16||(k==25&&mode!=4)||(k==27&&mode!=2)||(k==36&&mode!=1)||(k==3&&mode!=3);
   if(mark){if(!clip(g,S,S))return 0;}
   else {if(!clip(g,m2.l,S))return 0;low[n++]=g;}
 }
 if(ranktest(m2,low,n))return 0;
 {
  V X[8];int alive=0;I extra[8][6];
  for(int i=0;i<3;i++){
   V A=v[i],B=v[(i+1)%8],E;
   I h=norm(B-A);if(!clip(h,m2.l,S))continue;
   if(i%4==0)E=F;
   else if(i%4==1&&mode!=4)E=G;
   else if(i%4==2&&mode>=3)E=J;
   else if(!unit((B-A)*(i<4?1:-1),E,m2))continue;
   if(i>=4)E=E*(-1);
   X[i]=(A+B)*(I(1)/2)+rot(E)*rt(1-h/4);
   int a=n;
   for(int j=0;j<N;j++)if(j!=i&&j!=(i+1)%8){
    I q=norm(v[j]-X[i]);if(!clip(q,m2.l,S))break;
    extra[i][a-n]=q;low[a++]=q;
   }
   if(a==n+N-2&&!ranktest(m2,low,a))alive|=1<<i;
  }
  for(int i=0;i<8;i++)if(alive>>i&1)
  for(int j=0;j<i;j++)if(alive>>j&1)
  for(int k=0;k<j;k++)if(alive>>k&1){
   int mask=(1<<i)|(1<<j)|(1<<k);
   assert(mask==7);
   int a=n;
   for(int l:{i,j,k})for(int f=0;f<N-2;f++)low[a++]=extra[l][f];
   bool ok=true;
   for(int l:{i,j,k})for(int r:{i,j,k})if(r<l){
    I q=norm(X[l]-X[r]);if(!clip(q,m2.l,S)){ok=false;break;}low[a++]=q;
   }
   if(ok&&!ranktest(m2,low,a))return st;
  }
 }
 return 0;
}
long long ct[2];
void go(Box box,int depth,int st){
 st=test(box,st);
 if(!st){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1,st);
 }
}




void run(){
 cap=14;I z(-S/2,S/2),w(S/128,415*S/1000),t(0,S/2);
 for(mode=1;mode<=4;mode++){
  if(mode==3)continue;ct[0]=ct[1]=0;
  go({w,z,z,t},0,1);
  printf("mode %d closed %lld open %lld\n",mode,ct[0],ct[1]);fflush(stdout);assert(!ct[1]);
 }
}

}
namespace Opposite{
bool junction(V U,V T,I m,V &X){
    V d=T-U;
    I d2=norm(d);
    if(!clip(d2,sq(m).l,S))return false;
    I len=rt(d2);if(!clip(len,m.l,S))return false;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return false;
    X=(U+T)*(I(1)/2)+p*rt(1-d2/4);
    return true;
}

bool trap(V A,V B,I p,I m,V &U,V &T){
 V d=B-A;
 I f=norm(d);if(!clip(f,sq(m).l,S))return false;
 I x=rt(f);if(!clip(x,m.l,S))return false;
 I y=p/x;if(!clip(y,m.l,S))return false;
 V F=d*(I(1)/x);if(!clip(F.x,0,S)||!clip(F.y,-S,S))return false;
 V mid=(A+B)*(I(1)/2)+rot(F)*rt(1-sq(x-y)/4);
 U=mid+F*(y/2);T=mid-F*(y/2);
 return true;
}

long long extra;
bool refine(I a,V *v,I D,I m2,I *low,int n,int r,int dep){
 int k=n;V U=(v[6-r]-v[r])*(1/D);
 V Y=v[r]+U*(1-2*sq(a))+rot(U)*(2*a*rt(1-sq(a)));
 for(int i=0;i<9;i++)if(i!=r){
   I g=norm(Y-v[i]);if(!clip(g,m2.l,S))return false;
   if(i==(r==1?2:6)&&g.r>=S)continue;
   low[n++]=g;
 }
 if(ranktest(m2,low,n))return false;
 if(!dep)return true;
 L mid=(a.l+a.r)/2;extra++;
 return refine({a.l,mid},v,D,m2,low,k,r,dep-1)||refine({mid,a.r},v,D,m2,low,k,r,dep-1);
}
int second(Box box,int dep){
 auto [s,z,t,u]=box;
 I p=s*z,D=rt(1+p),m(S/128,S/2),m2(S/16384,S/10);if(5*p.l>S)return 0;
 V v[13];
 v[0]={0,0};v[2]={1,0};v[1]={t,-u};
 V f={(z-s)/2,rt(1-sq(z-s)/4)};

 v[3]=v[2]+f*s;v[6]=f*z;
 if(!trap(v[0],v[1],p,m,v[4],v[5]))return 0;
 for(int i=3;i<=6;i++)if(!clip(v[i].y))return 0;
 I low[76];int n=0;
 I weak=p/(rt(D*D-I(1)/4)+rt(I(3)/4));
 m2.l=max(m2.l,sq(weak).l);
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
   int k=10*i+j;
   if(k==3||k==4||k==15||k==26)continue;
   I g=norm(v[i]-v[j]);
   if(k==2||k==5||k==14||k==36){
    if(!clip(g,S,S))return 0;
   }else{
    if(!clip(g,m2.l,S))return 0;low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return 0;
 v[7]=(v[2]+v[3])*(I(1)/2)+rot(f)*rt(1-sq(s)/4);
 if(!junction(v[0],v[1],m,v[8]))return 0;
 for(int i=7;i<9;i++)for(int j=0;j<i;j++){
   if((i==7&&(j==2||j==3))||(i==8&&(j==0||j==1)))continue;
   I g=norm(v[i]-v[j]);if(!clip(g,m2.l,S))return 0;low[n++]=g;
 }
 if(ranktest(m2,low,n))return 0;
 if(dep<9)return 1;
 for(int r:{1,5})if(refine({0,S/2},v,D,m2,low,n,r,dep+1))return 1;
 return 0;
}

long long ct[2];int mode;
void go(Box box,int depth){
 if(!second(box,depth)){ct[0]++;return;}
 if(depth>=14){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
void run(){
 I q(S/128,S),u(0,S);
 mode=1;{
  ct[0]=ct[1]=0;
  go({q,q,u,u},0);
  printf("mode %d closed %lld open %lld additional bisections %lld\n",mode,ct[0],ct[1],extra);
  fflush(stdout);assert(!ct[1]);
 }
}

}
namespace Separated{
int mode,cap;
struct Link{I x,y,c,s;};
bool link(I z,I p,I D,I m2,Link &l){
 I f=rt(p+sq(z));I x=f+z,y=f-z;
 if(!clip(x,S/128,S)||!clip(y,S/128,S))return false;
 if(z.l>=0)y=p/x;else if(z.r<=0)x=p/y;
 if(!clip(x,S/128,S)||!clip(y,S/128,S))return false;
 if(sq(x).r<m2.l||sq(y).r<m2.l)return false;
 l={x,y,rt(1-sq(z))/D,f/D};return true;
}
V turn(V U,V R){return U*R.x+rot(U)*R.y;}
V direction(I a){return {1-2*sq(a),2*a*rt(1-sq(a))};}
int start;
long long extra;
bool refine(I a,V *v,I p,I D,V E,I m2,I *low,int n,int dep){
 int k=n;Link L;
 if(!link(a,p,D,m2,L))return false;
 V W=turn(E,{L.c,L.s});
 if(!clip(W.x,-S,S)||!clip(W.y,-S,S))return false;
 v[3]=v[2]+W*L.x;v[8]=v[7]-W*L.y;
 low[n++]=sq(L.x);low[n++]=sq(L.y);
 for(int j:{3,8}){
   if(!clip(v[j].y,D.l-S,S))return false;
   for(int i:{0,1,5,6,9,10}){
    I g=norm(v[j]-v[i]);if(!clip(g,m2.l,S))return false;
    low[n++]=g;
   }
 }
 if(ranktest(m2,low,n))return false;
 bool ok=false;
 for(int i:{start+2}){
  V X=(v[i]+v[i+1])*(I(1)/2)+rot(W)*((i==2?1:-1)*rt(1-sq(i==2?L.x:L.y)/4));
  int m=n;
  for(int j:{0,1,2,3,5,6,7,8,9,10})if(j!=i&&j!=i+1){
   I g=norm(v[j]-X);if(!clip(g,m2.l,S))break;
   low[m++]=g;
  }
  if(m==n+8&&!ranktest(m2,low,m)){ok=true;break;}
 }
 if(!ok)return false;
 if(!dep)return true;
 auto mid=(a.l+a.r)/2;extra++;
 return refine({a.l,mid},v,p,D,E,m2,low,k,dep-1)||refine({mid,a.r},v,p,D,E,m2,low,k,dep-1);
}
int test(Box box,int dep){
 auto [w,z,a,b]=box;
 I p=sq(w),D2=1+p,D=rt(D2),m2(S/16384,S/10);
 I m=p/(rt(D2-I(1)/4)+rt(I(3)/4));m2.l=max(m2.l,sq(m).l);
 Link L;if(!link(z,p,D,m2,L))return 0;
 V A=direction(a),B=direction(b),E=turn(A,B);
 if(!clip(E.x,-S,S)||!clip(E.y,0,S))return 0;
 V F={L.c,-L.s};
 V v[16];v[1]={0,0};v[6]={0,D};v[0]=v[1]-F*L.x;v[5]=v[6]+F*L.y;
 V T=turn(V{D*B.y,1-D*B.x},A);
 if(mode==17){v[7]=rot(A);v[2]=T;}
 else {v[2]=v[6]-rot(A);v[7]=v[6]-T;}
 if(!clip(v[2].x)||!clip(v[7].x,-S,0))return 0;
 for(int j:{0,5,2,7})if(!clip(v[j].y,D.l-S,S))return 0;
 I low[100];int n=0;
 auto add=[&](I g){
  if(!clip(g,m2.l,S))return false;
  low[n++]=g;return true;
 };
 if(!add(sq(L.x))||!add(sq(L.y)))return 0;
 I g=sq(D-1)+4*D*sq(a),h=sq(D-1)+4*D*sq(b);
 if(!add(g)||!add(h))return 0;
 if(!add(sq(D*(B.y-A.y))+sq(1-D*(A.x+B.x))))return 0;
 for(int j:{0,5})for(int k:{2,7})if(!add(norm(v[j]-v[k])))return 0;
 v[9]=!start?(v[0]+v[1])*(I(1)/2)+rot(F)*rt(1-sq(L.x)/4):(v[5]+v[6])*(I(1)/2)-rot(F)*rt(1-sq(L.y)/4);
 for(int j:{0,1,2,5,6,7})if(j!=start&&j!=start+1&&!add(norm(v[9]-v[j])))return 0;
 if(ranktest(m2,low,n))return 0;
 for(int i:{start+1}){
  I len2=((i==1)==(mode==17))?h:g;
  if(!clip(len2,m2.l,S))continue;
  V d=v[i+1]-v[i],u=d*(1/rt(len2));if(!clip(u.x,-S,S)||!clip(u.y,-S,S))continue;
  v[10]=(v[i+1]+v[i])*(I(1)/2)+rot(u)*rt(1-len2/4);
  int t=n;bool ok=true;
  for(int j:{0,1,2,5,6,7,9})if(j!=i&&j!=i+1&&!add(norm(v[10]-v[j])))ok=false;
  if(ok&&!ranktest(m2,low,n)&&(dep<7||refine({-S/2,S/2},v,p,D,E,m2,low,n,dep+1)))return 1;
  n=t;
 }
 return 0;
}
long long ct[2];void go(Box box,int depth){
 if(!(test(box,depth))){ct[0]++;return;}
 if(depth>=cap){ct[1]++;return;}
 for(int i=0;i<16;i++){
  Box c=box;
  for(int j=0;j<4;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}


void run(){
 cap=18;I z(-S/2,S/2),w(S/128,415*S/1000),t(0,S/2);
 for(start=0;start<=5;start+=5)for(mode=17;mode<=26;mode+=9){
  ct[0]=ct[1]=extra=0;
  go({w,z,t,t},0);
  printf("start %d mark %d closed %lld open %lld additional bisections %lld\n",start,mode,ct[0],ct[1],extra);
  fflush(stdout);assert(!ct[1]);
 }
}

}
int main(){Adjacent::run();Opposite::run();Separated::run();}
