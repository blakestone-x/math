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
// Eight-anchor exclusions at a single diameter edge, with a common actual palette.
// Based on 2371, 2389 and 2400. Modes 0:A, 1:FR, 2:FW, 3:FC, 4:CC.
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
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I norm(V a){return sq(a.x)+sq(a.y);}

template<size_t K> void run(array<I,K> box,int depth,int cap,int (*test)(array<I,K>,int),long long *ct){
 int r=test(box,depth);
 if(r||depth==cap){ct[r]++;return;}
 for(int mask=0;mask<(1<<K);mask++){
  auto b=box;
  for(size_t k=0;k<K;k++){
   assert((b[k].r-b[k].l)%2==0);
   L m=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=m;else b[k].r=m;
  }
  run(b,depth+1,cap,test,ct);
 }
}

I D2;
const int nAnch=8, need=15;
int mode, side;
// W,R are first; both have their sole diameter partner already present.
// Nine ranks for noncut selections, ten for actual cuts, otherwise eleven.
int budget(int i){
 if(i<2)return 10;
 if(mode==0)return (i==2||i==7)?9:11;
 if(mode<=2)return (i==4||i==5)?9:11;
 if(mode==3)return (i==4||i==5)?10:(i==6?9:11);
 return i<6?10:11;
}

// Stab rank two with multiplier 3.733; subsequent stabs use four.
bool fit(I *m,int n){
 assert(n>=1&&n<=28);
 sort(m,m+n,[](I a,I b){return a.r==b.r?a.l>b.l:a.r<b.r;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/262144),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>9)return false;
   c=c?min(num==2?(3733*c+999)/1000:4*c,b):b;
  }while(c<a);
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
   for(int i=0;i<nAnch;i++){
     I a=norm(B-A[i]);
     if(budget(i)>9 && (a.r>=S&&(a.l<=S||a.r>=D2.l)))continue;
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
   I vals[28];int count=nb;
   for(int i=0;i<nAnch;i++){
    I d=norm(B-A[i]);
    if(d.r<minSq||D2<d)return false;
    if(budget(i)<11 && d.l>S)return false;
    if(budget(i)==9 || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>3000)return true;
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

V operator*(I s,V p){return {s*p.x,s*p.y};}
V J(V p){return {-p.y,p.x};}
I dot(V p,V q){return p.x*q.x+p.y*q.y;}
I F(I x){return rt(1-sq(x)/4);}
bool cut(I& u,I v){
 if(u<v||v<u)return false;
 u=I(max(u.l,v.l),min(u.r,v.r));return true;
}
using Box=array<I,3>;

long long vcnt=0,ucnt=0,checks=0,ntests=0;
bool remain(I *v,int nv,V *sites,int depth,L ms){
 I known[11];int k=0;
 for(int i=0;i<nv;i++)if(!k||known[k-1]<v[i]){
  if(k==9)return false;
  known[k++]=v[i];
 }

 for(int j=0;j<k;j++)ms=max(ms,known[j].l>>(2*(9-k+j)));
 checks++;
 if(k==9){
  known[9]=1;known[10]=D2;
  auto meets=[&](I d,int iLim){
   for(int i=0;i<iLim;i++)if(!(known[i]<d||d<known[i]))return true;
   return false;
  };
  I inv=I(1)/(2*sites[1].x);
  auto enough=[&](auto &self,int loc)->bool{
  int n=0;
  for(int l=0;l<10;l++)for(int r=0;r<10;r++){
   I co=(known[l]-known[r]+D2)*inv;
   I he=known[l]-sq(co);
   if(he.r<0)continue;
   I ht=rt(he);
   for(int sign:{1,-1}){
    V pt{co,sign*ht};bool ok=true;
    for(int j=2;j<nAnch&&ok;j++)ok=meets(norm(pt-sites[j]),budget(j));
    if(ok&&++n>=need){
      // Same rank-nine subinterval across every auxiliary.
      if(loc>=4||depth<10)return true;
      I p=known[8];L m=(p.l+p.r)/2;
      if(m==p.l)return true;
      known[8].r=m;bool left=self(self,loc+1);
      known[8]=I(m,p.r);bool right=left||self(self,loc+1);
      known[8]=p;
      return right;
    }
   }
  }
  return false;}; return enough(enough,0);
 }
 if(depth<8||(k<=6&&depth<9))return true;
 Cover c;copy(sites,sites+nAnch,c.A);c.minSq=ms;c.k=k;copy(known,known+k,c.known);
 bool ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,nv);

 // A second pass with common bins for every missing palette rank.
 if(ans&&k>=6&&depth>=12){
  c.collect=true;c.visits=0;c.n=0;
  ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,nv)||c.replay();
 }

 ntests+=c.visits;
 return ans;
}

I half(S/2,S/2);
I gap(I x,I y){return 2*F(x)*F(y)+half*x*y;}
I chord(I x,I y){return x*F(y)+y*F(x);}
I cross(I x,I y){return 1-2*x*y*(F(x)*F(y)-x*y/4);}
I ratio(I z,I d){I v=(d-2*z)/(4*(F(z)+F(z-d)));return d*rt(sq(half)+sq(v));}
bool meet(V &x,V y){return cut(x.x,y.x)&&cut(x.y,y.y);}
I anglecos(I x){return rt(1-sq(x));}

// Mode 0. Opposite helper pair Z,T. The selected sites are N and Y.
int twoSelected(Box b,int depth){
 auto [u,v,q]=b; I x=side?u:u*v,z=side?u*v:u,p=u*v*q;
 if(159<1000*p)return 1;
 D2=1+p;
 I m2=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 L mi=max(S/262144,m2.l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low)return 1;
 I a=side?q*v:q,d=side?q:q*v;
 if(!cut(a,I(0,2*S))||!cut(d,I(0,2*S)))return 1;
 I f=F(x),g=F(x-a),G=F(z),H=F(z-d);
 I c=(a-2*x)/(4*(f+g)),A=(d-2*z)/(4*(G+H));
 I y2=sq(a)*(sq(half)+sq(c)),t2=sq(d)*(sq(half)+sq(A));
 if(!cut(y2,low)||!cut(t2,low))return 1;
 I D=rt(D2);
 V e{(x+a)/(2*D),-g/D},r{(z+d)/(2*D),H/D};
 V W{0,0},R{D,0},N=x*e,Z=z*r;
 V dS=a*(-half*e+c*J(e)),dT=d*(-half*r-A*J(r));
 V S0=R+dS,T=R+dT;
 I vals[9]={sq(x),y2,sq(z),t2,norm(Z-N),1-p-2*dot(dT,N),
             1-p-2*dot(dS,Z),norm(dS-dT),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z)))return 1;
 for(auto &l:vals)if(!cut(l,low))return 1;
 if(!fit(vals,9))return 2;
 // For extra witnesses, u = WO is locally bisected. Both halves share the midpoint.
 {
    if(depth<4)return 0;
    I o[19];V st[8]={W,R,N,S0,Z,T,{}};
    auto present=[&](auto& self,I u,int h)->bool{
      ucnt++;
      I delta=p;
      I u1=(sq(u)-delta)/2,u2=rt(sq(u)-sq(u1));
      I e0=u2-x*f,b0=u1-sq(x)/2;
      V O=u1*S0-u2*J(S0);
      I l[5]={sq(u),sq(e0)+sq(b0),D2+delta+2*dot(dS,O),1+delta+2*dot(dS-dT,O),norm(O-Z)};
      if(!cut(l[2],norm(O-R))||!cut(l[3],norm(O-T)))return false;
      for(int j=0;j<5;j++)if(!cut(l[j],low))return false;
      copy(vals,vals+9,o);copy(l,l+5,o+9);
      int nn=14;
      {
       I alpha=p/u;
       if(!cut(alpha,I(0,2*S)))return false;
       I h0=F(u-alpha),f0=F(u),b1=(alpha-2*u)/(4*(h0+f0));
       V e2=((u-alpha)/2)*S0-h0*J(S0);
       V L0=alpha*(half*e2+b1*J(e2));
       V Y=S0+L0; st[7]=Y;
       I v[5]={norm(dS+L0),sq(alpha)*(sq(half)+sq(b1)),1-2*dot(L0,N),1-p-2*dot(dS+L0,Z),norm(dS+L0-dT)};
       if(!cut(v[2],norm(Y-N))||!cut(v[3],norm(Y-Z)))return false;
       for(auto t:v){if(!cut(t,low))return false;o[nn++]=t;}
      }
      if(!fit(o,nn))return false;
      if(u.r-u.l<=max(L(1),x.r-x.l)){st[6]=O;return remain(o,nn,st,depth,mi);}
      if(h>=9&&depth>=10){st[6]=O;if(!remain(o,nn,st,depth,mi))return false;}
      L mid=(u.r+u.l)/2;
      return self(self,I(u.l,mid),h+1)||self(self,I(mid,u.r),h+1);
    };
    L yl=x.l;
    if(yl>S||!present(present,I(yl,S),0))return 3;
 }
 return 0;
}

// Modes 1 and 2. Opposite then same marked side.
int fullPair(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;if(159<1000*p)return 1;
 D2=1+p;
 L mi=max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S),v=p/z;
 if(!cut(v,I(0,S)))return 1;
 I D=rt(D2),f=F(x),h=F(x-y),zt=F(z),zh=F(z-v);
 I c=(y-2*x)/(4*(f+h)),A=(v-2*z)/(4*(zt+zh));
 V W{0,0},R{D,0},e{(x+y)/(2*D),-h/D},r{(z+v)/(2*D),zh/D};
 V N=x*e,C=-y*e,B=y*(-half*e+c*J(e));
 V S0=R+C,X=R+B;
 V Z=z*r,E=-v*r,T=R+E;
 I H=F(z-v),h1=F(v);
 V G=(mode==2)?v*(-half*r-A*J(r)):z*(half*r-((2*v-z)/(4*(H+h1)))*J(r));
 V P=(mode==2)?R+G:G;
 I vals[16]={sq(x),sq(y),sq(z),sq(v),norm(Z-N),1-p-2*dot(E,N),1-p-2*dot(C,Z),norm(C-E),
       norm(B),norm(B-E),1-p-2*dot(B,Z),norm(G),(mode==2)?norm(G-C):1-p-2*dot(C,G),
       (mode==2)?1-p-2*dot(G,N):norm(G-N),(mode==2)?norm(B-G):1-p-2*dot(B,G),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z))||!cut(vals[10],norm(X-Z))||
    !cut(vals[12],norm(P-S0))||!cut(vals[13],norm(P-N))||!cut(vals[14],norm(P-X)))return 1;
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,16))return 2;
 V sites[8]={W,R,N,S0,X,P,Z,T};
 if(depth>=9&&!remain(vals,16,sites,depth,mi))return 3;
 return 0;
}

// Mode 3. Full jump and one occupied jump.
int fullCut(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;if(159<1000*p)return 1;
 I d=p/z;if(!cut(d,I(0,2*S)))return 1;
 I t=ratio(z,d);if(!cut(t,I(S/512,S)))return 1;
 D2=1+p;I D=rt(D2);
 L mi=max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low||sq(y)<low||sq(t)<low)return 1;
 I f=F(x),g=F(x-y),G=F(z),H=F(z-d);
 V W{0,0},R{D,0},e{(x+y)/(2*D),-g/D},r{(z+d)/(2*D),H/D};
 V N=x*e,Z=z*r;
 I d2=z*gap(z,t);
 V dS=-y*e,dT={-t*(t+d2)/(2*D),-t*F(t-d2)/D},dX=y*(-half*e+((y-2*x)/(4*(f+g)))*J(e));
 if(!meet(dT,d*(-half*r-((d-2*z)/(4*(G+H)))*J(r))))return 1;
 V S0=R+dS,T=R+dT,Y=T-Z,X=R+dX;
 I s1=(2-p)/(2*D),s2=1/D,s3=(1+s2)/2;
 I ac=s2*s3-anglecos(s2)*anglecos(s3),as=s2*anglecos(s3)+anglecos(s2)*s3;
 I c0=s1*(2*sq(ac)-1)-2*ac*as*anglecos(s1);
 if(dot(S0-N,Y)<-D*c0)return 1;
 I vals[12]={sq(x),sq(y),sq(z),sq(t),norm(Z-N),1-p-2*dot(dT,N),1-p-2*dot(dS,Z),norm(dS-dT),
   norm(dX),1-p-2*dot(dX,Z),norm(dX-dT),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z))||!cut(vals[9],norm(X-Z)))return 1;
 for(auto &v:vals)if(!cut(v,low))return 1;
 if(!fit(vals,12))return 2;
 if(depth<4)return 0;
 V st[8]={W,R,N,S0,Z,T,X,{}};
 auto third=[&](int rd)->bool{
  bool sw=rd==1;
  I y0=sw?t:z,y1=sw?z:t;
  V B=sw?Z-R:T, L0=sw?Z:dT, H0=sw?N:dS;
  V U=sw?dS:N;
  auto rec=[&](auto &self,I r)->bool{
   vcnt++;
   I v=chord(y0,r);if(!cut(v,I(0,S)))return false;
   V P0=(sq(v)/2)*B+(v*F(v))*J(B);
   V P=sw?R+P0:P0;
   V YY=sw?Z-T:Y; V PP=(sw?T:Z)+(sq(r)/2)*YY+(r*F(r))*J(YY);
   if(!meet(P,PP))return false;
   P0=sw?P-R:P;
   I l[6]={sq(v),sq(r),cross(y1,r),1+2*dot(L0-H0,P0),norm(P0-U),norm(P-X)};
   if(!cut(l[2],D2+2*dot(L0,P0))||!cut(l[3],norm(P-(sw?N:S0))))return false;
   if(!sw&&!cut(l[5],1+2*dot(dT-dX,P)))return false;
   for(auto&a:l)if(!cut(a,low))return false;
   I g[18];copy(vals,vals+12,g);copy(l,l+6,g+12);
   if(!fit(g,18))return false;
   if(r.r-r.l<=x.r-x.l){st[7]=P;return remain(g,18,st,depth,mi);}
   L m=(r.l+r.r)/2;
   return self(self,I(r.l,m))||self(self,I(m,r.r));
  };
  return rec(rec,I(root(mi),S));
 };
 if(!third(0)&&!third(1))return 3;
 return 0;
}

// Mode 4. Two occupied jumps.
int twoCuts(Box b,int depth){
 auto [x,z,y]=b;
 I a=y*gap(x,y),p=x*a;if(130<1000*p)return 1;
 I d=p/z;if(!cut(d,I(0,2*S)))return 1;
 I t=ratio(z,d);if(!cut(t,I(S/512,S)))return 1;
 D2=1+p; I D=rt(D2);
 L mi=max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low||sq(y)<low||sq(t)<low)return 1;
 I f=F(x),g=F(x-a),G=F(z),H=F(z-d);
 V W{0,0},R{D,0},e{(x+a)/(2*D),-g/D},r{(z+d)/(2*D),H/D};
 V N=x*e,Z=z*r;
 I a2=x*gap(x,y),d2=z*gap(z,t);
 V dS={-y*(y+a2)/(2*D),y*F(y-a2)/D},dT={-t*(t+d2)/(2*D),-t*F(t-d2)/D};
 if(!meet(dS,a*(-half*e+((a-2*x)/(4*(f+g)))*J(e)))||!meet(dT,d*(-half*r-((d-2*z)/(4*(G+H)))*J(r))))return 1;
 V S0=R+dS,T=R+dT,X=S0-N,Y=T-Z;
 I s1=(2-p)/(2*D),s2=1/D,s3=(1+s2)/2;
 I ac=s1*s2-anglecos(s1)*anglecos(s2),as=s1*anglecos(s2)+anglecos(s1)*s2;
 I c0=ac*s3-as*anglecos(s3);
 if(dot(X,Y)<1-2*sq(c0))return 1;
 I vals[9]={sq(x),sq(y),sq(z),sq(t),norm(Z-N),1-p-2*dot(dT,N),1-p-2*dot(dS,Z),norm(dS-dT),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z)))return 1;
 for(auto &v:vals)if(!cut(v,low))return 1;
 if(!fit(vals,9))return 2;
 if(depth<4)return 0;
 V st[8]={W,R,N,S0,Z,T,{},{}};
 auto third=[&](I *o,V O,int rd)->bool{
  bool sw=rd==1;
  I y0=sw?t:z,y1=sw?z:t;
  V B=sw?Z-R:T, L0=sw?Z:dT, H0=sw?N:dS;
  V U=sw?dS:N;
  auto rec=[&](auto &self,I r)->bool{
   vcnt++;
   I v=chord(y0,r);if(!cut(v,I(0,S)))return false;
   V P0=(sq(v)/2)*B+(v*F(v))*J(B);
   V P=sw?R+P0:P0;
   V YY=sw?Z-T:Y; V PP=(sw?T:Z)+(sq(r)/2)*YY+(r*F(r))*J(YY);
   if(!meet(P,PP))return false;
   P0=sw?P-R:P;
   I l[6]={sq(v),sq(r),cross(y1,r),1+2*dot(L0-H0,P0),norm(P0-U),norm(P-O)};
   if(!cut(l[2],D2+2*dot(L0,P0))||!cut(l[3],norm(P-(sw?N:S0))))return false;
   for(auto&a:l)if(!cut(a,low))return false;
   I g[20];copy(o,o+14,g);copy(l,l+6,g+14);
   if(!fit(g,20))return false;
   if(r.r-r.l<=x.r-x.l){st[7]=P;return remain(g,20,st,depth,mi);}
   L m=(r.l+r.r)/2;
   return self(self,I(r.l,m))||self(self,I(m,r.r));
  };
  return rec(rec,I(root(mi),S));
 };
 auto second=[&](auto& self,I q)->bool{
   ucnt++;
   I u=chord(x,q);if(!cut(u,I(0,S)))return false;
   V O=(sq(u)/2)*S0-(u*F(u))*J(S0);
   if(!meet(O,N+(sq(q)/2)*X-(q*F(q))*J(X)))return false;
   I l[5]={sq(u),sq(q),cross(y,q),1+2*dot(dS-dT,O),norm(O-Z)};
   if(!cut(l[2],D2+2*dot(dS,O))||!cut(l[3],norm(O-T)))return false;
   I o[14];copy(vals,vals+9,o);
   for(int j=0;j<5;j++){if(!cut(l[j],low))return false;o[9+j]=l[j];}
   if(!fit(o,14))return false;
   if(q.r-q.l<=x.r-x.l){st[6]=O;return third(o,O,0)||third(o,O,1);}
   L mid=(q.r+q.l)/2;
   return self(self,I(q.l,mid))||self(self,I(mid,q.r));
 };
 if(!second(second,I(root(mi),S)))return 3;
 return 0;
}

int main(int argc,char **argv){
 assert(argc==2&&argv[1][0]>='0'&&argv[1][0]<='4'&&!argv[1][1]);
 mode=argv[1][0]-'0';
 long long ct[4]{};
 I a(S/512,S);
 if(mode==0){for(side=0;side<2;side++)run(Box{a,a,I(0,2*S)},0,16,twoSelected,ct);}
 if(mode==1||mode==2)run(Box{a,a,a},0,16,fullPair,ct);
 if(mode==3)run(Box{a,a,a},0,14,fullCut,ct);
 if(mode==4)run(Box{a,a,a},0,14,twoCuts,ct);
 printf("mode %d open %lld bounds %lld stabbing %lld extension %lld local %lld %lld tests %lld visits %lld\n",
        mode,ct[0],ct[1],ct[2],ct[3],ucnt,vcnt,checks,ntests);
 fflush(stdout);
 assert(!ct[0]);
}
