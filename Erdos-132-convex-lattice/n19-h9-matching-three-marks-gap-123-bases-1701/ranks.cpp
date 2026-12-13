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
constexpr int N=24;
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
int mode;
long long ext[5];
bool outside(Test &q,V *sites,V U,int nlow){
 int order[23];
 for(int i=0;i<nlow;i++)order[i]=i;
 sort(order,order+nlow,[&](int a,int b){return q.M[a].r<q.M[b].r;});
 I lows[7];
 int k=0;
 for(int ii=0;ii<nlow;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<7||lows[0].l<=0)return true;
 auto viable=[&](I a,bool high){
    for(I x:lows)if(!(a<x||x<a))return true;
    return high&&!(a<1||1<a);
 };
 int n=0;
 I base=rt(q.M[4]);
 if(base.l<=0)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+q.M[4])/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V W=sites[4]+V{sig*x,h};
       if(!viable(norm(W-U),false))continue;
       bool ok=true;
       for(int i:{0,1,2,3,6})if(!viable(norm(W-sites[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=7)return true;
    }
 }
 return false;
}
bool extra(Test const &q,V *sites,V U,I p,I z,int depth){
 I c=1-sq(z)/2,s=z*rt(1-sq(z)/4);
 V E=sites[6],u=sites[0]-E;
 V A=E+(u*c+rot(u)*s)*rt(1+p);
 Test t=q;
 for(int i=0;i<7;i++){
  I r=norm(A-(i==6?U:sites[i]));
  if(1<r||16384*r<1)return false;
  t.M[16+i]=r;
 }
 if(t.check(23))return false;
 if(depth==0)return outside(t,sites,U,23);
 L a=(z.l+z.r)/2;
 return extra(t,sites,U,p,I(z.l,a),depth-1)||extra(t,sites,U,p,I(a,z.r),depth-1);
}
bool pos(Test &q,V *sites,V w,I p,I z,int depth){
 I c=1-sq(z)/2,s=z*rt(1-sq(z)/4);
 V U=sites[6]+(w*c+rot(w)*s);
 Test t=q;
 for(int i=0;i<6;i++){
     I x=norm(U-sites[i]);
     if((mode==2 && i==2)||(mode==4 && i==1)){
        if(x<1||1<x){ext[1]++;return false;}
        t.M[10+i]=t.M[0]; // fixed duplicate BP, not a low UF or UP
        continue;
     }
     if(16384*x<1||1<x){ext[1]++;return false;}
     t.M[10+i]=x;
 }
 if(t.check(16)){ext[2]++;return false;}
 if(!depth){
   if(!outside(t,sites,U,16)){ext[4]++;return false;}
   if(mode==4&&!extra(t,sites,U,p,I(-S,S),15)){ext[3]++;return false;}
   ext[0]++;return true;
 }
 L a=(z.l+z.r)/2;
 return pos(t,sites,w,p,I(z.l,a),depth-1)||pos(t,sites,w,p,I(a,z.r),depth-1);
}
int test(Box box,int depth){
 auto [a,b,h]=box;
 I p=a*b,D=rt(1+p);if(335<1000*p)return 1;
 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 I f=sq(b)*(I(1)/4+sq(tx)),g=sq(a)*(I(1)/4+sq(ty));
 I c=1-sq(h)/2,s=h*rt(1-sq(h)/4);
 V B{0,0},P{a,0},F{(a+b)/2,-L},Q{(a-b)/2,-L},X{a/2,-la},Y{a/2,-L+lb};
 V E=(F*c+rot(F)*s)*(I(1)/D);
 Test t;t.M[0]=sq(a);t.M[1]=sq(b);t.M[2]=f;t.M[3]=g;t.M[4]=sq(R);
 t.edge(2,1);t.edge(3,0);
 t.M[5]=norm(E-P);t.M[6]=sq(D-1)+D*sq(h);
 t.M[7]=norm(E-Q);t.M[8]=norm(E-X);t.M[9]=norm(E-Y);
 if(int r=filter(t,10))return r;
 if(depth>=7){
    V sites[]={B,P,F,Q,X,Y,E};V w=B-E;
    if(!pos(t,sites,w,p,I(-S,S),depth+3))return 4;
 }
 return 0;
}
int main(){for(int choice:{1,2,4}){mode=choice;fill(begin(ext),end(ext),0); long long ct[5]={};
 run(Box{I(S/128,S),I(S/128,S),I(0,S)},0,21,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gaps %lld exhausted %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);
 printf("contact: bounds %lld chain %lld completion %lld sixth-center %lld passed %lld\n",ext[1],ext[2],ext[4],ext[3],ext[0]);
 fflush(stdout);assert(!ct[0]);
}}
