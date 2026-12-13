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
// Seven-anchor exclusions using the two rank chains at a single diameter edge.
// Adapted from 2371, 2389 and 2411. Modes in the table of theorem.md.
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
const int nAnch=7, need=16;
int mode;
// W,R are first; both have their sole diameter partner already present.
// Nine ranks for noncut selections, ten for actual cuts, otherwise eleven.
int budget(int i){
 if(i<2)return 10;
 if(mode<=1)return i==6?9:11;
 if(mode>=4)return i==2?9:11;
 if(i==2||i==3)return 10;
 return 11;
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

long long ucnt=0,checks=0,ntests=0;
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
  // Rows: rank at W. Columns: reverse rank at R. One table per sign.
  int qtab[2][10][10] {};
  for(int l=0;l<10;l++)for(int r=0;r<10;r++){
   I co=(known[l]-known[r]+D2)*inv;
   I he=known[l]-sq(co);
   if(he.r<0)continue;
   I ht=rt(he);
   for(int sign:{1,-1}){
    V pt{co,sign*ht};bool ok=true;
    for(int j=2;j<nAnch&&ok;j++)ok=meets(norm(pt-sites[j]),budget(j));
    if(ok){n++;if(l<9&&r<9)qtab[sign>0][l][9-r]=1;}
   }
  }
  if(n>=need){
    int a[2]{};
    for (int h=0;h<2;h++){
      int dp[11][11]{};
      for(int i=0;i<10;i++)for(int j=0;j<10;j++)
       dp[i+1][j+1]=max({dp[i][j+1],dp[i+1][j],dp[i][j]+qtab[h][i][j]});
      a[h]=dp[10][10];
    }
    // A further exposed site on the negative side is named only in modes 2,3.
    bool extra=mode==2||mode==3;
    if(a[0]<(extra?3:4)||a[1]<4||a[0]+a[1]<(extra?8:9))return false;
    {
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
bool meet(V &x,V y){return cut(x.x,y.x)&&cut(x.y,y.y);}


// Lower bound on the rank needed to reach u; vals are clipped and sorted.
int getr(I *v,int n,L u){
 L c=0; int j=0;
 for(int i=0;i<n;i++){
    if(v[i].l<=c)continue;
    while(c<v[i].l){++j;c=c?min(j==2?(3733*c+999)/1000:4*c,v[i].r):v[i].r;
      if(c>=u)return j;}
 }
 return j;
}
bool chain(I *v,int n,I x,I y,I z,I t){
 L a=max(x.l,t.l),b=max(y.l,z.l);
 return getr(v,n,max(a,b))<=5&&getr(v,n,min(a,b))<=4;
}

// Modes 0 and 1: full right, one right selection.
int full(Box b,int depth){
 auto [x,y,z]=b;
 I p=x*y;if(69<1000*p)return 1;
 D2=1+p;
 L mi=max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S),v=p/z;
 if(!cut(v,I(0,(mode?2:1)*S)))return 1;
 I D=rt(D2),f=F(x),h=F(x-y),zt=F(z),zh=F(z-v);
 I c=(y-2*x)/(4*(f+h)),A=(v-2*z)/(4*(zt+zh));
 V W{0,0},R{D,0},e{(x+y)/(2*D),-h/D},r{(z+v)/(2*D),zh/D};
 V N=x*e,C=-y*e,B=y*(-half*e+c*J(e));
 V S0=R+C,X=R+B;
 V Z=z*r,E=mode?v*(-half*r-A*J(r)):-v*r,T=R+E;
 I t2=mode?sq(v)*(sq(half)+sq(A)):sq(v);if(!cut(t2,low))return 1;
 I vals[12]={sq(x),sq(y),sq(z),t2,norm(Z-N),1-p-2*dot(E,N),1-p-2*dot(C,Z),norm(C-E),
       norm(B),norm(B-E),1-p-2*dot(B,Z),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z))||!cut(vals[10],norm(X-Z)))return 1;
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,12)||!chain(vals,12,sq(x),sq(y),sq(z),t2))return 2;
 V sites[7]={W,R,N,S0,Z,T,X};
 if(depth>=9&&!remain(vals,12,sites,depth,mi))return 3;
 return 0;
}

// Modes 2 to 5: right cut continuation (2,3), or measured selection (4,5).
int extension(Box b,int depth){
 auto [x,y,z]=b;
 I a=y*gap(x,y);
 I p=x*a;if((mode==2?60:69)<1000*p)return 1;
 D2=1+p;
 L mi=max(S/262144,sq(rt(D2-I(S/4,S/4))-rt(I(3))/2).l);
 I low(mi,S),v=p/z;
 if(!cut(v,I(0,(mode%2?1:2)*S)))return 1;
 I D=rt(D2),f=F(x),h=F(x-a),zt=F(z),zh=F(z-v);
 I c=(a-2*x)/(4*(f+h)),A=(v-2*z)/(4*(zt+zh));
 V W{0,0},R{D,0},e{(x+a)/(2*D),-h/D},r{(z+v)/(2*D),zh/D};
 V N=x*e,B=a*(-half*e+c*J(e)),C=B;
 V S0=R+C;
 V Z=z*r,E=mode%2?-v*r:v*(-half*r-A*J(r)),T=R+E;
 I t2=mode%2?sq(v):sq(v)*(sq(half)+sq(A));if(!cut(t2,low))return 1;
 {
  I b0=x*gap(x,y);
  V C0={-y*(y+b0)/(2*D),y*F(y-b0)/D};
  if(!meet(C,C0))return 1;
 }
 if(mode%2==0){
  I t=rt(t2),d=z*gap(z,t);
  V E0={-t*(t+d)/(2*D),-t*F(t-d)/D};
  if(!meet(E,E0))return 1;
 }
 I vals[9]={sq(x),sq(y),sq(z),t2,norm(Z-N),1-p-2*dot(E,N),1-p-2*dot(C,Z),norm(C-E),I(2*S-D2.r,S)};
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z)))return 1;
 for(auto &a:vals)if(!cut(a,low))return 1;
 if(!fit(vals,9)||!chain(vals,9,sq(x),sq(y),sq(z),t2))return 2;
 if(depth<4)return 0;
 V st[7]={W,R,N,S0,Z,T,{}};
 I R0=mode>=4?D:I(1),delta=mode>=4?p:I(0),sig=R0-1;
 auto second=[&](auto &self,I q)->bool{
   ucnt++;
   I a=chord(x,q);if(!cut(a,I(0,S)))return false;
   V O=(-sig+R0*sq(a)/2)*S0-(R0*a*F(a))*J(S0);
   if(!meet(O,S0+(R0*(sq(q)/2-1))*(S0-N)-(R0*q*F(q))*J(S0-N)))return false;
   I l[5]={sq(sig)+R0*sq(a),sq(sig)+R0*sq(q),sig*(R0-sq(y))+R0*cross(y,q),1+delta+2*dot(C-E,O),norm(O-Z)};
   if(!cut(l[2],D2+delta+2*dot(C,O))||!cut(l[3],norm(O-T)))return false;
   I o[14];copy(vals,vals+9,o);
   for(int j=0;j<5;j++){if(!cut(l[j],low))return false;o[9+j]=l[j];}
   if(!fit(o,14))return false;
   I w=mode>=4?l[0]:sq(x);
   if(!chain(o,14,w,sq(y),sq(z),t2))return false;
   if(q.r-q.l<=x.r-x.l){st[6]=O;return remain(o,14,st,depth,mi);}
   L mid=(q.r+q.l)/2;
   return self(self,I(q.l,mid))||self(self,I(mid,q.r));
 };
 if(!second(second,I(0,S)))return 3;
 return 0;
}

int main(int argc,char **argv){
 assert(argc==2&&argv[1][0]>='0'&&argv[1][0]<='5'&&!argv[1][1]);
 mode=argv[1][0]-'0';
 long long ct[4]{};
 I a(S/512,S);
 if(mode<2)run(Box{a,a,a},0,13,full,ct);
 else run(Box{a,a,a},0,12,extension,ct);
 printf("mode %d open %lld bounds %lld stabbing %lld extension %lld local %lld tests %lld visits %lld\n",
        mode,ct[0],ct[1],ct[2],ct[3],ucnt,checks,ntests);
 fflush(stdout);
 assert(!ct[0]);
}
