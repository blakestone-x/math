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
bool bad(I *low,int n,I d2,I p){
 L upper=d2.r;
 L tiny=max({T,d2.l/16384,sq(p).l/4});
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

int kind,rev;
int test(Box box){
 auto [x,y,z,u]=box;
 bool same=kind==1||kind==3, special=kind==4;
 I v=y*z,w=z,t=x,s=x*y;
 if(rev){swap(v,w);swap(t,s);}
 if(same)u=0;
 if(special){v=x;w=y;u=z;t=2*u*(l(v)*l(u)-v*u/4);s=t*v/w;}
 I p=v*t;
 if(p.l*4>S)return 1;
 p.r=min(S/4,p.r);
 I d2=1-p,d=rt(d2);
 if(d<s||d<v||d<w||d<u||(!special&&d<t))return 1;
 s.r=min(s.r,d.r);
 V B{0,0},F{1,0},R{1-sq(u)/2,u*l(u)};
 I j=(v+t)/2,k=rt(1-sq(j)),g=(w+s)/2,h=rt(1-sq(g));
 V e{j,k},f=R*g-rot(R)*h;
 V P=e*v,Q=F-e*t,U=f*w,A=R-f*s;
 if(special){
   e={v/2,l(v)}; P=e*v;
   I b=(v-t)/2;
   Q=e*b-rot(e)*rt(d2-sq(b));
 }
 V sites[11]={B,F,P,Q,U,A,R};
 int m=same?6:7;
 // BP BU FQ RA PU PA QU QA; FR FU FA RP RQ
 I low[48]={sq(v),sq(w),special?norm(Q-F):sq(t),sq(s),norm(P-U),norm(P-A),norm(Q-U),norm(Q-A)};
 int n=8;
 if(!same){
  low[n++]=sq(u);low[n++]=norm(F-U);low[n++]=norm(F-A);
  if(!special)low[n++]=norm(R-P);
  low[n++]=norm(R-Q);
 }
 if(kind==0&&!(low[4]<d2||d2<low[4]))low[4]=sq(v);
 if(bad(low,n,d2,p))return 2;
 auto place=[&](int i,int j,V X){
   for(int a=0;a<m;a++)if(a!=i&&a!=j){
     I val=norm(X-sites[a]);
     if(kind==3&&i==4&&j==4&&a==3&&!(val<d2||d2<val))val=sq(v);
     low[n++]=val;
   }
   sites[m++]=X;
   return bad(low,n,d2,p);
 };
 V X=f*(w/2)+rot(f)*rt(d2-sq(w)/4);
 if(place(0,4,X))return 3;
 if(kind<=1){
   if(place(0,2,e*(v/2)-rot(e)*rt(d2-sq(v)/4)))return 4;
 }else{
   I r=low[2];
   V Y=special?(Q+F)*(I(1)/2)+rot(F-Q)*(rt(d2-r/4)/rt(r)):F-e*(t/2)+rot(e)*rt(d2-r/4);
   if(place(1,3,Y))return 4;

 }
 if(same){
   I r=box[3];
   V W=U+(A-U)*(1-sq(r)/2)+rot(A-U)*(r*l(r));
   if(place(4,4,W))return 4;
 }
 if(kind<=1){
   if(place(1,3,F-e*(t/2)+rot(e)*rt(d2-sq(t)/4)))return 4;
 }
 if(kind==3){
   if(place(0,2,e*(v/2)-rot(e)*rt(d2-sq(v)/4)))return 4;
 }
 if(special){
   if(place(6,5,R-f*(s/2)-rot(f)*rt(d2-sq(s)/4)))return 4;
 }
 return 0;
}
void run(Box box,int depth){
 int r=test(box);
 if(r||depth==11){totals[r]++;return;}
 int mvars=kind==4?3:4;
 for(int mask=0;mask<(1<<mvars);mask++){
  auto b=box;
  for(int k=0;k<mvars;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1);
 }
}
int main(){
 I a(S/256,S);
 for(kind=0;kind<5;kind++)for(rev=0;rev<(kind==4?1:2);rev++){
  fill(totals,totals+5,0);
  run({a,a,a,a},0);
  printf("chart %d flip %d open %lld bounds %lld hull %lld X %lld W %lld\n",kind,rev,totals[0],totals[1],totals[2],totals[3],totals[4]);fflush(stdout);
  assert(totals[0]==0);
 }
}
