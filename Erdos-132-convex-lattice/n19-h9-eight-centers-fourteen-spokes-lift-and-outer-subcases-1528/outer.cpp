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

using Box=array<I,4>;
int mode,at;
V sites[12];
I l(I z){return rt(1-sq(z)/4);}
I low;
bool outside(Test &q,V *sites,V U,int nslots){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r<q.M[b].r;});
 I lows[7];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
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
 I base=rt(norm(sites[6]-sites[5]));
 if(base.l<=0)return true;
 for(I r:lows)for(I t:lows){
    I h=(r-t+norm(sites[6]-sites[5]))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(sites[6]-sites[5])*(I(1)/base);V W=sites[5]+dir*h+rot(dir)*(sig*x);
       if(!viable(norm(W-U),false))continue;
       bool ok=true;
       for(int i:{0,1,2,3,7,8})if(!viable(norm(W-sites[i]),true))ok=false;
       if(!ok)continue;
       if(!(sq(I(W.x.r-W.x.l,W.x.r-W.x.l))+sq(I(W.y.r-W.y.l,W.y.r-W.y.l))<lows[0]))return true;
       if(++n>=7)return true;
    }
 }
 return false;
}
long long palette;




enum {BP,FQ,FX,HQ,BH,PH,XH,KF,BK,PK,XK,HK,N0};
I D2;int role;
bool extra(Test& q,int n,int id,I z,int depth){
 int first=n;V S0=sites[id],V0=sites[id<4?id-2:15-id]-S0;
 V U=S0+V0*(1-sq(z)/2)+rot(V0)*(z*l(z));
 Test t=q;
 for(int i=0;i<9;i++)if(i!=id){
    if(id>=7&&i==id-5)continue;
    I y=norm(U-sites[i]);
    if(y<low||16384*y<1||1<y)return false;
    assert(n<N);t.M[n++]=y;
 }
 if(filter(t,n))return false;
 if(!depth)return true;
 L k=(z.l+z.r)/2;
 return extra(t,first,id,I(z.l,k),depth-1)||extra(t,first,id,I(k,z.r),depth-1);
}
bool extend(Test &q,I r,int depth,int n,bool rev){
 int k=rev?6:5,f=rev?3:2;
 V E=sites[f],v=sites[k]-E;
 E=E+v*(sq(r)/2)+rot(v)*(r*rt(1-sq(r)/4)*(rev?1:-1));
 Test t=q;int old=n;
 if(rev){
   I a=norm(E-sites[7]);
   if(!mode){if(a<1||1<a)return false;}
   else {I high=mode==1?D2:I(1);if(a<high||high<a)return false;}
 }
 for(int j=0;j<7;j++)if(j!=k){
  I a=j==f?sq(r):norm(E-sites[j]);
  if(mode==1&&j==(rev?2:3)&&!(a<1||1<a))a=t.M[BP];
  if(mode==2&&role==int(rev)&&j==(rev?2:3)){if(a<D2||D2<a)return false;continue;}
  if(a<low||16384*a<1||1<a)return false;
  t.M[n++]=a;
 }
 if(filter(t,n))return false;
 if(depth==0){
  if(rev){
    sites[8]=E;
    if(at>=11&&!outside(t,sites,sites[4],n)){palette++;return false;}
    if(mode==1&&at>=10){
       for(int id:{2,3,7,8})if(extra(t,n,id,I(-S,S),at+1))return true;
       return false;
    }
    return true;
  }
  sites[7]=E;
  return extend(t,I(S/128,S),at+1,n,true);
 }
 L m=(r.l+r.r)/2;
 return extend(q,I(r.l,m),depth-1,old,rev)||extend(q,I(m,r.r),depth-1,old,rev);
}
int test(Box box,int depth){
 auto [a,b,d,e]=box;
 if((mode==2?I(70):I(43))<250*a*b||e<d)return 1;
 D2=1+a*b;

 I L=rt(1-sq(a-b)/4),la=rt(1-sq(a)/4),lb=rt(1-sq(b)/4);
 I tx=(2*a-b)/(4*(L+la)),ty=(2*b-a)/(4*(L+lb));
 I R=la+lb-L;
 Test q;I *m=q.M;
 m[BP]=sq(a);m[FQ]=sq(b);m[FX]=sq(b)*(I(1)/4+sq(tx));I y=sq(a)*(I(1)/4+sq(ty));
 q.edge(FX,FQ);
 I al=rt(1-sq(d)/4),cd=lb*al-b*d/4,sd=(lb*d+b*al)/2;
 I be=rt(1-sq(e)/4),ce=lb*be-b*e/4,se=(lb*e+b*be)/2;
 m[HQ]=1-2*b*d*cd;
 m[BH]=y+sq(d)+a*d*(-cd+2*ty*sd);
 m[PH]=y+sq(d)+a*d*(cd+2*ty*sd);
 m[XH]=sq(R)+sq(d)-2*d*R*sd;
 m[KF]=1-2*b*e*ce;
 m[PK]=y+sq(e)+a*e*(-ce+2*ty*se);
 m[BK]=y+sq(e)+a*e*(ce+2*ty*se);
 m[XK]=sq(R)+sq(e)-2*e*R*se;
 m[HK]=sq(d*cd+e*ce)+sq(e*se-d*sd);
 q.edge(BH,PH);q.edge(PK,BK);
 low=sq(a*b/(rt(1+a*b-I(1)/4)+rt(1-I(1)/4)));
 for(int i=0;i<N0;i++)if(m[i]<low)return 1;
 if(int r=filter(q,N0))return r;
 at=depth;
 if(depth>=8){
 V X{a/2,-la};
 V Y{a/2,-L+lb}; sites[0]={0,0};sites[1]={a,0};sites[2]={(a+b)/2,-L};sites[3]={(a-b)/2,-L};sites[4]=X;sites[5]=Y-V{d*cd,d*sd};sites[6]=Y-V{-e*ce,e*se};
 for(role=0;role<1+(mode==2);role++)if(extend(q,I(S/128,S),depth+1,N0,false))return 0;
 return 4;
 }
 return 0;
}

int main(){for(mode=0;mode<=2;mode++){
  long long ct[5]{};palette=0;
  run(Box{I(S/128,S),I(S/128,S),I(0,2*S),I(0,2*S)},0,14,test,ct);
  printf("%d: %lld %lld %lld %lld %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);
  printf("palette %lld\n",palette);fflush(stdout);assert(!ct[0]);
 }
}
