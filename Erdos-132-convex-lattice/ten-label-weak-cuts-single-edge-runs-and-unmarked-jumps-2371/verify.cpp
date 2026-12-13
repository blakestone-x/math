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
// Seven-anchor exclusions for single-edge runs.
// Fixed-point arithmetic, stabbing and capacity adapted from 2341 and 2367.
// Shared missing-rank bins adapted from 2359.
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
int nAnch,need,mode;bool leftC,rightC;
// W,R,N,S,Z,T and X (modes 0,1) or O (modes 2-5).
// Auxiliary ranks allowed: first 8, 9 or 10 respectively.
int budget(int i){
 if(i<2)return 9;
 if(i<4)return rightC?9:10;
 if(i<6)return 10;
 return mode>=2?10:8;
}

// Intervals for forced low squared distances, factor four to the next stab.
// A final advance to 1 can use all remaining intermediate palette labels.
bool fit(I *m,int n){
 assert(n>=1&&n<=28);
 sort(m,m+n,[](I a,I b){return a.r==b.r?a.l>b.l:a.r<b.r;});
 L c=0;
 int num=0;
 for(int i=0;i<n;i++){
  L a=max(m[i].l,S/65536),b=min(m[i].r,S);
  if(a>b)return false;
  if(c>=a)continue;
  do{
   if(++num>8)return false;
   c=c?min(4*c,b):b;
  }while(c<a);
 }
 return (LL(c)<<(2*(9-num)))>=S;
}

// An inconclusive answer is true (retain the primary box).
struct Cover {
  V found[64],A[7];I known[8];int k=0;
  struct Cell { int id; unsigned forced[7];int len; };
  Cell cells[1000];int nc=0;bool collect=false;
  bool record(V B,int id){
   if(!collect)return n>=need;
   if(nc>=1000||n>=64)return true;
   Cell &c=cells[nc++];c.id=id;c.len=0;
   for(int i=0;i<nAnch;i++){
     I a=norm(B-A[i]);
     if(budget(i)>8 && (a.r>=S&&(a.l<=S||a.r>=D2.l)))continue;
     bool hit=false;for(int j=0;j<k;j++)if(!(a<known[j]||known[j]<a)){hit=true;break;}
     if(hit)continue;
     unsigned mask=0;
     for(int j=0;j<16;j++)if(j*S/16<=a.r&&a.l<=(j+1)*S/16)mask|=1u<<j;
     c.forced[c.len++]=mask;
   }
   return false;
  }
  bool replay(int j=0,int last=0,unsigned m=0){
   if(j+k<8){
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
    if(budget(i)<10 && d.l>S)return false;
    if(budget(i)==8 || d.r<S || (S<d.l&&d.r<D2.l)) vals[count++]=d;
   }
   copy(base,base+nb,vals);
   return fit(vals,count);
  }
  bool run(V B,I *m,int nb){
   if(++visits>20000)return true;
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

bool remain(I *v,int nv,V *sites,int depth,L ms){
 I known[10];int k=0;
 for(int i=0;i<nv;i++)if(!k||known[k-1]<v[i]){
  if(k==8)return false;
  known[k++]=v[i];
 }

 if(k==8){
  known[8]=1;known[9]=D2;int n=0;
  auto meets=[&](I d,int iLim){
   for(int i=0;i<iLim;i++)if(!(known[i]<d||d<known[i]))return true;
   return false;
  };
  I inv=I(1)/(2*sites[1].x);
  for(int l=0;l<9;l++)for(int r=0;r<9;r++){
   I co=(known[l]-known[r]+D2)*inv;
   I he=known[l]-sq(co);
   if(he.r<0)continue;
   I ht=rt(he);
   for(int sign:{1,-1}){
    V pt{co,sign*ht};bool ok=true;
    for(int j=2;j<nAnch&&ok;j++)ok=meets(norm(pt-sites[j]),budget(j));
    if(ok&&++n>=need)return true;
   }
  }
  return false;
 }
 if(depth<9||(k<=5&&depth<10))return true;
 Cover c;copy(sites,sites+nAnch,c.A);c.minSq=ms;c.k=k;copy(known,known+k,c.known);
 bool ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,nv);

 // A second pass with common bins for every missing palette rank.
 if(ans&&k>=4&&depth>=10){
  c.collect=true;c.visits=0;c.n=0;
  ans=c.run({I(-2*S,2*S),I(-2*S,2*S)},v,nv)||c.replay();
 }

 return ans;
}

int test(Box b,int depth){
 auto [x,z,p]=b;
 if(I(mode<=2?159:102)<1000*p)return 1;
 D2=1+p;
 I m2=sq(rt(D2-I(S/4,S/4))-rt(I(3))/2);
 L mi=max(S/65536,m2.l);
 I low(mi,S);
 if(sq(x)<low||sq(z)<low)return 1;
 I a=p/x,d=p/z;
 if(!cut(a,I(0,(rightC?2:1)*S))||!cut(d,I(0,(leftC?2:1)*S)))return 1;
 I f=F(x),g=F(x-a),G=F(z),H=F(z-d);
 I c=(a-2*x)/(4*(f+g)),A=(d-2*z)/(4*(G+H));
 I half(S/2,S/2);
 I q2=sq(a)*(sq(half)+sq(c));
 I y2=rightC?q2:sq(a),t2=leftC?sq(d)*(sq(half)+sq(A)):sq(d);
 if(!cut(y2,low)||!cut(t2,low)||!cut(q2,low))return 1;
 I D=rt(D2);
 V e{(x+a)/(2*D),-g/D},r{(z+d)/(2*D),H/D};
 V W{0,0},R{D,0},N=x*e,Z=z*r;
 V dX=a*((-half)*e+c*J(e));
 V dS=rightC?dX:(-a)*e;
 V dT=leftC?d*((-half)*r-A*J(r)):(-d)*r;
 V S0=R+dS,T=R+dT,X=R+dX;
 I vals[16]={sq(x),y2,sq(z),t2,norm(Z-N),
    1-p-2*dot(dT,N),1-p-2*dot(dS,Z),norm(dS-dT),q2,
    1-p-2*dot(dX,Z),norm(dX-dT)};
 int nv=rightC?8:11;
 if(!cut(vals[5],norm(T-N))||!cut(vals[6],norm(S0-Z))||
   !cut(vals[9],norm(X-Z)))return 1;
 for(int j=0;j<nv;j++)if(!cut(vals[j],low))return 1;
 if(!fit(vals,nv))return 2;
 // For extra witnesses, u = WO is locally bisected. Both halves share the midpoint.
 if(mode>=2){
    if(depth<4)return 0;
    I o[14];V st[7]={W,R,N,S0,Z,T,{}};
    auto present=[&](auto& self,I u,int h)->bool{
      I delta=mode>=4?p:0;
      I u1=(sq(u)-delta)/2,u2=mode>=4?rt(sq(u)-sq(u1)):u*F(u);
      I e0=u2-x*f,b0=u1-sq(x)/2;
      V O=u1*S0-u2*J(S0);
      I l[5]={sq(u),sq(e0)+sq(b0),D2+delta+2*dot(dS,O),1+delta+2*dot(dS-dT,O),norm(O-Z)};
      if(mode<4 && !cut(l[1],sq(u*f-x*F(u))))return false;
      if(!cut(l[2],norm(O-R))||!cut(l[3],norm(O-T)))return false;
      for(int j=0;j<5;j++)if(!cut(l[j],low))return false;
      copy(vals,vals+8,o);copy(l,l+5,o+8);
      if(!fit(o,13))return false;
      if(u.r-u.l<=max(L(1),x.r-x.l)){st[6]=O;return remain(o,13,st,depth,mi);}
      if(h>=9&&depth>=10){st[6]=O;if(!remain(o,13,st,depth,mi))return false;}
      L mid=(u.r+u.l)/2;
      return self(self,I(u.l,mid),h+1)||self(self,I(mid,u.r),h+1);
    };
    L yl=x.l+(mode>=4?0:root(mi)*86/100);
    if(yl>S||!present(present,I(yl,S),0))return 3;
 }else if(depth>=6){
    V sites[7]={W,R,N,S0,Z,T,X};
    if(!remain(vals,nv,sites,depth,mi))return 3;
 }
 return 0;
}
int main(int argc,char **argv){
 assert(argc==2&&argv[1][0]>='0'&&argv[1][0]<='5'&&!argv[1][1]);
 mode=argv[1][0]-'0';
 leftC=mode==1||mode==2||mode==4;rightC=mode>=2;
 nAnch=7;need=21-nAnch;
 long long ct[4]{};
 I a(S/256,S),p(0,S*3/16);
 run(Box{a,a,p},0,16,test,ct);
 printf("mode %d open %lld bounds %lld stabbing %lld extension %lld\n",mode,ct[0],ct[1],ct[2],ct[3]);
 fflush(stdout);assert(!ct[0]);
}
