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


#include <bit>

bool room(I *u,V *a,V X,V Z,I r){
 I lows[7];copy(u,u+7,lows);
 sort(lows,lows+7,[](I a,I b){return a.l<b.l;});
 int count=0;
 for(int i=0;i<7;i++)for(int j=0;j<8;j++)for(int sign:{1,-1}){
     V W;
     try{W=meet(X,Z,lows[i],j<7?lows[j]:r,sign);}catch(reject&){continue;}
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
     if(++count>=10)return true;
 }
 return false;
}

bool six(I *u,V *a,I r){
 V reached[9];int c=0;
 for(int A=0;A<5;A++)for(int B=A+1;B<5;B++){
   for(int i=0;i<7;i++)for(int j=0;j<7;j++)for(int sign:{1,-1}){
     V W;
     try{W=meet(a[A],a[B],i<6?u[i]:r,j<6?u[j]:r,sign);}catch(reject&){continue;}
     I missing(S/65536,r.r);
     for(int t=0;t<7;t++){
        I v=norm(W-a[t]);
        bool viable=!apart(v,r);
        for(int g=0;g<6;g++)if(!apart(v,u[g]))viable=true;
        if(!viable){
          missing.l=max(missing.l,v.l);missing.r=min(missing.r,v.r);
          if(missing.l>missing.r)break;
        }
     }
     if(missing.l>missing.r)continue;
     L dx=W.x.r-W.x.l,dy=W.y.r-W.y.l;
     if(!(sq(I(dx,dx))+sq(I(dy,dy))<I(S/65536,S/65536)))return true;
     bool fresh=true;
     auto en=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
     for(int q=0;q<c;q++){
        V cover{en(W.x,reached[q].x),en(W.y,reached[q].y)};
        if(norm(cover-cover)<I(S/65536,S/65536)){
           reached[q]=cover;fresh=false;break;
        }
     }
     if(fresh){
        reached[c++]=W;if(c>=9)return true;
     }
   }
 }
 return false;
}
L ct[8];int name[20];
bool clique(unsigned *m,int k,unsigned w){
 if(k<=0)return true;
 while(popcount(w)>=k){
   int i=countr_zero(w);w&=w-1;
   if(clique(m,k-1,w&m[i])){name[k-1]=i;return true;}
 }
 return false;
}
int test(Box b,int dep,int mode){
 auto [x,y]=b;
 if(y<2*x)return 1;
 I r=1-x*y;
 if(4*r<1||r<sq(y)||r<sq(x))return 1;
 r.l=max(r.l,S/4);
 V a[7];int i=mode;
 a[i]={0,0};a[(i+1)%6]={x,0};a[(i+3)%6]={(x+y)/2,-l(x+y)};a[(i+4)%6]={(x-y)/2,-l(x+y)};
 a[6]={x/2,-rt(r-sq(x)/4)};
 a[4]=(a[0]+a[2])*I(S/2,S/2)-rot(a[2]-a[0])*rt(I(3)/4);
 if(!clip(a[4]))return 2;
 try{
    V d=a[4]-a[5];
    I q=clip(norm(d));if(q<sq(x*y))return 2;
    a[1]=a[2]-d*(x*y/q);
    if(!clip(a[1]))return 2;
 }catch(reject&){return 2;}
 I u[36];int n=0;
 for(int j=0;j<6;j++){
    int k=(j+1)%6;
    for(int t=0;t<7;t++)if(t!=j&&t!=k){
       I z=dot(rot(a[k]-a[j]),a[t]-a[j]);
       if(t==6&&j==(i+3)%6){if(z<0)return 3;}
       else if(I(0)<z)return 3;
    }
    u[n++]=norm(a[j]-a[k]);
 }
 for(int j=0;j<6;j++){
   if(j!=1&&apart(norm(a[j]-a[(j+2)%6]),r))return 3;
   if(j<3&&apart(norm(a[j]-a[j+3]),1))return 3;
   if(j!=i&&j!=(i+1)%6)u[n++]=norm(a[j]-a[6]);
 }
 u[n++]=norm(a[1]-a[3]);
 for(int j=0;j<n;j++)if(r<u[j]||65536*u[j]<1)return 3;
 if(many(u,n))return 4;
 unsigned m[36]={};
 for(int j=0;j<n;j++)for(int k=j+1;k<n;k++){
    if((j==2&&k==6&&i==2)||apart(u[j],u[k])||(k<6&&(j+k)%2==0))m[j]|=1u<<k;
 }
 if(clique(m,8,(1u<<n)-1))return 5;
 if(dep>=10&&clique(m,7,(1u<<n)-1)){
   I y[7]; for(int t=0;t<7;t++)y[t]=u[name[t]];
   if(!room(y,a,a[6],a[2],r))return 6;
 }else if(dep>=14&&clique(m,6,(1u<<n)-1)){
   I y[6];for(int t=0;t<6;t++)y[t]=u[name[t]];
   if(!six(y,a,r))return 7;
 }
 return 0;
}
void go(Box b,int dep,int mode){
 int r=test(b,dep,mode);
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
 for(int mode:{2,5}){
    fill(ct,ct+8,L(0));go({I(S/256,S/2),I(S/256,S)},0,mode);
    assert(!ct[0]);
    printf("mode %d:",mode);
    for(int i=0;i<8;i++)printf(" %ld",ct[i]);puts("");
 }
}
