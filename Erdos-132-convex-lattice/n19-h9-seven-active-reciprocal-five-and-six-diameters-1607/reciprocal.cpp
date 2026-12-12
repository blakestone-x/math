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
 for(int i=0;i<7;i++)for(int j=0;j<7;j++)for(int sign:{1,-1}){
     V W;
     try{W=meet(X,Z,lows[i],lows[j],sign);}catch(reject&){continue;}
     bool ok=true;
     for(int t=0;t<9;t++){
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
     for(int t=0;t<9;t++){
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
L ct[8];
V cw(V a,I h){return a*(1-sq(h)/2)-rot(a)*(h*l(h));}
I half(S/2,S/2);
int test(Box b,int dep,int mode){
 auto [x,y]=b;
 V a[9];I r;
 try{
 if(mode<=2){

   a[1]={0,0};a[4]={x/2,-l(x)};
   a[0]=a[4]+cw(a[1]-a[4],-y);
   a[3]=a[0]+cw(a[4]-a[0],-x);
   if(!clip(a[0])||!clip(a[3]))return 1;
   auto mirror=[](V t){return V{-t.x,t.y};};
   a[2]=mirror(a[0]);a[6]=mirror(a[3]);a[5]=mirror(a[4]);
   r=norm(a[3]);
   if(4*r<1||1<r)return 1;
   r.l=max(r.l,S/4);r.r=min(r.r,S);
 }else{
   r=1-x*y;
   if(4*r<1)return 1;
   r.l=max(r.l,S/4);
   if(r<sq(x)||r<sq(y))return 1;
   a[1]={0,0};a[2]={x,0};a[5]={(x+y)/2,-l(x+y)};a[6]={(x-y)/2,-l(x+y)};
   if(mode==3){
     a[0]=(a[2]+a[5])*half-rot(a[5]-a[2])*rt(I(3)/4);
     a[3]=meet(a[0],a[1],1,r,-1);
   }else{
     a[3]=a[6]*half+rot(a[6])*rt(I(3)/4);
     a[0]=meet(a[3],a[5],1,r,-1);
   }
   if(!clip(a[0])||!clip(a[3]))return 2;
   I q=clip(norm(a[0]));
   a[4]=a[0]*half+rot(a[0])*rt(I(1)/q-I(1)/4);
   if(!clip(a[4]))return 2;
 }
 for(int k:{7,8}){
    int i=k==7?6:2,j=(i+1)%7;
    I q=clip(norm(a[i]-a[j]));
    if(r<q)return 2;
    a[k]=(a[i]+a[j])*half-rot(a[j]-a[i])*rt(r/q-I(1)/4);
    if(!clip(a[k]))return 2;
 }
 }catch(reject&){return 2;}
 I u[36];int n=0;
 int order[]={0,1,2,7,3,4,5,6,8,0};
 for(int j=0;j<9;j++){
    int s=order[j],k=order[j+1];
    for(int t=0;t<9;t++)if(t!=s&&t!=k){
       if(I(0)<dot(rot(a[k]-a[s]),a[t]-a[s]))return 3;
    }
 }
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
   I z=norm(a[i]-a[j]);int e=10*i+j;
   if(e==3||e==4||e==14||e==15||e==26||(mode<=2&&e==25)){
      if(apart(z,1))return 3;
   }else if(e==5||e==13||e==16||(mode<=2&&e==24)||(mode>2&&e==25)||e==7||e==67||e==28||e==38||(mode==1&&e==78)||((mode==0||mode==3)&&e==2)||((mode==2||mode==4)&&e==36)){
      if(apart(z,r))return 3;
   }else{
      if(65536*z<1||r<z)return 3;
      u[n++]=z;
   }
 }
 if(many(u,n))return 4;
 if(dep<10)return 0;
 sort(u,u+n,[](I a,I b){return a.r<b.r;});
 I w[8];int k=0;
 for(int i=0;i<n;i++)if(!k||w[k-1]<u[i])w[k++]=u[i];
 if(k==7){
   if(!room(w,a,a[7],a[8],r))return 6;
 }else if(dep>=15&&k==6){
   if(!six(w,a,r))return 7;
 }
 return 0;
}
void go(Box b,int dep,int mode){
 int r=test(b,dep,mode);
 if(r||dep>=24){ct[r]++;return;}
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
 for(int mode:{0,1,2,3,4}){
    fill(ct,ct+8,L(0));go({I(S/256,S),I(S/256,S)},0,mode);
    
    assert(!ct[0]);
    printf("mode %d:",mode);
    for(int i=0;i<8;i++)printf(" %ld",ct[i]);puts("");fflush(stdout);
 }
}
