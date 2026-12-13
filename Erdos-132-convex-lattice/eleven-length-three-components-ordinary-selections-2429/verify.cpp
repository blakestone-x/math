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
// Exactly eleven distances, strict minimum, three components. Based on 2391. Spatial arithmetic and shared bins
// adapted from public 2341, 2352, 2359, 2378, 2391, and 2393.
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


L firstcap;
I D2;int family,mode,na,need,nlow;
bool low(int i){return i<nlow||(family==9 && i==6);}
// Intervals for forced low squared distances, factor four to the next stab.
// First stab also capped by w^2. The final advance to the required top low may use all remaining stabs.
bool fit(I *m,int n){
 assert(n>=1&&n<=36);if(firstcap<S/262144)return false;
 sort(m,m+n,[](I a,I b){return a.r!=b.r ? a.r<b.r : a.l>b.l;});
 L c=0,prev=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a&&(m[i].cost==1||prev>=a))continue;
  do{
   if(++num>9)return false;
   prev=c;c=c?min(num==2?(37321*c+9999)/10000:4*c,b):min(b,firstcap);
  }while(c<a||(m[i].cost==2&&prev<a));
 }
 return (LL(c)<<(2*(9-num)))>=(2*S-D2.r);
}

// An inconclusive answer is true (retain the primary box).

bool clamp9(I *m,int n,L mi,I *out){
 I l[36];copy(m,m+n,l);
 sort(l,l+n,[](I a,I b){return a.l!=b.l ? a.l>b.l : a.r<b.r;});
 L c=0,prev=0;int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,mi),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a&&(m[i].cost==1||prev>=a))continue;
  do{
   if(++num>9)return false;
   prev=c;c=c?min(num==2?(37321*c+9999)/10000:4*c,b):min(b,firstcap);
   out[num-1].r=c;
  }while(c<a||(m[i].cost==2&&prev<a));
 }
 for(;num<9;num++){c=min(S,c*4);out[num].r=c;}
 c=prev=4*S;num=0;
 for(int i=0;i<n;i++){
  L a=max(l[i].l,mi),b=min(l[i].r,S);
  if(a>b)return false;
  if(c<=b&&(l[i].cost==1||prev<=b))continue;
  do{
   if(++num>9)return false;
   prev=c;c=num==1?a:max(num==9?(10000*c)/37321:c/4,a);
   out[9-num].l=c;
  }while(c>b||(l[i].cost==2&&prev>b));
 }
 for(;num<9;num++){c=max(mi,c/4);out[8-num].l=c;}
 for(int i=0;i<9;i++)if(out[i].l>out[i].r)return false;
 for(int j=0;j<n;j++){
    I v=m[j];int key=-1;
    for(int i=0;i<9;i++)if(!(v<out[i]||out[i]<v))key=key==-1?i:-2;
    if(key==-1)return false;
    if(key>=0)out[key]=I(max(v.l,out[key].l),min(v.r,out[key].r));
 }
 return true;
}

struct Cover {
  I palette[9];
  V found[64],A[8];I known[9];int k=0;
  struct Cell { int id; unsigned forced[8];int len; };
  Cell cells[1000];int nc=0;bool collect=false;
  bool record(V B,int id){
   if(!collect)return n>=need;
   if(nc>=1000||n>=64)return true;
   Cell &c=cells[nc++];c.id=id;c.len=0;
   for(int i=0;i<na;i++){
     I a=norm(B-A[i]);
     if(!low(i) && (a.r>=S&&(a.l<=S||a.r>=D2.l)))continue;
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
 bool all=false;
  bool viable(V B,I *base,int nb){
   I vals[36];int count=nb;
   for(int i=0;i<na;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d||(family>=2&&(i==2||i==4)&&S<d.l))return false;
    // All designated isolate contacts must be low. Else
    // allow a free high contact if d meets 1 or D2.
    if(low(i) || d.r<S || (S<d.l&&d.r<D2.l)){ bool found=false;for(int j=0;j<9;j++)if(!(palette[j]<d||d<palette[j])){found=true;break;}if(!found)return false; if(!all)vals[count++]=d; }
   }
   if(all)return true;copy(base,base+nb,vals);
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
void setscale(I ds){D2=ds;firstcap=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).r;}
L minsep(){return max(S/262144,(2*S-D2.r)/65536);}

// Returns true unless this parameter box is certified impossible.
// vals has already been sorted and checked by fit.
bool population(V* A,I* vals,int nb,int depth){
 if(depth<7)return true;
 V X=A[0],Y=A[1],W=A[2],N=A[3],R=A[4],S0=A[5],Z=A[6];
 L mi=minsep();
 I augmented[36];copy(vals,vals+nb,augmented);
 if(mi>firstcap)return false;
 augmented[nb++]=I(mi,firstcap);vals=augmented;
 if(!fit(vals,nb))return false;
 I known[11];int n=0;
 for(int i=0;i<nb;i++)if(!n||known[n-1]<vals[i])known[n++]=vals[i];
 assert(n<=9);
 for(int i=0;i<n;i++)mi=max(mi,known[i].l>>(2*(9-n+i)));
 I palette[9]; if(!clamp9(vals,nb,mi,palette))return false;mi=max(mi,palette[0].l);
 if(n==9){
    copy(palette,palette+9,known);
    for(int j=0;j<nb;j++){
 I v=vals[j];int key=-1;
 for(int i=0;i<9;i++)if(!(v<known[i]||known[i]<v))key=key==-1?i:-2;
 if(key==-1)return false;
 if(key>=0)known[key]=I(max(v.l,known[key].l),min(v.r,known[key].r));
}
    known[9]=1;known[10]=D2;
    V P=(family==2||family==3||family>11)?R:W;
    V E=((family==2||family==3||family>11)?N:S0)-P;
    auto meets=[&](I x,int n){for(int i=0;i<n;i++)if(!(known[i]<x||x<known[i]))return true;return false;};
    int ct=0;
    for(I a:known)for(I b:known){
      I xx=(1+a-b)/2,yy=a-sq(xx);if(yy.r<0)continue;
      I q=rt(yy);
      for(int sg:{-1,1}){
        V B=P+E*xx+rot(E)*(sg*q);
        if(!meets(norm(B-X),9)||!meets(norm(B-Y),low(1)?9:11))continue;
        if(meets(norm(B-((family==2||family==3||family>11)?W:N)),11)&&meets(norm(B-((family==2||family==3||family>11)?S0:R)),11)&&meets(norm(B-Z),low(6)?9:11))ct++;
      }
    }
    
    if(ct<need){filters[0]++;return false;}
    // h=3, t>=4: opposite terminal diameter supplies both endpoints
    // at low distance to each of the middle single edge ends W,R,
    // and at most unit to all measured anchors.
    if(family>=2&&family<=9&&!(family==4&&na==8)){
    V spare[242];int np=0;
    for(int i=0;i<9;i++)for(int j=0;j<10;j++){
      I a=known[i],b=known[j],xx=(1+a-b)/2,yy=a-sq(xx);if(yy.r<0)continue;
      I q=rt(yy);
      for(int sg:{-1,1}){
        V B=P+E*xx+rot(E)*(sg*q);
        bool ok=true;
        for(int k=0;k<na;k++)if(!meets(norm(B-A[k]),low(k)||k==2||k==4?9:10))ok=false;
        if(ok)spare[np++]=B;
      }
    }
    bool ok=false;
    for(int i=0;i<np;i++)for(int j=i+1;j<np;j++){
      I l=norm(spare[i]-spare[j]);
      if(!(l<D2||D2<l))ok=true;
    }
    if(!ok){filters[0]++;return false;}
    }

 }
 Cover c; copy(palette,palette+9,c.palette);if(n==9){c.all=true;copy(known,known+9,c.known);}
 copy(A,A+na,c.A);c.minSq=mi;
 bool ok=c.run({I(-2*S,2*S),I(-2*S,2*S)},vals,nb);
 visits[0]+=c.visits;
 if(!ok){filters[1]++;return false;}
 if(depth>=10 && n>=5&&n<9){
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

int f2(array<I,3> box,int depth){
 auto [x,y,z]=box;
 I p=x*y; setscale(1+p); if(I(205)<1000*p)return 1;
 I f=F(x),g=F(y),h=F(x-y),d=rt(D2),w=rt(I(minsep(),minsep()));
 if(I(9818)<3125*(x+y+4*rt(p)+2*rt(p*d/(d+1)))/d)return 1;
 if(I(9818)<3125*(x+y+4*rt(p)+2*w+(family? w:z))/d)return 1;
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h};
 V X{0,f},Y{0,h-g},Z;
 I v[11]={sq(x),sq(y),sq(f+g-h),sq(x)/4+sq(h-g),sq(y)/4+sq(h-f),sq(z)};
 if(family==0){
   V o=off(x,y,z,h,d);
   Z=W+o;
   v[6]=sq(x)+sq(z)-2*x*o.x;
   v[7]=1+sq(z)-(x-y)*o.x-2*h*o.y;
   v[8]=1+sq(z)-x*o.x-2*f*o.y;
   v[9]=sq(o.x-x/2)+sq(o.y-h+g);
 }else{
   Z=N+(X-N)*(1-sq(z)/2)+rot(X-N)*(z*F(z));
   v[6]=norm(Z-Y);v[7]=norm(Z-S0);v[8]=norm(Z-W);v[9]=norm(Z-R);
 }
 v[10]=I(2*S-D2.r,S);
 L mi=minsep();for(I a:v)if(a.r<mi)return 1;
 if(!fit(v,11))return 2;
 V pts[]={X,Y,W,N,R,S0,Z};
 if(!population(pts,v,11,depth))return 3;
 return 0;
}
int asym(Box box,int depth){
 auto [x,y,z,t]=box;
 I p=x*y*z;
 
 I u=y*z,v=x*z;
 setscale(1+x*u); if(I(205)<1000*x*u)return 1;
 I i=(x-u)/2,j=(y-v)/2,g=rt(1-sq(i)),k=rt(1-sq(j));
 I f=F(x),h=F(y),r=(x/2+i)/(f+g),s=(y/2+j)/(h+k);
 I XQ=sq(u)*(1+sq(r))/4,YB=sq(v)*(1+sq(s))/4;
 V W{1-x*i,x*g},N{1,0},R{0,0},S0{y*j,y*k};
 V X{XQ/2,u*(f+x*r/2)/2},Y{1-YB/2,v*(h+y*s/2)/2};

 if(I(9818)<3125*(rt(sq(x)+sq(y)+2*p)+6*rt(p))/rt(D2))return 1;
 V C=mode?W:R,B=mode?X:Y;
 V Z=C+(B-C)*(1-sq(t)/2)+rot(B-C)*(t*F(t));
 I vals[24]={sq(x),sq(y),1+XQ*YB/2-2*X.y*Y.y,XQ,norm(X-S0),norm(Y-W),YB,1-2*x*y*(g*k-i*j-z),
   sq(t),norm(Z-N),norm(Z-S0),norm(Z-(mode?Y:X)),norm(Z-(mode?R:W)),I(2*S-D2.r,S)};
 int nb=14;
 auto two=[&](int a,int b){I x=vals[a],y=vals[b];vals[nb]=I(min(x.l,y.l),max(x.r,y.r));vals[nb++].cost=2;};
 two(3,4);two(5,6);
 if(x<y||y<x){two(0,1);two(3,6);two(4,5);}
 L mi=minsep();for(int j=0;j<nb;j++)if(vals[j].r<mi)return 1;
 if(!fit(vals,nb))return 2;
 V pts[]={X,Y,W,N,R,S0,Z};
 if(!population(pts,vals,nb,depth))return 3;
 return 0;
}

bool further4(I t,int depth,int sign,V *a,int leaf,int pivot,I *base,L mi){
 I vals[18];copy(base,base+12,vals);
 if(t.r<root(mi))return false;
 V e=a[pivot]-a[leaf];
 V Q=a[leaf]+e*(sq(t)/(2*D2))+rot(e)*(sign*t/rt(D2)*F(t/rt(D2)));
 int n=12;
 for(int i=0;i<7;i++)if(i!=pivot){
  I d=(i==leaf?sq(t):norm(Q-a[i]));
  if(d.r<mi||d.l>S)return false;
  vals[n++]=d;
 }
 if(!fit(vals,n))return false;
 if(!depth){V pts[8];copy(a,a+7,pts);pts[7]=Q;na=8;need=15;bool ok=population(pts,vals,n,16);na=7;need=16;return ok;}
 L m=(t.l+t.r)/2;
 return further4(I(t.l,m),depth-1,sign,a,leaf,pivot,base,mi)||further4(I(m,t.r),depth-1,sign,a,leaf,pivot,base,mi);
}
int f1f0(array<I,3> box,int depth){
 auto [x,y,z]=box;
 I p=x*y; setscale(1+p);
 if(I(205)<1000*p||z<p)return 1;
 I v=p/z;v.r=min(v.r,S);if(v.l>v.r)return 1;
 I h=F(x-y),f=F(x);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 // Two jump bounds, one more ordinary gap and three fully marked internal turns
 I d=rt(D2),w=rt(I(minsep(),minsep())),boundang=(x+y+z+v+4*rt(p))/d;
 if(I(9818)<3125*boundang)return 1;
 V e=(R-W)*(((z+v)/2)/D2)+rot(R-W)*(F(z-v)/D2);
 V Z=W+e*z,T=R-e*v;
 I vals[12]={sq(x),sq(y),sq(z),sq(v),norm(X-R),norm(X-Z),norm(X-T),
      norm(Z-N),norm(Z-S0),norm(T-N),norm(T-S0),I(2*S-D2.r,S)};
 L mi=minsep();for(I w:vals)if(w.r<mi)return 1;
 if(!fit(vals,12))return 2;
 V pts[]={X,Z,W,N,R,S0,T};
 if(!population(pts,vals,12,depth))return 3;
 if(depth==16){
   printf("Q4 at 2^-34: x[%lld,%lld] y[%lld,%lld] z[%lld,%lld]\n",(long long)x.l,(long long)x.r,(long long)y.l,(long long)y.r,(long long)z.l,(long long)z.r);
   for(int i:{1,3,5,6})for(int sign:{-1,1})if(further4(I(S/512,S),18,sign,pts,i,(i==1||i==6)?7-i:8-i,vals,mi))return 0;
   return 2;
 }
 return 0;
}
int f1same(array<I,3> box,int depth){
 auto [x,y,z]=box;
 I p=x*y; setscale(1+p);
 if(I(205)<1000*p||z<p)return 1;
 I v=p/z;v.r=min(v.r,S);if(v.l>v.r)return 1;if(mode)swap(v,z);
 I h=F(x-y),f=F(x);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 // Two jump bounds, one more ordinary gap and three fully marked internal turns
 I d=rt(D2),w=rt(I(minsep(),minsep())),boundang=(x+y+z+v+4*rt(p))/d;
 if(I(9818)<3125*boundang)return 1;
 V e=(R-W)*(((z+v)/2)/D2)+rot(R-W)*(F(z-v)/D2);
 V Z=W+e*z,T=R-e*v, Y=mode?R-e*(v/2)+rot(e)*F(v):W+e*(z/2)-rot(e)*F(z);
 if(mode)Z=T;
 I vals[12]={sq(x),sq(y),mode?sq(v):sq(z),norm(X-R),norm(X-Y),norm(X-Z),norm(Y-(mode?W:R)),norm(Y-N),norm(Y-S0),
      norm(Z-N),norm(Z-S0),I(2*S-D2.r,S)};
 L mi=minsep();for(I w:vals)if(w.r<mi)return 1;
 if(!fit(vals,12))return 2;
 V pts[]={X,Y,W,N,R,S0,Z};
 if(!population(pts,vals,12,depth))return 3;
 return 0;
}
int f1cross(Box b,int depth){
 auto [x,y,z,v]=b;
 I p=x*y; setscale(1+p);
 if(I(205)<1000*p||v<p||z<p)return 1;
 if(I(9818)<3125*(x+y+rt(sq(z)+sq(v)+2*p)+4*rt(p))/rt(D2))return 1;
 I h=F(x-y),f=F(x);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 V A=mode?R:W,C=mode?W:R;
 I k=p/z;k.r=min(k.r,S);
 V e=(C-A)*(((z+k)/2)/D2)+rot(C-A)*(F(z-k)/D2);
 V Z=A+e*z;
 I j=p/v;j.r=min(j.r,S);
 V l=(Z-C)*((v-j)/2)+rot(Z-C)*F(v-j);
 V T=C+l*v,Y=C+l*(v/2)-rot(l)*F(v);
 I vals[18]={sq(x),sq(y),norm(X-R),sq(z),norm(Z-N),norm(Z-S0),norm(Z-X),sq(v),norm(T-N),norm(T-S0),norm(T-X),norm(T-A),
 norm(Y-A),norm(Y-N),norm(Y-S0),norm(Y-Z),norm(Y-X),I(2*S-D2.r,S)};
 L mi=minsep();for(I w:vals)if(w.r<mi)return 1;
 if(!fit(vals,18))return 2;
 V pts[]={X,Y,W,N,R,S0,Z,T};
 if(!population(pts,vals,18,depth))return 3;
 return 0;
}
bool wing(I a,int steps,V B,V U,V* pts,int omit,I* v,L mi){
 if(a.r<root(mi)||a<D2-1)return false;
 V Z=B+(U-B)*(sq(a)/2)+rot(U-B)*(a*F(a));
 if(I(9818)<3125*((a+6*rt(D2-1)))/rt(D2))return false;
 I slots[22];copy(v,v+14,slots);
 for(int i=0;i<7;i++){
    if(i==omit)continue;
    I z=norm(Z-pts[i]);if(z.r<mi||z.l>S)return false;
    slots[i+14]=z;
 }
 slots[14+omit]=sq(a);
 if(!fit(slots,21))return false;
 if(!steps)return true;
 L m=(a.l+a.r)/2;
 return wing(I(a.l,m),steps-1,B,U,pts,omit,v,mi)||wing(I(m,a.r),steps-1,B,U,pts,omit,v,mi);
}
int f1b2(Box box,int depth){
 auto [x,y,z,v]=box;
 I p=x*y; setscale(1+p);
 if(I(205)<1000*p)return 1;
 if(I(9818)<3125*(x+y+6*rt(p))/rt(D2))return 1;
 I h=F(x-y),f=F(x),a=F(z),k=F(v);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 V Y=W+(X-W)*(1-sq(z)/2)-rot(X-W)*(z*a);
 V T=R+(N-R)*(1-sq(v)/2)-rot(N-R)*(v*k);
 I dz=norm(Y-S0);
 I b=(x-y)/2,m=(sq(y)-2*x*y)/(4*(f+h)),r2=sq(y)/4+sq(m),r=rt(r2);
 dz=sq(r*a+z*F(r));
 V YR{-y/2-x*sq(z)/4+f*z*a,m-f*sq(z)/2-x*z*a/2};
 V UW{x-b*sq(v)/2-h*v*k,h*sq(v)/2-b*v*k};
 I ny=1+sq(x*z)/2-2*x*z*f*a,ux=1+r2*sq(v)/2-2*r*v*F(r)*k;
 I vals[14]={sq(x),sq(y),r2,sq(z),ny,dz,norm(YR),sq(v),norm(UW),1+sq(y)-2*y*(b*(sq(v)/2-1)+v*k*h),ux,norm(Y-T),I(2*S-D2.r,S)};
 vals[13]=I(vals[3].l,dz.r<vals[3].l?vals[3].l:dz.r);vals[13].cost=2;if(dz<vals[3])return 1;
 L mi=minsep();for(I w:vals)if(w.r<mi)return 1;
 if(!fit(vals,14))return 2;
 V pts[]={X,Y,W,N,R,S0,T};
 if(depth>=7&&(!wing(I(S/512,S),depth+2,W,Y,pts,1,vals,mi)||!wing(I(S/512,S),depth+2,R,T,pts,6,vals,mi)))return 2;
 if(!population(pts,vals,14,depth))return 3;
 return 0;
}

int full(array<I,3> box,int depth){
 auto [x,y,z]=box;
 I p=x*y; setscale(1+p);
 if(I(205)<1000*p||z<p||z<(mode?y:x))return 1;
 I v=p/z;v.r=min(v.r,S);if(v.l>v.r)return 1;
 I h=F(x-y),f=F(x);
 V W{-x/2,0},N{x/2,0},R{y/2,h},S0{-y/2,h},X{0,f};
 // Two actual turns plus one other ordinary gap and at least three internal turns
 I d=rt(D2),w=rt(I(minsep(),minsep())),boundang=(x+y+z+v+2*rt(p)+3*w)/d;
 if(I(9818)<3125*boundang)return 1;
 if(I(9818)<3125*(x+y+z+v+2*rt(p)+2*rt(p*d/(d+1)))/d)return 1;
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
int asym8(Box box,int depth){
 auto [x,y,z,t]=box;
 I p=x*y*z;
 if(t<p)return 1;
 I u=y*z,v=x*z;
 setscale(1+x*u); if(I(205)<1000*x*u)return 1;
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
 int start=0,end=14;
 if(argc==2){
   start=atoi(argv[1]);end=start+1;
   assert(start>=0 && start<14 );
 } else assert(argc==1);
 for(int j=start;j<end;j++){

   family=j;mode=(j==3||j==6||j==8||j==11||j==13);
   na=(j==7||j==8||j>=10)?8:7;need=23-na-(j==9?2:0);nlow=j==4?1:2;
   long long ct[4]{};
   fill(filters,filters+5,0);
   visits[0]=visits[1]=0;
   I a(S/512,S);
   array<I,3> small{a,a,a};
   if(j<2)run(small,0,17,f2,ct);
   else if(j<4)run(Box{a,a,I(0,S),a},0,16,asym,ct);
   else if(j==4)run(small,0,16,f1f0,ct);
   else if(j<7)run(small,0,16,f1same,ct);
   else if(j<9)run(Box{a,a,a,a},0,17,f1cross,ct);
   else if(j==9)run(Box{a,a,a,a},0,16,f1b2,ct);
   else if(j<12)run(small,0,15,full,ct);
   else run(Box{a,a,I(0,S),a},0,15,asym8,ct);
   printf("case %d open %lld bounds %lld stabs %lld population %lld (circles %lld cover %lld bins %lld) visits %lld %lld\n",j,ct[0],ct[1],ct[2],ct[3],filters[0],filters[1],filters[2],visits[0],visits[1]);
   fflush(stdout);
   assert(ct[0]==0);
 }
}
