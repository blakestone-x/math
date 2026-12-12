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
constexpr int N=40;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 bool check(int n){
  unsigned long long bits=0;
  for(int i=0;i<n;i++){
   unsigned long long g=graph[i];
   for(int j=0;j<n;j++)if(M[j]<M[i])g|=(1ull<<j);
   graph[i]=g;
   bits|=g;
  }
  // At least one edge already. Six more give eight ordered lengths.
  for(int k=0;k<6;k++){
   unsigned long long mask=0;
   while(bits){
    int i=__builtin_ctzll(bits);
    mask|=graph[i];bits&=bits-1;
   }
   if(!mask)return false;
   bits=mask;
  }
  return bits;
 }
};

int filter(Test &q,int N0){
 I *m=q.M;
 for(int i=0;i<N0;i++)if(16384*m[i]<I(1)||I(1)<m[i])return 1;
 if(q.check(N0))return 2;
 int l[N]{};
 for(int round=0;round<8;round++){
  bool progress=false;
  for(int i=0;i<N0;i++)for(int j=0;j<N0;j++){
   if(!(q.graph[j]>>i&1))continue;
   int gap=1;
   if(m[i].r>=0)while(gap<7 && (LL(m[i].r)<<(2*gap))<m[j].l)gap++;
   if(l[j]<l[i]+gap){l[j]=l[i]+gap;progress=true;if(l[j]>=7)return 3;}
  }
  if(!progress)break;
  for(int i=0;i<N0;i++)if((LL(max(L(0),m[i].r))<<(2*(7-l[i])))<S)return 3;
 }

 return 0;
}
template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}

using Box=array<I,3>;
int which,rel;
V sites[12];
I l(I z){return rt(1-sq(z)/4);}
I low,D0;
bool fresh;
bool aux(Test& q,int n,int last,int center,int more,I g,int depth){
 V C=sites[center],D=sites[center<3?center+3:center-3]-C;
 I L0=(rel==1?I(1):D0);
 assert(L0.l>0);
 V W=C+(D*(1-sq(g)/2)+rot(D)*(g*l(g)))*(I(1)/L0);
 Test t=q;
 int first=n;
 for(int i=0;i<last;i++)if(i!=center){
    I y=norm(W-sites[i]);
    if(y<low||16384*y<1||1<y)return false;
    assert(n<N); t.M[n++]=y;
 }
 if(filter(t,n))return false;
 if(!depth){
   if(more<0){
     if(rel==3&&last==8&&fresh){sites[last]=W;return aux(t,n,last+1,2,-1,I(-S,S),13);}
     return true;
   }
   sites[last]=W;
   return aux(t,n,last+1,more,-1,I(-S,S),13);
 }
 L r=(g.l+g.r)/2;
 return aux(t,first,last,center,more,I(g.l,r),depth-1)||aux(t,first,last,center,more,I(r,g.r),depth-1);
}
int test(Box box,int depth){
 auto [h,u,v]=box;
 I a=h,b=h*u*v,c=h*u,d=h*v;
 if(which==1)swap(a,b);
 if(which==2||which==3){swap(a,c);swap(b,d);}
 if(which==3)swap(c,d);
 I p=a*b;if((rel==3&&1<6*p)||21<100*p||2*a<b||128*h*u*v<1)return 1;
 I D=rt(1+p),t=(a+b)/(2*D),w=(c+d)/(2*D),r=rt(1-sq(a-b)/4)/D,z=rt(1-sq(c-d)/4)/D;
 D0=D; V e{t,r},f{w,-z},P{0,0},Q{D,0},B=e*a,F=Q-e*b,G=f*c,H=Q-f*d;
 auto l=[](I x){return rt(1-sq(x)/4);};

 V X=P+e*(a/2)-rot(e)*l(a),Y=Q-e*(b/2)+rot(e)*l(b),U=P+f*(c/2)+rot(f)*l(c);
 Test q;I *s=q.M;int n=0;
 low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 for(I x:{a,b,c,d})s[n++]=sq(x);
 for(V x:{B-G,B-H,F-G,F-H,F-X,Q-X,G-X,H-X})s[n++]=norm(x);
 // 0 XXX,1 X.X,2 XX.,3 X..
 if(rel==0||rel==1)for(V x:{B-Y,P-Y,G-Y,H-Y,X-Y})s[n++]=norm(x);
 if(rel==0||rel==2)for(V x:{B-U,Q-U,F-U,H-U,X-U})s[n++]=norm(x);
 if(rel==0)s[n++]=norm(Y-U);
 for(int i=0;i<n;i++)if(s[i]<low)return 1;
 if(int j=filter(q,n))return j;
 if(depth>=7&&rel){
   sites[0]=B;sites[1]=P;sites[2]=G;sites[3]=F;sites[4]=Q;sites[5]=H;sites[6]=X;
   int last=7;
   if(rel==0||rel==1)sites[last++]=Y;
   if(rel==0||rel==2)sites[last++]=U;
   fresh=depth>=13; int center[]={5,2,4,4},more[]={-1,-1,3,3};
   if(!aux(q,n,last,center[rel],more[rel],I(-S,S),depth+2))return 4;
 }
 return 0;
}
int third(Box box,int depth){
 auto [a,b,g]=box;
 I p=a*b;
 if(43<250*p||2*a<b)return 1;
 I D=rt(1+p);D0=D;
 low=sq(p/(rt(1+p-I(1)/4)+rt(1-I(1)/4)));
 I u=(p/g+g)/(2*D);if(1<u)return 1;u.r=min(S,u.r);
 V B{},P{a,0},F{(a+b)/2,-l(a-b)},Q{(a-b)/2,-l(a-b)};
 V X{a/2,-l(a)},v=(F*u-rot(F)*rt(1-sq(u)))*(I(1)/D);
 V A=v*g,Z=A*(I(1)/2)+rot(v)*l(g);
 Test q;int n=0;
 for(V x:{A,P,F-Q,F-X,A-P,A-Q,A-X,X-Z,F-Z,P-Z,Q-Z}){
    q.M[n++]=norm(x);
 }
 if(int r=filter(q,n))return r;
 if(depth>=6){
   sites[0]=B;sites[1]=P;sites[2]=A;sites[3]=F;sites[4]=Q;sites[5]=Z;sites[6]=X;
   if(!aux(q,n,7,3,4,I(-S,S),depth+2))return 4;
 }
 return 0;
}

int main(){
 for(rel=0;rel<5;rel++)for(which=0;which<(rel==4?1:4);which++){
   long long ct[5]{};
   if(rel<4)run(Box{I(S/128,S),I(0,S),I(0,S)},0,14,test,ct);
   else run(Box{I(S/128,S),I(S/128,S),I(S/128,S)},0,15,third,ct);
   printf("%d %d: %lld %lld %lld %lld %lld\n",rel,which,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
   assert(ct[0]==0);
 }
}
