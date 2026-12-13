#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
#ifdef NDEBUG
#error Run with assertions enabled
#endif
// Integer intervals, chain filter and circle cells adapted from public 1832.
// Local tests at two jumps through a single-edge component.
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
constexpr int N=33;
static_assert(N<=64 && sizeof(unsigned long long)>=8);

// M: squared length intervals.
struct Test{
 I M[N]{};
 unsigned long long graph[N]{};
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
I cap(I a){return I(clamp(a.l,-2*S,2*S),clamp(a.r,-2*S,2*S));}

int depth0,need;I D2;
bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r==q.M[b].r?a<b:q.M[a].r<q.M[b].r;});
 I known[9];
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(known[k-1]<q.M[t])) continue;
    if(k==7)return false;
    known[k++]=q.M[t];
 }
 if(k<6||known[0].l<=0)return true;
 if(k==6){ if(depth0<10)return true;known[6]=1;known[7]=D2;
  int n=1; V cells[12]; // All three missing: allow the circumcenter.
  V A[]={X,Y,*Z};
  for(int i=0;i<3;i++){
   V P=A[i],Q=A[(i+1)%3],R=A[(i+2)%3];
   I t=norm(Q-P),d=rt(t);
   if(d.l<S/256)return true;
   V dir=(Q-P)*(I(1)/d);
   auto test=[&](V W,int mask){
    W={cap(W.x),cap(W.y)};
    L lo=S/16384,hi=S;
    auto check=[&](I r,bool miss){
     if(!miss){
      for(int j=0;j<8;j++)if(!(r<known[j]||known[j]<r))return;
     }
     lo=max(lo,r.l);hi=min(hi,r.r);
    };
    check(norm(W-P),mask&1);check(norm(W-Q),mask&2);
    check(norm(W-R),mask&4);
    for(int j=0;j<nH;j++)check(norm(W-hulls[j]),false);
    if(lo<=hi&&n<need){
     for(int i=1;i<n;i++){
      auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
      V m{join(cells[i].x,W.x),join(cells[i].y,W.y)};
      if(sq(I(0,m.x.r-m.x.l))+sq(I(0,m.y.r-m.y.l))<I(S/16384,S/16384)){cells[i]=m;return;}
     }
     cells[n++]=W;
    }
   };
   for(int a=0;a<8;a++){
    I x=dot(R-(P+Q)*I(S/2,S/2),dir),z=known[a]-sq(x);
    if(z.r>=0)for(int sig:{-1,1})test(R-dir*x+rot(dir)*(sig*rt(z)),3);
    for(int b=0;b<8;b++){
     I h=(t+known[a]-known[b])/(2*d),r=known[a]-sq(h);
     if(r.r>=0)for(int sig:{-1,1})test(P+dir*h+rot(dir)*(sig*rt(r)),i?4:0);
    }

   }
  }
  return n>=need;
 }
 known[7]=1;known[8]=D2;
 auto viable=[&](I a){
    for(I x:known)if(!(a<x||x<a))return true;
    return false;
 };
 int n=0;
 I base=rt(norm(Y-X));
 if(base.l<S/256)return true;
 for(int j=0;j<9;j++)for(int k=0;k<9;k++){
    I r=known[j],t=known[k];
    I h=(r-t+norm(Y-X))/(2*base);
    I x2=r-sq(h);
    if(x2.r<0)continue;
    I x=rt(x2);
    for(int sig:{-1,1}){
       V dir=(Y-X)*(I(1)/base);V W=X+dir*h+rot(dir)*(sig*x);
       W={cap(W.x),cap(W.y)};
       bool ok=true;
       if(!viable(norm(W-*Z)))ok=false;
       for(int i=0;i<nH;i++)if(!viable(norm(W-hulls[i])))ok=false;
       if(!ok)continue;
       if(++n>=need)return true;
    }
 }
 return false;
}



namespace FF{
using Box=array<I,3>;
constexpr int capD=14;
I F(I x){return rt(1-sq(x)/4);}

int mode;
long long shown;
int test(Box b,int depth){
 depth0=depth;
 auto [x,y,z]=b;
 D2=1+x*y;
 if(I(106)<1000*x*y)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,mode?h-g:f};
 I w=x*y/z;
 if(w<I(S/128,S/128)||1<w)return 1;
 w=I(max(w.l,S/128),min(w.r,S));
 I p=x*y;
 if((h*F(z-w)-a*((z+w)/2))*d<rt(p)*(3-p))return 1;
 I k=(z+w)/(2*D2),s=F(z-w)/D2;
 V dir{a*k-h*s,h*k+a*s};
 V offset=dir*z;
 V Z=W+offset;
 V T=R-dir*w;
 Test q;I *v=q.M;
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(z);
 v[3]=mode?(sq(x)/4+sq(h-g)):(sq(y)/4+sq(h-f));
 v[4]=norm(X-Z);v[5]=norm(X-T);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=norm(T-N);
 v[9]=norm(T-S0);
 v[10]=sq(w);
 if(int r=filter(q,11))return r;
 if(depth>=8){
    V hulls[]={W,N,R,S0};
    if(!outside(q,11,X,T,hulls,4,&Z))return 4;
 }
 if(depth==capD&&++shown<=20)printf("%.7f %.7f %.7f\n",double(x.l)/S,double(y.l)/S,double(z.l)/S);
 return 0;
}
void verify(){need=12;printf("FF\n");
 for(mode=0;mode<=0;mode++){
 long long ct[5]{};
 shown=0;I arg(S/128,S);
 run(Box{arg,arg,arg},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(!ct[0]);fflush(stdout);
 }
}

}

namespace FH{
using Box=array<I,3>;
constexpr int capD=15;
I F(I x){return rt(1-sq(x)/4);}
int test(Box b,int depth){
 depth0=depth;
 auto [x,y,z]=b;
 D2=1+x*y;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g};
 I p=x*y,w=p/z;
 if(255<1000*p||1<w)return 1;
 w=I(max(0L,w.l),min(w.r,S));
 I k=z*(z+w)/(2*D2),s=z*F(z-w)/D2;
 V offset{a*k-h*s,h*k+a*s};
 V Z=W+offset;
 Test q;I *v=q.M;
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(f+g-h);
 v[3]=sq(x)/4+sq(h-g);v[4]=sq(y)/4+sq(h-f);
 v[5]=sq(z);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=1+sq(z)-x*offset.x-2*f*offset.y;
 v[9]=norm(Z-Y);
 if(int r=filter(q,10))return r;
 if(depth>=8){
    V hulls[]={W,N,R,S0};
    if(!outside(q,10,X,Y,hulls,4,&Z))return 4;
 }
 return 0;
}
void verify(){need=12;printf("FH\n");
 long long ct[5]{};
 I arg(S/128,S);
 run(Box{arg,arg,arg},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);

}

}

namespace HF{
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,BW,FW,XW,YW};
using Box=array<I,3>;
I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}


constexpr int capD=15;
long long shown;
int test(Box box,int depth){
 depth0=depth;auto [a,b,u]=box;
 I p=a*b*u;if(255<1000*p)return 1;
 D2=1+p;
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 if(int r=filter(q,8))return r;
 if(depth<6)return 0;
 auto ext=[&](auto&& recur,I r,int level)->bool{
    I w=p/r;
    if(w<I(S/128,S/128)||1<w)return false;
    w=I(max(S/128,w.l),min(w.r,S));
    V dir=((Q-P)*((r+w)/2)-rot(Q-P)*l(r-w))*(1/D2);
    V K=P+dir*r,O=Q-dir*w;
    Test t=q;I *s=t.M;
    s[8]=sq(r);s[9]=sq(w);
    s[10]=norm(X-K);s[11]=norm(Y-K);
    s[12]=norm(X-O);s[13]=norm(Y-O);
    s[14]=norm(B-K);s[15]=norm(B-O);s[16]=norm(F-K);s[17]=norm(F-O);
    if(filter(t,18))return false;
    if(!level){
       V hulls[]={P,B,F,Q,O};
       return outside(t,18,X,Y,hulls,5,&K);
    }
    L m=(r.l+r.r)/2;
    return recur(recur,I(r.l,m),level-1)||recur(recur,I(m,r.r),level-1);
 };
 if(!ext(ext,I(S/128,S),depth+1))return 4;
 if(depth==capD&&++shown<=5)printf("%.7f %.7f %.7f\n",double(a.l)/S,double(b.l)/S,double(u.l)/S);
 return 0;
}
void verify(){need=11;printf("HF\n");
 long long ct[5]{};
 shown=0;I arg(S/128,S);
 run(Box{arg,arg,I(0,S)},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(!ct[0]);fflush(stdout);
}

}

namespace LAST{
using Box=array<I,3>;
constexpr int capD=17;
I F(I x){return rt(1-sq(x)/4);}
int mode;
int test(Box b,int depth){
 depth0=depth;
 auto [x,y,z]=b;
 D2=1+x*y;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,mode?h-g:f};
 I p=x*y;
 if(106<1000*p)return 1;
 I ang=1-sq(z)/2;
 V dir=((R-W)*ang-rot(R-W)*(z*F(z)))*(1/d);
 V Y=W+dir;
 Test q;I *v=q.M;
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(d-1)+d*sq(z);
 v[3]=mode?sq(x)/4+sq(h-g):sq(y)/4+sq(h-f);
 v[4]=norm(Y-X);v[5]=1+sq(x)-2*x*dir.x;v[6]=sq(y)+v[2]+2*y*(dir.x-a);
 if(int r=filter(q,7))return r;
 if(depth<7)return 0;
 auto ext=[&](auto&& rec,I c,int level)->bool{
    V Z=W+dir*(sq(c)/2)+rot(dir)*(c*F(c));
    Test t=q;
    t.M[7]=sq(c);t.M[8]=norm(Z-N);t.M[9]=norm(Z-S0);
    t.M[10]=norm(Z-X);t.M[11]=norm(Z-R);
    if(S<t.M[11].l||S<t.M[8].l||S<t.M[9].l||S<t.M[10].l)return false;
    if(t.check(12))return false;
    if(!level&&filter(t,12))return false;
    if(!level){
       V hulls[]={W,N,R,S0};
       return outside(t,12,X,Y,hulls,4,&Z);
    }
    L m=(c.l+c.r)/2;
    return rec(rec,I(c.l,m),level-1)||rec(rec,I(m,c.r),level-1);
 };
 if(!ext(ext,I(S/128,S),depth+1))return 4;
 return 0;
}
void verify(){need=12;printf("LAST\n"); for(mode=0;mode<=1;mode++){
 long long ct[5]{};
 I arg(S/128,S);
 run(Box{arg,arg,I(0,S)},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);

}

}

}

namespace TWO{
using Box=array<I,3>;
constexpr int capD=16;
I F(I x){return rt(1-sq(x)/4);}

int mode;
long long shown;
int test(Box b,int depth){
 depth0=depth;
 auto [x,y,z]=b;
 D2=1+x*y;
 if(I(255)<1000*x*y)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),a=(x+y)/2;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f};
 I w=x*y/z;
 if(w<I(S/128,S/128)||1<w)return 1;
 w=I(max(w.l,S/128),min(w.r,S));
 I k=(z+w)/(2*D2),s=F(z-w)/D2;
 V dir{a*k-h*s,h*k+a*s};
 V offset=dir*z;
 V Z=W+offset;
 V T=R-dir*w;
 Test q;I *v=q.M;
 v[0]=sq(x);v[1]=sq(y);v[2]=sq(z);
 v[3]=sq(y)/4+sq(h-f);
 v[4]=norm(X-Z);v[5]=norm(X-T);
 v[6]=sq(x)+sq(z)-2*x*offset.x;
 v[7]=1+sq(z)-(x-y)*offset.x-2*h*offset.y;
 v[8]=norm(T-N);
 v[9]=norm(T-S0);
 v[10]=sq(w);
 V Y=!mode?V{0,h-g}:mode==1?(W+Z)*I(S/2,S/2)-rot(dir)*F(z):(R+T)*I(S/2,S/2)+rot(dir)*F(w);
 v[11]=norm(Y-X);
 if(!mode){v[12]=norm(Y-T);v[13]=norm(Y-Z);v[14]=sq(x)/4+sq(h-g);}
 else{v[12]=norm(Y-N);v[13]=norm(Y-S0);v[14]=norm(Y-(mode==1?R:W));}
 if(int r=filter(q,15))return r;
 if(depth>=8){
    V hulls[]={W,N,R,S0,Y};
    if(!outside(q,15,X,T,hulls,5,&Z))return 4;
 }
 if(depth==capD&&++shown<=5)printf("%.7f %.7f %.7f\n",double(x.l)/S,double(y.l)/S,double(z.l)/S);
 return 0;
}
void verify(){need=11;printf("TWO\n");
 for(mode=1;mode<=2;mode++){
 long long ct[5]{};
 shown=0;I arg(S/128,S);
 run(Box{arg,arg,arg},0,capD,test,ct);
 printf("open %lld bounds %lld chain %lld gap %lld extension %lld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);assert(!ct[0]);fflush(stdout);
 }
}

}
int main(){TWO::verify();FF::verify();FH::verify();HF::verify();LAST::verify();}
