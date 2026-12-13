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
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
using Box=array<I,4>;


I l(I x){return rt(1-sq(x)/4);}

long long totals[5];
constexpr L T=S/65536;
bool bad(I *low,int n,I d2){
 assert(n>0&&n<=40);
 L upper=d2.r;
 L tiny=max(T,d2.l/16384);
 for(int i=0;i<n;i++){
  low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,d2.r);
  if(low[i].l>low[i].r)return true;
  upper=min(upper,low[i].r);
 }
 for(int j=1;j<7;j++){
  L u=min(d2.r,4*upper);
  for(int i=0;i<n;i++)if(low[i].l>upper)u=min(u,low[i].r);
  upper=u;
 }
 if(upper*4<d2.l)return true;
 for(int i=0;i<n;i++)if(low[i].l>upper)return true;
 return false;
}


int mode,dual,type,crown;
int test(Box box,int depth){
 auto [a,g,r,c]=box;
 I s=dual?I(0):r;
 I x=g*(1+s),y=g*(1-s);
 I p=a*I(min(x.l,y.l),min(x.r,y.r));
 if(p.l>31*S/100)return 1;
 I d2=1-p;
 d2.l=max(d2.l,69*S/100);
 I d=rt(d2);
 if(d<a||d<g||d<c)return 1;
 I fx=(a+x)/2,qx=(a+y)/2;
 if(fx.l>S||qx.l>S)return 1;
 I L1=rt(1-sq(fx)),L2=rt(1-sq(qx)),den=L1+L2;
 if(den.r<S/2)return 1;
 den.l=max(den.l,S/2);
 I h=s*(a+g)/den,b2=sq(g)*(1+sq(h));
 if(d2<b2)return 1;b2.r=min(b2.r,d2.r);
 I ld=rt(d2-sq(a)/4);
 I Z1=rt((d2-b2/4)/(1+sq(h)));
 V B{0,0},P{a,0},F{fx,-L1},Q{a-qx,-L2};
 V X{a/2,-ld},Y{a/2+g*s/2-h*Z1,-den/2+Z1};
 auto nx=[&](I x,I L){return sq(x)/4+sq((p-a*x/2-sq(x)/4)/(L+ld));};

 I low[48]={sq(a),b2, dual?sq(a):1-a*I(max(x.l,y.l),max(x.r,y.r))};
 auto turn=[](V h,I v){return h*(1-sq(v)/2)+rot(h)*(v*l(v));};
 V E=turn(F,c);
 I c2=sq(c), ct=c*l(c);
 low[3]=c2;
 low[4]=1-a*x + a*(fx*c2-2*L1*ct);
 low[5]=b2 + (1-(a*y+b2)/2)*c2 + 2*g*(L1+h*fx)*ct;
 V H=mode?Y:X;
 if(mode){
   I f=rt(1+sq(h)),b=g*f,l=rt(d2-b2/4);
   auto ny=[&](I u){
      return sq(u)/4+sq((p-b*u/2-sq(u)/4)/(rt(1-sq((b+u)/2))+l));};
   low[6]=ny(a*(1-s)/f);low[7]=ny(a*(1+s)/f);
   I m=(low[6]+p)/2;
   low[8]=d2+m*c2-2*ct*rt(low[6]-sq(m));
 }else{
   low[6]=nx(x,L1);low[7]=nx(y,L2);
   V D{x/2,(a*x/2+sq(x)/4-p)/(L1+ld)};
   low[8]=norm(D-F*(c2/2)+rot(F)*ct);
 }
 if(bad(low,9,d2))return 1;
 auto add=[&](V a,V b,I f2)->V{
  I f=rt(f2);f.l=max(S/256,f.l);f.r=max(f.r,f.l);
  V O=(a+b)*(I(1)/2)+rot(a-b)*(rt(d2-f2/4)/f);
  for(I *s:{&O.x,&O.y}){s->l=clamp(s->l,-S,S);s->r=clamp(s->r,-S,S);}
  return O;
 };
 V A;
 if(crown==2) A=type?add(Q,B,1-a*y):add(P,E,low[4]);
 else{
    V M=crown ? (type?B:E) : (type?Q:P);
    V N=crown ? (type?E:B) : (type?P:Q);
    A=M+turn((N-M)*d,crown?r:-r);
 }
 low[9]=norm(A-F);low[10]=norm(A-H);
 low[11]=norm(A-(type?P:Q));low[12]=norm(A-(type?E:B));
 int n=13;
 if(crown!=2){
    low[n++]=norm(A-(crown?(type?Q:P):(type?B:E)));
    low[crown?12:11]=sq(d-1)+d*sq(r);
 }
 if(bad(low,n,d2))return 2;
 V U=add(type?P:Q,A,low[11]),Z=add(A,type?E:B,low[12]);
 for(V r:{B,E,F,type?Q:P})low[n++]=norm(U-r);
 for(V r:{P,F,Q,type?B:E})low[n++]=norm(Z-r);
 low[n++]=norm(U-H);low[n++]=norm(Z-H);low[n++]=norm(U-Z);
 return bad(low,n,d2)?3:0;
}
constexpr int lim=18;
void run(Box box,int depth){
 int r=test(box,depth);
 if(r||depth==lim){totals[r]++;return;}
 bool three=dual&&crown==2;
 for(int mask=0;mask<(three?8:16);mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   if(three&&k==2)continue;
   L m=(b[k].l+b[k].r)/2;
   if(mask>>(three&&k==3?2:k)&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}

int main(){
 for(int job=0;job<4;job++)for(type=0;type<2;type++)for(mode=0;mode<=1;mode++){
   dual=job<3; crown=min(job,2);
   fill(totals,totals+5,0);
   I a(S/256,S);
   run({a,I(0,S),job==3?I(-S,S):job==2?I(0):I(0,S),a},0);
   printf("job %d type %d mode %d open %lld bounds %lld hull %lld flanks %lld\n",job,type+1,mode,totals[0],totals[1],totals[2],totals[3]); fflush(stdout);
   assert(!totals[0]);
 }
}
