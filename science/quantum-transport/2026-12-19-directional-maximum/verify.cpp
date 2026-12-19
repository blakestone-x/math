#include <algorithm>
#include <string>
#include <map>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error "Enable assertions"
#endif
using std::max;
using std::min;
using std::abs;
using std::vector;
using L=long long;
using W=__int128;
constexpr L K=1000,S=10000,T=10000000000000LL;
constexpr int M=24*K,N=64*K;
// Reward units throughout the checker are K*S*T per unit of physical reward.
constexpr int D=1<<18;
constexpr L GAIN=3742800; // scaled by S*K
L f[2*N+1],g[2*N+1];
L F(int k){assert(-N<=k && k<=N);return f[k+N];}
void initialize(){
  constexpr L A=1000000000000000000LL;
  constexpr L q=999000499833374991LL;
  L lo=A,hi=A;
  for(int i=0;i<=N;i++){
    L low=L(W(T)*lo/(A+lo));
    L high=L((W(T)*hi+A+hi-1)/(A+hi));
    assert(high-low<=2 && low>=0);
    f[N+i]=low; f[N-i]=T-low; // absolute error at most two units
    L u=L(W(low)*(T-low)/T);
    g[N+i]=g[N-i]=u+4; // upper bound on T·F(1-F)
    lo=L(W(lo)*q/A);
    hi=L((W(hi)*(q+1)+A-1)/A);
  }
}
struct Range{int l,r;};
// (a,b) bound the scaled intercept coordinate, (u,w) the scaled slope coordinate.
struct Line{
 int a,b,u,w;
 Range bounds(int x,int dx)const{
   // z=(a+d*x/2)/(1-d), scaled a,d by D. Clip -24..24.
   int d=2*K*a+L(x)*D<0?w:u;
   int e=2*K*b+L(x+dx)*D>0?w:u;
   L A=2*K*a+L(x)*d,B=2*K*b+L(x+dx)*e;
   L low=d==D?-M:A/(2*(D-d))-(A%(2*(D-d))<0);
   L high=e==D?M:B/(2*(D-e))+(B%(2*(D-e))>0);
   return {int(std::clamp<L>(low,-M,M)),int(std::clamp<L>(high,-M,M))};
 }
 bool decays()const{
   // Uniform beta>=1/10 and |z|>=24 on both tails.
   if(a<=-32*D || b>=32*D || 6*u<D)return false;
   return a+32*u>=24*(D-u) && b-32*u<=-24*(D-u);
 }
};
constexpr L R=1000000;
struct Therm{
 L minT,maxT,low,high;
};
Therm therm(Line a){
 L t0=2*R*(D-a.w)/a.w,t1=2*R*(D-a.u)/a.u+1;
 L l=-2*R*a.b/(a.b>0?a.u:a.w)-1;
 L h=-2*R*a.a/(a.a>0?a.w:a.u)+1;
 return {t0,t1,l,h};
}
// Upper bound on the integrated positive occupation gap, scaled by R.
L pos(Therm a,Therm b){

 L d=max(a.maxT-b.minT,b.maxT-a.minT);
 L g=b.low-a.high;
 L t=d?min<L>(N,abs(g)*K/d):N;
 L z=F(int(t))+2;
 // log(1+exp(-s)) = -log(1-f) <= f + f²/(2(1-f)).
 W u=W(d)*z*(2*T-z)/(2*(T-z)*W(T));
 return max(0LL,-g)+L(u)+1;
}
// Four binary price assignments. Here v0,v1 are integer grid units.
bool purecut(Line a,Line b,int v0,int v1){
 if(a.u<64 || b.u<64 || a.a==-32*D || a.b==32*D || b.a==-32*D || b.b==32*D)return false;
 Therm h{2*R,2*R,-v1*R/K,-v0*R/K},c{R,R,0,0};
 Therm A=therm(a),B=therm(b);
 auto cost=[&](Therm t){
  if(t.minT>=R && t.maxT<=2*R && t.low*K>=(t.minT-R)*(-v0))return 0LL;
  return min(pos(h,t),pos(c,t));
 };
 auto get=[&](Therm t){
  if(t.minT>=R && t.maxT<=2*R && t.high*K<=(t.maxT-R)*(-v1))return 0LL;
  return min(pos(t,h),pos(t,c));
 };
 L ha=cost(A),hb=cost(B),ac=get(A),bc=get(B);
 L extra=min({ha+hb,ac+bc,ha+bc+pos(B,A),hb+ac+pos(A,B)});
 L dir=pos(h,c);
 return W(v1)*(dir+extra)*S < GAIN*R;
}

struct Box{
 int a[4],b[4];
 Line line(int j)const{return {a[j],b[j],a[j+1],b[j+1]};}
 int axis()const{
   int k=0;L best=0;
   for(int j=0;j<4;j++){
     int i=j&2;
     L m=max(0,max(a[i],-b[i]));
     L len=L(b[j]-a[j])*(j%2?3:1)*(1LL<<28)/(D+(m>>1))/(1+3*m/(2*D));
     if(len>best && b[j]-a[j]>1){best=len;k=j;}
   }
   assert(best>0);return k;
 }
};
// At the fixed lead logit h/K, maximize (u/(K*S)-m*z/S)(F(h/K)-F(z))
// for a probe logit z in a given restricted grid range.
struct Contact{
 L y,u,m;
 int l,r;
 W top;
 W at(int z)const{return max(W(0),W(u-m*z)*(y-F(z)));}
 int direction(int z)const{
   // Sign of the z derivative with a guard for the Fermi table errors.
   L t=u-m*z;
   W test=W(t)*g[N+z]-W(m*K)*(y-F(z));
   L err=10*(abs(t)+m*K);
   return (test>err)-(test< -err);
 }
 Contact(int h,L u0,L m0):y(F(h)),u(u0),m(m0){
   assert(abs(u)<=20*S*K+2*S*N && 0<m && m<=2*S);
   int a=-M,b=M;
   while(a+1<b){
     int z=a+(b-a)/2;
     if(direction(z)>0)a=z;else b=z;
   }
   l=a; b=M;
   while(a+1<b){
     int z=a+(b-a)/2;
     if(direction(z)<0)b=z;else a=z;
   }
   r=b;
   // Interpolate between derivative brackets. |J''| <= (2m+|gap|)g.
   L G=g[N+max({0,l,-r})];
   W e=W(2*m*K+max(abs(u-m*l),abs(u-m*r)))*G*(r-l)*(r-l);
   top=max(at(l),at(r))+e/(8*K*K)+1;
 }
 W bound(Range z)const{
   if(z.r<=l)return at(z.r);
   if(z.l>=r)return at(z.l);
   return top;
 }
};
struct Price{L s,l,m,p,r,fee,base;};
struct Node{
 Contact HA,HB,CA,CB;
 W direct;
 Node(int h,int x,L ph,L b,Price d):
   HA(ph*(x-h)>0?x:h,ph-b+d.s*K,d.m),HB(ph*(x-h)>0?x:h,ph-b-d.s*K,d.m),
   CA(ph*(x-h)>0?h:x,-b+d.s*K,d.m),CB(ph*(x-h)>0?h:x,-b-d.s*K,d.m){
   direct=max(W(0),W(ph)*(F(h)-F(x)));
 }
 W bound(Range A,Range B,W extra)const{
   return HA.bound(A)+CB.bound(B)+HB.bound(B)+CA.bound(A)+direct+extra;
 }
};
struct Cell{
 Node p,q;
 static Node node(int x,int v,Price d){
   assert((x+v)%2==0);
   return Node((x+v)/2,x,v*S-d.l*(v+x),d.r*K+d.p*x,d);
 }
 Cell(int x,int v0,int v1,Price d):p(node(x,v0,d)),q(node(x,v1,d)){}
};
// Upper bounds for |logit intercept|, logit slope, price intercept and slope.
// All use the price scale S. Subscript lo/hi are outward endpoints.
struct Term{L a,b,cl,ch,pl,ph;};
L ceilP(L x,L y){assert(y>0);return x/y+(x%y>0);}
L floorP(L x,L y){return -ceilP(-x,y);}
Term probe(Line a,Price d,L u){
 auto inter=[&](int z,int w,bool upper){
   return upper?ceilP(d.m*z,D-w):floorP(d.m*z,D-w);
 };
 L lo=inter(a.a,a.a<0?a.w:a.u,false);
 L hi=inter(a.b,a.b>0?a.w:a.u,true);
 L p=2*(D-a.u),q=2*(D-a.w);
 return {ceilP(S*max(abs(a.a),abs(a.b)),D-a.w),ceilP(S*a.w,q),
    d.r+u+lo,d.r+u+hi,
    d.p+floorP(d.m*a.u,p),d.p+ceilP(d.m*a.w,q)};
}
L charge(Line a,Line b,int v0,int v1,int n,Price d){
 auto ok=[](Line t){
    return t.u>0 && 5*t.w<=4*D && max(abs(t.a),abs(t.b))<=D;
 };
 if(!ok(a) || !ok(b) || n<10)return GAIN;
 Term H{ceilP(S*v1,2*K),S/2,floorP((S-d.l)*v0,K),ceilP((S-d.l)*v1,K),-d.l,-d.l};
 Term C{0,S,0,0,0,0};
 Term states[]={H,C,probe(a,d,-d.s),probe(b,d,d.s)};
 L total=0;
 for(Term p:states){
   L gap=0,delta=0;
   for(Term q:states){
     gap=max({gap,p.ch-q.cl,q.ch-p.cl});
     delta=max({delta,p.ph-q.pl,q.ph-p.pl});
   }
   // n cells per unit. X_i=(delta*(3.4+|a|+b/n)+b*gap)/(1-b/n).
   L z=delta*((34*S/10+p.a)*n+p.b)+p.b*gap*n;
   total+=ceilP(z,S*n-p.b);
 }
 return d.base+ceilP(total*K,8*n*n);
}

struct Pair{W u,w;};
struct Option{
 mutable std::map<std::array<int,4>,Pair> memo;
 Pair direct{0,0};
 Price d;
 vector<Cell> grid;
 W limit;
 Option(Price w,int v0,int v1,int n):d(w){
   // fee in units of 1e-7, includes interpolation, tails and heat penalty.
   assert(w.fee>0 && w.fee<GAIN);
   limit=W(GAIN-w.fee)*T*2*n;
   for(int i=-64*n;i<=64*n;i++){
     grid.emplace_back(i*(K/n),v0,v1,w);
     int c=abs(i)==64*n?1:2;
     direct.u+=c*grid.back().p.direct;
     direct.w+=c*grid.back().q.direct;
   }
 }
 // Upper bound for the internal exchange on a complete energy cell.
 W internal(Range A,Range B)const{
   if(d.s==0)return 0;
   if(d.s<0)std::swap(A,B);
   L lo=(A.l==-M || B.r==M)?0:max(0,A.l-B.r);
   L hi=(A.r==M || B.l==-M)?10*K:A.r-B.l;
   L m=d.m,c=abs(d.s)*K;
   if(lo>hi || lo*m>=2*c)return 0;
   L G=g[N+max({0,B.l,-A.r})];
   // A secant estimate improves the internal charge on one side.
   if(B.l>=0 && A.l>=0 && B.l!=A.l){
     G=min(G,(abs(F(B.l)-F(A.l))+4)*K/abs(B.l-A.l)+1);
   }
   if(A.r<=0 && B.r<=0 && B.r!=A.r){
     G=min(G,(abs(F(B.r)-F(A.r))+4)*K/abs(B.r-A.r)+1);
   }
   if(lo*m>=c)return W((2*c-lo*m)*lo)*G/K+1;
   if(hi*m<=c)return W((2*c-hi*m)*hi)*G/K+1;
   return W(c)*c*G/(K*m)+1;
 }
 // Here each range covers one grid point only. The actual probe slopes
 // are included in the interpolation estimate using charge(...).
 bool tight(Line A,Line B,int lo,int hi,int n)const{
   if(d.s && !A.decays() && !B.decays())return false;
   L fee=charge(A,B,lo,hi,n,d);
   if(fee>=GAIN)return false;
   W bound=W(GAIN-fee)*T*2*n;
   W u=0,w=0;
   for(int i=0;i<=128*n;i++){
     int x=-N+i*int(K/n);
     int c=i==0 || i==128*n?1:2;
     Range p=A.bounds(x,0),q=B.bounds(x,0);
     W ab=internal(p,q);
     u+=c*grid[i].p.bound(p,q,ab);
     w+=c*grid[i].q.bound(p,q,ab);
     if(max(u,w)>bound)return false;
   }
   return true;
 }
 // Without a probe price shift, the two contact sums separate.
 Pair single(Line A,int n)const{
   assert(d.s==0);
   std::array<int,4> key={A.a,A.b,A.u,A.w};
   auto it=memo.find(key);
   if(it!=memo.end())return it->second;
   Pair v{0,0};
   for(int i=0;i<128*n;i++){
     int dx=int(K/n);
     Range a=A.bounds(-N+i*dx,dx);
     for(int j:{i,i+1}){
        const Cell &c=grid[j];
        v.u+=c.p.HA.bound(a)+c.p.CA.bound(a);
        v.w+=c.q.HA.bound(a)+c.q.CA.bound(a);
     }
   }
   memo.emplace(key,v);
   return v;
 }
 // Trapezoids at both bias endpoints, each with its own cell ranges.
 bool pass(Line A,Line B,int n)const{
   if(d.s==0){
     Pair x=single(A,n),y=single(B,n);
     return max(x.u+y.u+direct.u,x.w+y.w+direct.w)<=limit;
   }
   if(d.s && !A.decays() && !B.decays())return false;
   W u=0,w=0;
   for(int i=0;i<128*n;i++){
     int dx=int(K/n),x=-N+i*dx;
     Range a=A.bounds(x,dx),b=B.bounds(x,dx);
     W ab=internal(a,b);
     u+=grid[i].p.bound(a,b,ab)+grid[i+1].p.bound(a,b,ab);
     w+=grid[i].q.bound(a,b,ab)+grid[i+1].q.bound(a,b,ab);
     if(max(u,w)>limit)return false;
   }
   return true;
 }
};

bool inside(Line a,int v0,int v1,int l,int h,int slopeL,int slopeH){
 if(v0<750 || v1>2700 || a.w>=D || a.a<=-32*D || a.b>=32*D)return false;
 if(K*a.u<2L*slopeL*(D-a.u) || K*a.w>2L*slopeH*(D-a.w))return false;
 for(L d:{a.u,a.w}){
  for(L v:{v0,v1}){
    L z=(3*d-2*D)*v;
    if(2*K*a.a+z<2*l*(D-d))return false;
    if(2*K*a.b+z>2*h*(D-d))return false;
  }
 }
 return true;
}
bool central(Line A,Line B,int v0,int v1){
 auto ok=[&](Line a,Line b){
    return inside(a,v0,v1,-1600,800,400,1500)&&inside(b,v0,v1,-1000,1400,320,1000);
  };
  return ok(A,B)||ok(B,A);
}

struct Check{
  int lo,hi,n;
  std::string path;
  vector<Option> choices;
  std::size_t index=0;
  int cuts=0,profiles=0,delegated=0,tight=0,depth=0;

  void verify(Box b,int k){
    if(b.a[0]>b.b[2])return; // swap the probe labels
    assert(k<=100 && index<path.size());
    depth=max(depth,k);
    char marker=path[index++];
    if(marker=='+'){
      int j=b.axis();
      int mid=b.a[j]+(b.b[j]-b.a[j])/2;
      assert(b.a[j]<mid && mid<b.b[j]);
      Box c=b;
      b.b[j]=mid;
      c.a[j]=mid;
      verify(b,k+1);
      verify(c,k+1);
      return;
    }
    Line A=b.line(0),B=b.line(2);
    if(marker=='@'){
      assert(central(A,B,lo,hi));
      delegated++;
      return;
    }
    if(marker=='C'){
      assert(purecut(A,B,lo,hi));
      cuts++;
      return;
    }
    if(marker=='#' || ('A'<=marker && marker<='Z')){
      int j=marker=='#'?2:int(marker)-int('A');
      assert(j>=0 && j<int(choices.size()));
      assert(choices[j].tight(A,B,lo,hi,n));
      tight++;
      return;
    }
    int j=int(marker)-int('a');
    assert(j>=0 && j<int(choices.size()));
    assert(choices[j].pass(A,B,n));
    profiles++;
  }

  void read(int left){
    int k;
    std::cin>>lo>>hi>>n>>k;
    assert(std::cin && lo==left && lo<hi && hi<=12000);
    assert(n>0 && K%(2*n)==0 && 0<k && k<=26);
    choices.reserve(k);
    for(int i=0;i<k;i++){
      Price d;
      std::cin>>d.s>>d.l>>d.m>>d.p>>d.r>>d.fee>>d.base;
      assert(std::cin && abs(d.s)<=S && 0<=d.l && d.l<=S/5);
      assert(S/4<=d.m && d.m<=2*S && -S<=d.p && d.p<=0 && abs(d.r)<=3*S);
      choices.emplace_back(d,lo,hi,n);
    }
    std::cin>>path;
    assert(std::cin);
  }
};

int main(){
  initialize();
  int left=0,cuts=0,profiles=0,delegated=0,tight=0,depth=0,panels=0;
  while(left<12000){
    Check c;
    c.read(left);
    Box root{{-32*D,0,-32*D,0},{32*D,D,32*D,D}};
    c.verify(root,0);
    assert(c.index==c.path.size());
    std::cout<<c.lo<<" "<<c.hi<<" "<<c.n<<" "<<c.cuts<<" "
             <<c.profiles<<" "<<c.tight<<" "<<c.delegated<<" "<<c.depth<<std::endl;
    left=c.hi;
    cuts+=c.cuts;
    profiles+=c.profiles; delegated+=c.delegated;
    tight+=c.tight;
    depth=max(depth,c.depth);
    panels++;
  }
  std::string extra;
  assert(!(std::cin>>extra));
  std::cout<<"panels "<<panels<<" cuts "<<cuts<<" profiles "<<profiles
           <<" endpoint "<<tight<<" delegated "<<delegated<<" maximum depth "<<depth<<std::endl;
}
