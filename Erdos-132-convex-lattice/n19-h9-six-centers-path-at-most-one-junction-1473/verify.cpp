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
bool spare(V *v,I m,I *R){
 R[6]=1;
 int count=1; // permit one circumcenter
 auto admit=[&](V Y,int mask){
    I missing(sq(m).l,S);
    for(int j=0;j<12;j++)if(!absent(j)){
      I g=norm(Y-v[j]);
      bool site=j>=5&&j!=9,hit=false;
      if(!((mask>>j)&1)){
       for(int k=0;k<(site?6:7);k++)if(g.l<=R[k].r&&R[k].l<=g.r)hit=true;
      }
      if(!hit&&!clip(missing,g.l,g.r))return false;
    }
    return true;
 };
 // A,B are base, P the remaining
 for(int i=0;i<3;i++){
   int j=(i+1)%3,k=(i+2)%3;
   V A=v[i],B=v[j],P=v[k],u=B-A;
   I t=norm(u);if(!clip(t,sq(m).l,2*S))continue;
   I h=rt(t);if(!clip(h,m.l,2*S))continue;
   V d=u*(I(1)/h),e=rot(d);
   if(!clip(d.x,-S,S)||!clip(d.y,-S,S))continue;
   for(int r=0;r<7;r++){
     for(int l=0;l<7;l++){
       I x=(t+R[r]-R[l])/(2*h),y=R[r]-sq(x);
       if(y.r<0)continue;
       for(int s:{-1,1})if(admit(A+d*x+e*(s*rt(y)),i?1<<k:0)&&++count>=8)return true;
     }
     V mid=(A+B)*(I(1)/2),z=P-mid;
     I x=d.x*z.x+d.y*z.y,y=R[r]-sq(x);
     if(y.r<0)continue;
     for(int s:{-1,1})if(admit(P-d*x+e*(s*rt(y)),(1<<i)|(1<<j))&&++count>=8)return true;
   }
 }
 return false;
}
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
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I det(V a,V b){return a.x*b.y-a.y*b.x;}
bool sup(V *v,I D,V N,int a,int dep,I x,I y){
 V u{x,y};
 I n=norm(u); if(!clip(n,S,S))return false;
 V T=v[a]+u*D;
 if(dot(T-v[11],N).r<0)return false;
 if(norm(T-v[6]).l>S||norm(T-v[11]).l>S)return false;
 I d2=sq(D);
 for(int i:{0,1,2,3,4,9})if(i!=a){
  I q=norm(T-v[i]);
  if(q.l>d2.r||(q.l>S&&q.r<d2.l))return false;
 }
 if(!dep)return true;
 L mx=(x.l+x.r)/2,my=(y.l+y.r)/2;
 for(I xx:{I(x.l,mx),I(mx,x.r)})for(I yy:{I(y.l,my),I(my,y.r)})if(sup(v,D,N,a,dep-1,xx,yy))return true;
 return false;
}
bool out(V *v,I D){
 V N=v[11]-v[6];
 for(int i:{0,1,2,3,4,9})if(dot(v[i]-v[11],N).r>=0)return true;
 if(det(v[11]-v[4],N).l<=0||det(N,v[11]-v[9]).l<=0)return true;
 for(int i:{4,9})if(sup(v,D,N,i,12,{-S,S},{-S,S}))return true;
 return false;
}
bool extra(V *v,I D,I m,I*lows,int n){
 if(!boundary(v)||(gap==45&&!out(v,D)))return false;
 I R[8];L last=-1;
 for(int i=0;i<7;i++){
   int t=-1;
   for(int j=0;j<n;j++)if(lows[j].l>last&&(t<0||lows[j].r<lows[t].r))t=j;
   if(t<0)return i<6||D.r-D.l>2000000||spare(v,m,R);
   R[i]=lows[t];last=R[i].r;
 }
 R[7]=1;
 I q=v[1].x;
 int count=0;
 for(I a:R)for(I b:R){
   I x=(sq(q)+a-b)/(2*q),y=a-sq(x);
   if(y.r<0)continue;
   for(int s:{-1,1}){
    V Y{x,s*rt(y)};bool ok=true;
    for(int t=2;t<12;t++)if(!absent(t)){
      I g=norm(Y-v[t]);
      bool site=t>=5&&t!=9,hit=false;
      for(int k=0;k<(site?7:8);k++)if(g.l<=R[k].r&&R[k].l<=g.r)hit=true;
      if(!hit){ok=false;break;}
    }
    if(ok&&++count>=8)return true;
   }
 }
 return false;
}
bool more(V *v,I D,I m,I*lows,int n,I z,int dep){
 int n0=n;trials++;
 I m2=sq(m),r=sq(z)*2;
 v[9]=v[2]*r+rot(v[2])*(2*z*rt(1-sq(z)));
 I x=sq(2*D*z);if(!clip(x,m2.l,S))return false;
 for(int i=0;i<9;i++)if(i!=2&&!absent(i)){
   I g=i==0?x:norm(v[9]-v[i]);
   if(!clip(g,m2.l,S))return false;
   if(i>=5||g.r<S)lows[n++]=g;
 }
 if((gap==45||norm(v[4]).r<S)&&norm(v[2]-v[1]).r<S&&norm(v[2]-v[4]).r<S&&norm(v[1]-v[9]).r<S&&norm(v[3]-v[9]).r<S)return false;
 if(!absent(10)&&!flank(v[9],v[0],v[2],D,m,v[10]))return false;
 if(!absent(11)&&!junction(v[4],v[9],m,v[11]))return false;
 for(int i=10;i<=11;i++)if(!absent(i))for(int j=0;j<i;j++)if(j!=9&&j!=(i==10?0:4)&&!absent(j)){
   I g=norm(v[i]-v[j]);
   if(!clip(g,m2.l,S))return false;
   lows[n++]=g;
 }
 assert(n<=52);
 if(ranktest(m2,lows,n))return false;
 if(!dep)return extra(v,D,m,lows,n);
 L mid=(z.l+z.r)/2;
 return more(v,D,m,lows,n0,{z.l,mid},dep-1)||more(v,D,m,lows,n0,{mid,z.r},dep-1);
}
int test(Box box,int depth){
 auto [D,a,q,c]=box;
 I r=D-1,m(0,gap==45?S/2:(r*I(50)/43).r);
 if(!clip(m,S/128,S/2))return 1;
 I m2=sq(m);
 V v[12]{};
 if(!clip(q,m.l,S))return 1;
 V A=dir(a),B,T;
 if(gap==45){
 I h4=(sq(D)-1+sq(q))/(2*D*q);if(!clip(h4))return 1;
 T={h4,rt(1-sq(h4))};
 }else T=dir(c);
 I h=q/(2*D);
 if(!clip(h))return 1;
 B={h,rt(1-sq(h))};
 if(B.y.r<A.y.l||A.x.r<B.x.l)return 1;
 v[1]={q,0}; v[2]=A*D;v[3]=B*D;
 v[4]=v[1]+V{-T.x,T.y}*D;
 I lows[52];int n=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
   if((i==0&&(j==2||j==3))||(i==1&&(j==4||j==3)))continue;
   I g=norm(v[j]-v[i]);
   if(!clip(g,m2.l,S))return 1;
   if(g.r<S)lows[n++]=g;
 }


 if(!absent(7)&&!flank(v[2],v[3],v[0],D,m,v[7]))return 1;
 if(!absent(8)&&!flank(v[3],v[4],v[1],D,m,v[8]))return 1;
 if(!absent(6)&&!junction(v[1],v[2],m,v[6]))return 1;
 if(!absent(5)&&!flank(v[0],v[1],v[3],D,m,v[5]))return 1;
 for(int i=5;i<10;i++)for(int j=0;j<i;j++){
  if(i==9||absent(i)||absent(j))continue;
  if(j==i-5||j==(i-4)%5)continue;
  I g=norm(v[j]-v[i]);
  if(!clip(g,m2.l,S))return 1;
  lows[n++]=g;
 }
 assert(n<=32);

 if(ranktest(m2,lows,n))return 2;
 if(depth>=(gap==45?6:7)&&!more(v,D,m,lows,n,{S/512,S/2},depth+1))return 3;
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
 for(int mm:{54,51,58,43,39,23,57,53,45}) {gap=mm;
  cap=gap==45?14:12;dims=gap==45?3:4;
  I s(0,S*708/1000);
  Box box{I(S,S*1415/1000),s,I(S/128,S),s};
  for(auto &c:ct)c=0;
  trials=0;go(box,0);
  printf("gap %d bounds %lld rank %lld extension %lld open %lld trials %lld\n",gap,ct[1],ct[2],ct[3],ct[0],trials);
  total+=ct[1]+ct[2]+ct[3];
  fflush(stdout);
 }
 printf("total leaves %lld\n",total);
}
