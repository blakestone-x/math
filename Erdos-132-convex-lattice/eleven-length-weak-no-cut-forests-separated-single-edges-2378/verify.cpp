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
// Exactly eleven distances: multi-component eight-site charts. Spatial arithmetic and shared bins
// adapted from public 2341, 2352 and 2359.
// All interval endpoint integers are in units of 2^(-34).
using L=int64_t;using LL=__int128;
constexpr L S=1LL<<34;
L bound(LL v){assert(v>-(LL(1)<<61)&&v<(LL(1)<<61));return L(v);}
L floorp(LL v){return bound(v>>34);}
L ceilp(LL v){return bound(-((-v)>>34));}
struct I {
 L l,r;int cost=1;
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
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I norm(V a){return sq(a.x)+sq(a.y);}

template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++; if(!r&&ct[0]<10)printf("open %.9lf %.9lf %.9lf\n",double(box[0].l)/S,double(box[1].l)/S,double(box[2].l)/S); return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}


I D2;int family,mode,na,need,nlow;
// Intervals for forced low squared distances, factor four to the next stab.
// The final advance to the required top low may use all remaining stabs.
bool fit(I *m,int n){
 assert(n>=1&&n<=36);
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0,prev=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a&&(m[i].cost==1||prev>=a))continue;
  do{
   if(++num>9)return false;
   prev=c;c=c?min(4*c,b):b;
  }while(c<a||(m[i].cost==2&&prev<a));
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[64],A[8];I known[9];int k=0;
  struct Cell { int id; unsigned forced[8];int len; };
  Cell cells[1000];int nc=0;bool collect=false;
  bool record(V B,int id){
   if(!collect)return n>=need;
   if(nc>=1000||n>=64)return true;
   Cell &c=cells[nc++];c.id=id;c.len=0;
   for(int i=0;i<na;i++){
     I a=norm(B-A[i]);
     if(i>=nlow && (a.r>=S&&(a.l<=S||a.r>=D2.l)))continue;
     bool hit=false;for(int j=0;j<k;j++)if(!(a<known[j]||known[j]<a)){hit=true;break;}
     if(hit)continue;
     unsigned mask=0;
     for(int j=0;j<16;j++)if(j*S/16<=a.r&&a.l<=(j+1)*S/16)mask|=1u<<j;
     c.forced[c.len++]=mask;
   }
   return false;
  }
  bool replay(int j=0,int last=0,unsigned m=0){
   if(j+k<9){
    for(int i=last;i<16;i++)if(replay(j+1,i,m|(1u<<i)))return true;
    return false;
   }
   uint64_t seen=0;
   for(int i=0;i<nc;i++){
    const Cell &c=cells[i];
    bool ok=true;
    for(int p=0;p<c.len;p++)if(!(m&c.forced[p])){ok=false;break;}
    if(ok)seen|=uint64_t(1)<<c.id;
   }
   return __builtin_popcountll(seen)>=need;
  }
  int n=0;
  L minSq;
  int visits=0;
  bool viable(V B,I *base,int nb){
   I vals[36];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    // The first nlow contacts must be low. For other anchors,
    // allow a free high contact if d meets 1 or D2.
    if(i<nlow || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>(collect?20000:5000))return true;
   if(!viable(B,m,nb))return false;
   auto join=[](I a,I b){return I(min(a.l,b.l),max(a.r,b.r));};
   auto small=[&](V b){L x=b.x.r-b.x.l,y=b.y.r-b.y.l;return LL(x)*x+LL(y)*y<LL(S)*minSq;};
   if(small(B)){
    for(int i=0;i<n;i++){
      V b{join(found[i].x,B.x),join(found[i].y,B.y)};
      if(small(b)){found[i]=b;return record(B,i);}
    }
    if(LL(B.x.r-B.x.l)*256*(B.x.r-B.x.l)<LL(S)*minSq){
     assert(n<64);found[n++]=B;
     return record(B,n-1);
    }
   }
   L w=B.x.r-B.x.l;
   assert(w>0 && w%2==0 && w==B.y.r-B.y.l);
   L h=w/2;
   for(L dx:{L(0),h})for(L dy:{L(0),h})
    if(run({I(B.x.l+dx,B.x.l+dx+h),I(B.y.l+dy,B.y.l+dy+h)},m,nb))return true;
   return false;
  }
};


using Box=array<I,4>;
I F(I x){return rt(1-sq(x)/4);}

V operator*(V v,I t){return {v.x*t,v.y*t};}
V rot(V a){return {-a.y,a.x};}
long long visits[2];

long long filters[5];
L minsep(){return max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);}

// Returns true unless this parameter box is certified impossible.
// vals has already been sorted and checked by fit.
bool population(V* A,I* vals,int nb,int depth){
 if(depth<7)return true;
 V X=A[0],Y=A[1],W=A[2],N=A[3],R=A[4],S0=A[5],Z=A[6];
 L mi=minsep();
 I known[11];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 if(n==9){
    known[9]=1;known[10]=D2;
    V P=family==3?R:W;
    V E=(family==3?N:S0)-P;
    auto meets=[&](I x,int n){for(int i=0;i<n;i++)if(!(known[i]<x||x<known[i]))return true;return false;};
    int ct=0;
    for(I a:known)for(I b:known){
      I xx=(1+a-b)/2,yy=a-sq(xx);if(yy.r<0)continue;
      I q=rt(yy);
      for(int sg:{-1,1}){
        V B=P+E*xx+rot(E)*(sg*q);
        if(!meets(norm(B-X),9)||!meets(norm(B-Y),9))continue;
        if(meets(norm(B-(family==3?W:N)),11)&&meets(norm(B-(family==3?S0:R)),11)&&meets(norm(B-Z),11))ct++;
      }
    }
    if(ct<need){filters[0]++;return false;}
 }
 Cover c;
 copy(A,A+na,c.A);c.minSq=mi;
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits[0]+=c.visits;
 if(!ok){filters[1]++;return false;}
 if(depth>=10 && n>=5){
    c.k=n;copy(known,known+n,c.known);
    c.collect=true;c.visits=0;c.n=0;
    bool closed=!c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb)&&!c.replay();
    visits[1]+=c.visits;
    if(closed){filters[2]++;return false;}
 }
 return true;
}


V off(I x,I y,I z,I h,I d){
 I a=(x+y)/2,k=sq(z)/(2*D2),s=z/d*F(z/d);
 return {a*k-h*s,h*k+a*s};
}
int multi(Box b,int depth){
 auto [x,y,z,c]=b;
 I p=x*y;
 D2=1+p;
 if(I(255)<1000*p || (mode ? y<x : c<z))return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g};
 V oz=off(x,y,z,h,d),ot=mode?off(y,x,c,h,d):off(x,y,c,h,d);
 V Z=W+oz,T=mode?S0+V{ot.x,-ot.y}:N+V{-ot.x,ot.y};
 I v[17]={sq(x),sq(y),sq(f+g-h),sq(x)/4+sq(h-g),sq(y)/4+sq(h-f)};
 v[15]=norm(T-Z);v[16]=I(2*S-D2.r,S);
 auto add=[&](int i,I x,I y,I z,I f,I g,V o){
    v[i]=sq(z);
    v[i+1]=sq(x)+sq(z)-2*x*o.x;
    v[i+2]=1+sq(z)-(x-y)*o.x-2*h*o.y;
    v[i+3]=1+sq(z)-x*o.x-2*f*o.y;
    v[i+4]=sq(o.x-x/2)+sq(o.y-h+g);
 };
 add(5,x,y,z,f,g,oz);
 if(mode)add(10,y,x,c,g,f,ot);
 else add(10,x,y,c,f,g,ot);
 L mi=minsep();for(I a:v)if(a.r<mi)return 1;
 if(!fit(v,17))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,v,17,depth))return 3;
 return 0;
}
int mixed(Box b,int depth){
 auto [x,y,z,c]=b;
 I p=x*y;
 D2=1+p;
 if(I(255)<1000*p)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g};
 V oz=off(x,y,z,h,d);
 V Z=W+oz, C=mode?S0:N, B=mode?Y:X;
 V T=C+(B-C)*(1-sq(c)/2)+rot(B-C)*(c*F(c));
 I v[16]={sq(x),sq(y),sq(f+g-h),sq(x)/4+sq(h-g),sq(y)/4+sq(h-f)};
 v[15]=norm(T-Z);if(v[15].l<=S&&S<=v[15].r)v[15]=I(0,S);
 auto add=[&](int i,I x,I y,I z,I f,I g,V o){
    v[i]=sq(z);
    v[i+1]=sq(x)+sq(z)-2*x*o.x;
    v[i+2]=1+sq(z)-(x-y)*o.x-2*h*o.y;
    v[i+3]=1+sq(z)-x*o.x-2*f*o.y;
    v[i+4]=sq(o.x-x/2)+sq(o.y-h+g);
 };
 add(5,x,y,z,f,g,oz);
 v[10]=sq(c);v[11]=norm(T-(mode?X:Y));v[12]=norm(T-(mode?N:S0));v[13]=norm(T-W);v[14]=norm(T-R);
 L mi=minsep();for(I a:v)if(a.r<mi)return 1;
 if(!fit(v,16))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,v,16,depth))return 3;
 return 0;
}
int full(array<I,3> box,int depth){
 auto [x,y,z]=box;
 I p=x*y; D2=1+p;
 if(I(255)<1000*p||z<p||z<(mode?y:x))return 1;
 I v=p/z;v.r=min(v.r,S);if(v.l>v.r)return 1;
 I h=F(x-y),f=F(x);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 // Two actual turns plus one other ordinary gap and at least three internal turns
 I d=rt(D2),w=rt(I(minsep(),minsep())),boundang=(x+y+z+v+2*rt(p)+3*w)/d;
 if(I(9818)<3125*boundang)return 1;
 V e=(R-W)*(((z+v)/2)/D2)+rot(R-W)*(F(z-v)/D2);
 V Z=W+e*z,T=R-e*v, Y=mode?R-e*(v/2)+rot(e)*F(v):W+e*(z/2)-rot(e)*F(z);
 I vals[16]={sq(x),sq(y),sq(z),sq(v),norm(X-R),norm(X-Y),norm(X-Z),norm(X-T),norm(Y-(mode?W:R)),norm(Y-N),norm(Y-S0),
      norm(Z-N),norm(Z-S0),norm(T-N),norm(T-S0),I(2*S-D2.r,S)};
 L mi=minsep();for(I w:vals)if(w.r<mi)return 1;
 if(!fit(vals,16))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,vals,16,depth))return 3;
 return 0;
}
int asym(Box box,int depth){
 auto [x,y,z,t]=box;
 I p=x*y*z;
 if(t<p)return 1;
 I u=y*z,v=x*z;
 D2=1+x*u; if(I(255)<1000*x*u)return 1;
 I i=(x-u)/2,j=(y-v)/2,g=rt(1-sq(i)),k=rt(1-sq(j));
 I f=F(x),h=F(y),r=(x/2+i)/(f+g),s=(y/2+j)/(h+k);
 I XQ=sq(u)*(1+sq(r))/4,YB=sq(v)*(1+sq(s))/4;
 V W{1-x*i,x*g},N{1,0},R{0,0},S0{y*j,y*k};
 V X{XQ/2,u*(f+x*r/2)/2},Y{1-YB/2,v*(h+y*s/2)/2};

 V A=mode?W:R,C=mode?R:W;
 I b=p/t;b.r=min(b.r,S);if(b.l>b.r)return 1;
 V e=(C-A)*(((t+b)/2)/D2)-rot(C-A)*(F(t-b)/D2);
 V Z=A+e*t,T=A+e*(t/2)+rot(e)*F(t);
 I vals[24]={sq(x),sq(y),1+XQ*YB/2-2*X.y*Y.y,XQ,norm(X-S0),norm(Y-W),YB,1-2*x*y*(g*k-i*j-z),
   sq(t),norm(Z-N),norm(Z-S0),norm(Z-X),norm(Z-Y),norm(T-N),norm(T-S0),norm(T-C),norm(T-X),norm(T-Y),I(2*S-D2.r,S)};
 int nb=19;
 auto two=[&](int a,int b){I x=vals[a],y=vals[b];vals[nb]=I(min(x.l,y.l),max(x.r,y.r));vals[nb++].cost=2;};
 two(3,4);two(5,6);
 if(x<y||y<x){two(0,1);two(3,6);two(4,5);}
 L mi=minsep();for(int j=0;j<nb;j++)if(vals[j].r<mi)return 1;
 if(!fit(vals,nb))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,vals,nb,depth))return 3;
 return 0;
}

int main(int argc,char **argv){
 int start=0,end=8;
 if(argc==2){
   start=atoi(argv[1]);end=start+1;
   assert(start>=0 && start<8);
 } else assert(argc==1);
 na=8;need=15;nlow=2;
 for(int j=start;j<end;j++){
   family=j/2;mode=j%2;
   long long ct[4]{};
   fill(filters,filters+5,0);
   visits[0]=visits[1]=0;
   I a(S/512,S);
   if(family==0)run(Box{a,a,a,a},0,14,multi,ct);
   if(family==1)run(Box{a,a,a,a},0,14,mixed,ct);
   if(family==2)run(array<I,3>{a,a,a},0,14,full,ct);
   if(family==3)run(Box{a,a,I(0,S),a},0,14,asym,ct);
   printf("case %d open %lld bounds %lld stabs %lld population %lld (circle %lld cover %lld bins %lld) visits %lld %lld\n",j,ct[0],ct[1],ct[2],ct[3],filters[0],filters[1],filters[2],visits[0],visits[1]);
   fflush(stdout);
   assert(ct[0]==0);
   
 }
}
