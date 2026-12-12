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

int gap;
bool absent(int t){
 int k=t>=5&&t<=8?t-5:t==10?5:t==11?4:-1;
 return k>=0&&(gap>>k&1);
}
int cap,dims;
bool clip(I &x,L lo=0,L hi=S){
 x.l=max(x.l,lo);x.r=min(x.r,hi);return x.l<=x.r;
}
V dir(I s){return {1-2*sq(s),2*s*rt(1-sq(s))};}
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

bool flank(V a,V b,V P,I D,I m,V &X) {
 I f=norm(b-a)/4;if(!clip(f,0,S/4))return false;
 I l=rt(sq(D)-f);
 I t=(sq(D)-1)/(l+rt(1-f));if(!clip(t,m.l,S))return false;
 X=P+(a+b-P*2)*(t/(2*l));return true;
}
bool junction(V U,V T,I m,V &X){
    V d=T-U;
    I d2=norm(d);
    if(!clip(d2,sq(m).l,S))return false;
    I len=rt(d2);if(!clip(len,m.l,S))return false;
    V p=rot(d)*(I(1)/len); if(!clip(p.x,-S,S)||!clip(p.y,-S,S))return false;
    X=(U+T)*(I(1)/2)+p*rt(1-d2/4);
    return true;
}
long long trials=0;
bool boundary(V *v){
 int C[]={0,1,2,3,4,9};
 for(int j=0;j<6;j++){
   V a=v[C[j]],b=v[C[(j+1)%6]],d=b-a;
   L hi=rt(norm(d)).r;
   bool witness=false;
   for(int i:C){
    V t=v[i]-a;
    if((d.x*t.y-d.y*t.x).l>hi)witness=true;
   }
   if(!witness)for(int i:C)for(int k:C)if(i<k){
      V t=(v[i]+v[k])*(I(1)/2)-a;
      I radius2=1-norm(v[i]-v[k])/4;
      if((d.x*t.y-d.y*t.x).l>rt(norm(d)*radius2).r)witness=true;
   }
   if(!witness)return true;
 }
 return false;
}

int mode,site;
long long singles;
bool single(V *v,int i,int r,I D,I m,I*lows,int n,I w,int dep){
 singles++;
 int n0=n;
 V dir0=(v[r]-v[i])*(I(1)/D);
 V u=dir(w),Y=v[i]+dir0*u.x+rot(dir0)*u.y;
 for(int h=0;h<12;h++)if(h!=i&&!absent(h)){
  I g=norm(Y-v[h]);
  if(!clip(g,sq(m).l,S))return false;
  lows[n++]=g;
 }
 if(ranktest(sq(m),lows,n))return false;
 if(!dep)return true;
 L mid=(w.l+w.r)/2;
 return single(v,i,r,D,m,lows,n0,{w.l,mid},dep-1)||single(v,i,r,D,m,lows,n0,{mid,w.r},dep-1);
}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I det(V a,V b){return a.x*b.y-a.y*b.x;}
bool need(V*v,int a,int b,int i,int X){
 V c=v[a],d=v[b],t=v[X];
 V N=rot(c-d);
 int q=i==4?9:i+1;
 return dot(t-c,N).l>0&&det(t-v[i],N).l>0&&det(N,t-v[q]).l>0;
}
bool leaf(V*v,I D,I m,int ia,int ib,int ic,int sg,bool unit){
 V A=v[ia],B=v[ib];I x=norm(B-A);
 if(!clip(x,sq(m).l,S))return false;
 I h=rt(x);if(!clip(h,m.l,S))return false;
 I z=(x+sq(D)-1)/(2*h),y=sq(D)-sq(z);
 if(y.r<0)return false;
 V u=(B-A)*(I(1)/h);
 V T=A+u*z+rot(u)*(sg*rt(y));
 I g=norm(T-v[ic]);
 if(unit)return clip(g,S,S);
 return g.l<=S||clip(g,sq(D).l,sq(D).r);
}
bool special(V*v,I D,I m){
 if(site==4){
   if(leaf(v,D,m,4,3,9,-1,true))return true;
   V W;
   if(!junction(v[1],v[2],m,W))return false;
   return norm(W-v[11]).l<=S;
 }
 if(leaf(v,D,m,4,3,9,-1,false)||leaf(v,D,m,9,0,4,1,false))return true;
 V W,T;
 if(!junction(v[4],v[9],m,W))return false;
 if(norm(W-v[6]).l>S)return false;
 if(junction(v[1],W,m,T)&&norm(T-v[2]).l<=S)return true;
 if(junction(W,v[1],m,T)&&norm(T-v[2]).l<=S)return true;
 return false;
}
int test(Box box,int depth){
 auto [D,q,z,c]=box;
 I r=D-1,m(S/128,S*316/1000);
 if(site!=1&&site!=4&&!clip(m,S/128,(r*I(50)/43).r))return 1;
 if(!clip(q,m.l,S))return 1;
 I m2=sq(m);
 V v[12]{};
 I h=(sq(D)-1+sq(q))/(2*D*q); if(!clip(h))return 1;
 I s=q/(2*D); if(!clip(s))return 1;
 V T={h,rt(1-sq(h))};
 v[1]={q,0};
 v[3]=V{s,rt(1-sq(s))}*D;
 v[4]=v[1]+V{-T.x,T.y}*D;
 v[2]=mode?(v[4]*(D/2)-rot(v[4])*rt(1-sq(D)/4))*D:T*D;
 v[9]=v[2]*(2*sq(z))+rot(v[2])*(2*z*rt(1-sq(z)));
 I x=sq(2*D*z);if(!clip(x,m2.l,S))return 1;
 int C[]={0,1,2,3,4,9};
 I lows[52];int n=0;
 for(int i:C)for(int j:C)if(i<j){
  if((i==0&&(j==2||j==3))||(i==1&&(j==3||j==4))||(i==2&&j==9))continue;
  I g=i==0&&j==9?x:norm(v[i]-v[j]);
  if(!clip(g,m2.l,S))return 1;
  if(g.r<S)lows[n++]=g;
 }
 if(norm(v[1]-v[9]).r<S&&norm(v[3]-v[9]).r<S&&norm(v[2]-v[mode?1:4]).r<S)return 1;
 if(!absent(7)&&!flank(v[2],v[3],v[0],D,m,v[7]))return 1;
 if(!absent(8)&&!flank(v[3],v[4],v[1],D,m,v[8]))return 1;
 if(!absent(6)&&!junction(v[1],v[2],m,v[6]))return 1;
 if(!absent(5)&&!flank(v[0],v[1],v[3],D,m,v[5]))return 1;
 if(!absent(10)&&!flank(v[9],v[0],v[2],D,m,v[10]))return 1;
 if(!absent(11)&&!junction(v[4],v[9],m,v[11]))return 1;
 int slot=site==4?11:site==5?10:site+5;
 for(int i=0;i<6;i++)if(i!=site&&i!=(site+1)%6){
  I g=norm(v[C[i]]-v[slot]);
  if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 if(ranktest(m2,lows,n))return 2;
 if(!boundary(v))return 1;
 if(site==1&&need(v,4,9,1,6))return 1;
 if(site==4&&norm(v[3]-v[9]).r<S)return 1;
 if(site==4&&need(v,1,2,4,11)&&!leaf(v,D,m,4,3,9,-1,false)&&!leaf(v,D,m,9,0,4,1,false))return 1;
 if((site==1||site==4)&&!mode&&norm(v[1]-v[9]).r<S&&norm(v[2]-v[4]).r<S&&!special(v,D,m))return 1;
 int P[]={2,3,0,1,1,2};
 if(depth>=9)for(int i=0;i<6;i++)if(i!=site&&i!=(site+1)%6){
  if(!single(v,C[i],P[i],D,m,lows,n,{-S/2,S/2},depth+1))return 3;
 }
 return 0;
}
long long ct[4];
void go(Box box,int depth){
 int t=test(box,depth);if(t||depth>=cap){ct[t]++;return;}
 for(int i=0;i<(1<<dims);i++){
  Box c=box;
  for(int j=0;j<dims;j++){
   L mid=(box[j].l+box[j].r)/2;
   if(i>>j&1)c[j].l=mid;else c[j].r=mid;
  }
  go(c,depth+1);
 }
}
int main(){
 long long total=0;
 for(mode=0;mode<=1;mode++)for(site=0;site<6;site++){
   if(mode&&site==4)continue;

   gap=63^(1<<site);
   cap=15;dims=3;
   Box box{I(S,S*1415/1000),I(S/128,S),I(S/512,S/2),I(0)};
   for(auto& c:ct)c=0;
   singles=0;go(box,0);
   printf("mode %d site %d bounds %lld rank %lld extension %lld open %lld singles %lld\n",mode,site,ct[1],ct[2],ct[3],ct[0],singles);
   total+=ct[1]+ct[2]+ct[3];fflush(stdout);
 }
 printf("total leaves %lld\n",total);
}
