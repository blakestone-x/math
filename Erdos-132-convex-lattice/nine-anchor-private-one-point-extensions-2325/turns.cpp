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
I cap(I a){return I(clamp(a.l,-3*S,3*S),clamp(a.r,-3*S,3*S));}

int depth0;
bool outside(Test &q,int nslots,V X,V Y,V *hulls,int nH,V *Z,I top2){
 int order[48]; assert(nslots<=48);
 for(int i=0;i<nslots;i++)order[i]=i;
 sort(order,order+nslots,[&](int a,int b){return q.M[a].r==q.M[b].r?a<b:q.M[a].r<q.M[b].r;});
 I lows[9]; // Actual selected low slots followed by 1 and D^2.
 int k=0;
 for(int ii=0;ii<nslots;ii++){int t=order[ii];
    if(k && !(lows[k-1]<q.M[t])) continue;
    if(k==7)return false;
    lows[k++]=q.M[t];
 }
 if(k<6||lows[0].l<=0)return true;
 if(k==6){ if(depth0<13)return true;
  lows[6]=1;lows[7]=top2;
  // Private missing labels: cluster collisions need one common thin annulus.
  L gap=S;
  for(int r=0;r<7;r++)gap=min(gap,lows[r+1].l-lows[r].r);
  I gap2=sq(I(max(L(0),gap),max(L(0),gap)));
  int n=0,loose=1; V cells[8]; // loose=1 only if a circumcenter cannot be enclosed.
  V A[]={X,Y,*Z};
  for(int i=0;i<3;i++){
   V P=A[i],Q=A[(i+1)%3],R=A[(i+2)%3];
   I t=norm(Q-P),d=rt(t);
   if(d.l<S/256)return true;
   V dir=(Q-P)*(I(1)/d);
   auto test=[&](V W,int mask){
    W={cap(W.x),cap(W.y)};
    // Unknown length may be arbitrarily small a priori.
    // Rigidity near any of the nine anchors permits this weaker lower bound.
    L lo=top2.l>0?min(L(S/65536),(gap2/(16*top2)).l):0,hi=4*top2.r;
    auto check=[&](I r,bool miss){
     if(!miss){
      for(int j=0;j<8;j++)if(!(r<lows[j]||lows[j]<r))return;
     }
     lo=max(lo,r.l);hi=min(hi,r.r);
    };
    check(norm(W-P),mask&1);check(norm(W-Q),mask&2);
    check(norm(W-R),mask&4);
    for(int j=0;j<nH;j++)check(norm(W-hulls[j]),false);
    if(lo<=hi&&n<5){
     for(int i=0;i<n;i++){
      auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
      V m{join(cells[i].x,W.x),join(cells[i].y,W.y)};
      I e2=sq(I(0,m.x.r-m.x.l))+sq(I(0,m.y.r-m.y.l));
      if(144*top2*e2<gap2){
       I pad=rt(16*top2*e2);
       bool ambiguous=false;
       for(int j=0;j<8;j++){
        auto near=[&](V v){
          I z=norm(m-v);
          return !(z+pad<lows[j]||lows[j]+pad<z);
        };
        if(!(near(P)||near(Q)||near(R)))continue;
        int count=0;for(int y=0;y<nH;y++)count+=near(hulls[y]);
        if(count>=4){ambiguous=true;break;}
       }
       if(!ambiguous){cells[i]=m;return;}
      }
     }
     cells[n++]=W;
    }
   };
   if(i==0){
    // All three anchor distances missing: enclose the circumcenter if
    // the signed determinant is safely bounded away from zero.
    V u=Q-P,v=R-P,top=rot(u)*norm(v)-rot(v)*norm(u);
    I den=2*dot(rot(u),v);
    if(den.r<=-S/64){den=-den;top=top*I(-1);}
    if(den.l>=S/64){loose=0;test(P+top*(I(1)/den),7);}
   }
   for(int a=0;a<8;a++){
    I x=dot(R-(P+Q)*I(S/2,S/2),dir),z=lows[a]-sq(x);
    if(z.r>=0)for(int sig:{-1,1})test(R-dir*x+rot(dir)*(sig*rt(z)),3);
    for(int b=0;b<8;b++){
     I h=(t+lows[a]-lows[b])/(2*d),r=lows[a]-sq(h);
     if(r.r>=0)for(int sig:{-1,1})test(P+dir*h+rot(dir)*(sig*rt(r)),i?4:0);
    }
    
   }
  }
  return n+loose>=5;
 }
 lows[7]=1;lows[8]=top2;
 auto viable=[&](I a){
    for(I x:lows)if(!(a<x||x<a))return true;
    return false;
 };
 int n=0;
 I base=rt(norm(Y-X));
 if(base.l<S/256)return true;
 for(I r:lows)for(I t:lows){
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
       if(++n>=5)return true;
    }
 }
 return false;
}

namespace flip {
enum {BP,FQ,QX,FX,BY,PY,PF,XY,QW,BW,FW,XW,YW,N,N2=N+6};
using Box=array<I,4>;
I l(I x){return rt(1-sq(x)/4);}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(l(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(l(a)+d*t),M};
}

// S0: P,W,B,F,X,Y,Q in normal, B,W,P,F,X,Y,Q in front. C denotes K.
enum Mode{FULL,HALF,FRONT,FORK,REFLECTED_FORK};
bool full,front,forkPF;
I diam;
bool possible(Test &q,V *S0,I r,int d){
 V P=S0[0],w=S0[1]-P,C=P+w*(sq(r)/2)+rot(w)*((front?1:-1)*r*l(r));
 I v[N+6];copy(q.M,q.M+N,v);
 v[N]=sq(r);
 for(int i=2;i<=6;i++){
  I z=norm(C-S0[i]);
  if((i==3||i==6||i==2)&&(!(z<1||1<z)||!(z<sq(diam)||sq(diam)<z)))z=q.M[BP]; // Optional low: duplicate BP only if 1 or D can occur.
  else if(16384*z<1||1<z){return false;}
  v[N+i-1]=z;
 }
 Test t=q;copy(v,v+N+6,t.M);
 if(t.check(N2)){return false;}
 if(!d){
 // Complete the K assignment, then extend by its diameter partner O.
 int n=N2;
 auto ext=[&](auto&& recur,I u,int level)->bool{
  V O=C+((S0[1]-C)*(1-sq(u)/2)+rot(S0[1]-C)*(u*l(u)))*diam;
  Test h=t;int k=n;
  
  for(int i=0;i<7;i++){
   I d=norm(O-S0[i]);
   if((i==0||i==2||i==3||i==6)&&(!(d<1||1<d)||!(d<sq(diam)||sq(diam)<d)))continue;
   h.M[k++]=d;
  }
  assert(k<=::N);
  if(filter(h,k))return false;
  if(level==0){
   if(forkPF)return true; // Modes 3 and 4 never need auxiliary sites.
   V T[]{S0[0],S0[2],S0[3],S0[6],C,O};
   return ::outside(h,k,S0[4],S0[1],T,6,S0+5,sq(diam));
  }
  L m=(u.l+u.r)/2;
  return recur(recur,I(u.l,m),level-1)||recur(recur,I(m,u.r),level-1);
 };
 if(!ext(ext,I(-S,S),depth0<13?12:depth0+2))return false;
 
 return true;
 }
 L m=(r.l+r.r)/2;
 return possible(q,S0,I(r.l,m),d-1)||possible(q,S0,I(m,r.r),d-1);
}
int test(Box box,int depth){
 depth0=depth;auto [a,b,u,w]=box;if(full&&u.r<S)return 1;if(full)u=1;if(forkPF&&11<25*a*b*u)return 1;
 diam=rt(1+a*b*u);
 I i=(a-u*b)/2,A=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A,b*k},Q{};
 // B,P,F,Q run counterclockwise. K lies in PF, or in QB for front.
 V U=front?B:P; V W=X-(X-U)*(sq(w)/2)+rot(X-U)*((front?-1:1)*w*l(w));
 Test q;I *v=q.M;
 v[BP]=sq(a);v[FQ]=sq(b);v[QX]=sq(u*b)*sx.M;v[FX]=norm(X-F);v[BY]=sq(u*a)*sy.M;v[PY]=norm(P-Y);
 v[PF]=1-2*a*b*(g*k-A*i-u);v[XY]=1-2*dot(X,Y-B);
 v[QW]=norm(W);v[BW]=1-2*a*w*(l(a)*l(w)-a*w/4);v[FW]=norm(F-W);v[XW]=sq(w);v[YW]=norm(W-Y);
 if(forkPF){
   I target=2*(g*k-A*i);
   if(target<u||u<target)return 1;
 }
 if(full||forkPF)v[PF]=v[BP]; // PF high, duplicate BP.
 if(int r=filter(q,N))return r;
 if(depth>=7){
 V sites[]={U,W,front?P:B,F,X,Y,Q};
 if(!possible(q,sites,I(S/128,S),depth+2))return 4;
 }
 return 0;
}
void verify(Mode mode){
 full=mode==FULL;front=mode==FRONT||mode==REFLECTED_FORK;
 forkPF=mode==FORK||mode==REFLECTED_FORK;
 long long ct[5]{};
 run(Box{I(0,S),I(0,S),I(0,forkPF?2*S:S),I(0,S)},0,19,test,ct);
 printf("mode %d: open %lld bounds %lld chain %lld gap %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3],ct[4]);fflush(stdout);
}
}
int main(){using namespace flip;for(auto m:{FULL,HALF,FRONT,FORK,REFLECTED_FORK})verify(m);}
