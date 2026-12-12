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
   if(rank[i]>=7||(LL(y[i].r)<<(2*(7-rank[i])))<S)return true;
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
#include <string>
#include <iostream>
L ct[5];
int G[9][9];
int X,Y,B,P,F,Q,t,seq[5][3],orientation=1;
I half(S/2,S/2);
bool slide(I *ranks,int n,V *a,int K,int O,int H,I t,int lev){
 int s=(H-O+9)%9<(K-O+9)%9?-orientation:orientation;
 V e=a[H]-a[O];
 V M=a[O]+e*(1-sq(t)*half)+rot(e)*(s*t*l(t));
 if(!clip(M))return false;
 for(int i=0;i<9;i++)if(i!=K&&i!=O){
   I val=norm(a[i]-M);
   if(val<I(S/16384,S/16384)||I(1)<val)return false;
   ranks[n++]=val;
 }
 if(many(ranks,n))return false;
 if(lev>=21)return true;
 L m=(t.l+t.r)/2;
 for(I j:{I(t.l,m),I(m,t.r)})if(slide(ranks,n-7,a,K,O,H,j,lev+1))return true;
 return false;
}
int test(Box b,int dep,int mode){
 I x=b[0],y=b[1],w=b[2];
 if(x<w||x<y)return 1;
 x.l=max({x.l,w.l,y.l});w.r=min(w.r,x.r);y.r=min(y.r,x.r);
 I ux=l(x),uy=l(y),uw=l(w);
 if(1<x*uy+y*ux)return 1;
 I p=2*y*w*(uy*uw+y*w/4);
 if(2*x<p||1<p)return 1;
 I t0=p/(2*x),h=t0*x/2+sq(ux);
 if(h<t0)return 1;
 I z=t0*rt(I(2)/(h+rt(sq(h)-sq(t0))));
 if(z.r<S/128||z.l>min(y.r,w.r))return 1;
 z.l=max(z.l,S/128);z.r=min({z.r,y.r,w.r});
 I uz=l(z);
 if(1<z*uw+w*uz)return 1;
 
 V a[9];a[X]={0,0};a[Y]={1,0};
 a[B]={1-sq(x)*half,x*ux};a[P]={1-sq(y)*half,-y*uy};
 a[F]={sq(z)*half,-z*uz};a[Q]={sq(w)*half,w*uw};
 try{
   auto rad=[&](int i,int j){return G[i][j]==2?I(1)+p:I(1);};
   for(int l=0;l<t;l++){
      auto [v,i,j]=seq[l];
      int sg=orientation*((j-i+9)%9<(v-i+9)%9?-1:1);
      V d=a[j]-a[i];I q=G[i][j]?rad(i,j):clip(norm(d));
      I h=(G[v][i]-G[v][j])*p/q;
      if(h.l>512*S||h.r<-512*S)return 2;
      h.l=max(h.l,-512*S);h.r=min(h.r,512*S);
      I z=rad(v,i)/q-sq((1+h)/2);
      if(z<0)return 2;
      a[v]=(a[i]+a[j])*half+d*(h*half)+rot(d)*(sg*rt(z));
      if(!clip(a[v]))return 2;
   }
 }catch(reject&){return 2;}
 bool seen[9]={};
 for(int z:{X,Y,B,P,F,Q})seen[z]=true;
 for(int i=0;i<t;i++){auto [v,b,c]=seq[i];if(G[v][c]&&seen[b]&&seen[c])seen[v]=true;}
 I u[36];int n=0;
 for(int j=0;j<9;j++){
    int i=(j+1)%9; if(!seen[i]||!seen[j])continue;
    for(int k=0;k<9;k++)if(k!=i&&k!=j&&seen[k]){
       if(I(0)<orientation*dot(rot(a[i]-a[j]),a[k]-a[j]))return 3;
    }
 }
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   if(!seen[i]||!seen[j])continue;
   I z=norm(a[i]-a[j]);
   if(G[i][j]){
      if(apart(z,G[i][j]==2?1+p:I(1)))return 3;
   }else{
      if(16384*z<1||1<z)return 3;
      u[n++]=z;
   }
 }
 u[n++]=sq(x);u[n++]=sq(y);u[n++]=sq(z);u[n++]=sq(w);
 if(!G[B][P])u[n++]=sq(x*uy+y*ux);
 if(!G[F][Q])u[n++]=sq(z*uw+w*uz);
 if(many(u,n))return 4;
 if(dep>=8){
   int K=mode==0?4:5,O=0,H=mode==0?5:4;assert(G[O][H]==2&&G[K][O]==2);
   assert(!seen[K]);
   for(int i=0;i<9;i++)if(i!=K)assert(seen[i]&&(i==O||!G[K][i]));
   if(!slide(u,n,a,K,O,H,I(0,S),0))return 4;
 }
 return 0;
}
void go(Box b,int dep,int mode){
 int r=test(b,dep,mode);
 if(r||dep>=20){ct[r]++;return;}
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
 int mode=0;
 string g,m,r;
 while(cin>>g>>m>>r>>t){
    for(auto &h:G)fill(h,h+9,0);
    for(auto a:{g,m})for(int i=0;i<int(a.size());i+=2){
      int j=a[i]-48,k=a[i+1]-48;G[j][k]=G[k][j]=(a==g?2:1);
    }
    X=r[0]-48;Y=r[1]-48;B=r[2]-48;P=r[3]-48;F=r[4]-48;Q=r[5]-48;
    for(int i=0;i<t;i++){
       cin>>r;
       for(int j=0;j<3;j++)seq[i][j]=r[j]-48;
    }
    fill(ct,ct+5,L(0));
    for(int i=0;i<2;i++){
      for(int j=0;j<2;j++){
         go({I(S/128,S),I(S/128,S),I(S/128,S)},0,mode);
         swap(B,P);swap(F,Q);orientation=-orientation;
      }
      swap(X,Y);swap(B,F);swap(P,Q);
    }
    printf("mode %d:",mode++);
    for(int i=0;i<5;i++)printf(" %ld",ct[i]);
    puts("");fflush(stdout);assert(!ct[0]);
 }
 assert(mode==2);
}
