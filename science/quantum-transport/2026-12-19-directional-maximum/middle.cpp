// Integer-only verifier for interpolation in the central parameter region.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#ifdef NDEBUG
#error "Enable assertions"
#endif

using std::min;
using std::max;
using std::abs;
using L=long long;
using W=__int128;
using V=std::array<L,5>;
constexpr int bits=55;
constexpr L S=L(1)<<bits;
constexpr L sizeX=112*S;
constexpr int den=2048;
constexpr L step=S/den;
static_assert((-1LL>>1)==-1LL);
L small(W n){
   assert(n>=std::numeric_limits<L>::min() && n<=std::numeric_limits<L>::max());
   return L(n);
}
W down(W p,W q){assert(q>0);return p/q-(p%q<0);}
W up(W p,W q){return -down(-p,q);}
L floorQ(L p,L q){return small(down(W(p)*S,q));}
L ceilQ(L p,L q){return small(up(W(p)*S,q));}
L mul(L a,L b){return small((W(a)*b)>>bits);}
W mulUpper(W a,W b){return -((-a*b)>>bits);}
L mulUp(L a,L b){return small(mulUpper(a,b));}
L quot(L a,L b){assert(b>0);return small(W(a)*S/b);}
constexpr L posCeil(L p,L q){return L((W(p)*S+q-1)/q);}
constexpr L heat=posCeil(15209250685LL,10000000000LL);
constexpr L target=L(W(37428424200LL)*S/100000000000LL);

struct Entry{L f,a,b;};
Entry table[42*den+1];
void readTable(){
   int n;
   std::cin>>n;
   assert(n==42*den+1);
   for(auto& t:table){
      std::cin>>t.f>>t.a>>t.b;
      assert(std::cin && 0<=t.f && t.f<=S/2);
      assert(-S<t.a && t.a<=0 && -S<t.b && t.b<=0);
   }
}

// Quartics on the nearest grid point. Errors <= 8/S including rounding
// the logit to the integer grid and discarding the tail at argument 42.
struct Taylor{
   L t,c1,c2,c3,c4;
   Entry e;
   explicit Taylor(L z){
     L i=(z+step/2)/step;
     e=table[i];
     t=z-i*step;
     L f=e.f,g=mul(f,S-f);
     c1=-g;
     c2=mul(c1,2*f-S)/2;
     c3=mul(c1,S-6*g)/6;
     c4=mul(c2,S-12*g)/12;
   }
   L F()const{return e.f+mul(t,c1+mul(t,c2+mul(t,c3+mul(t,c4))));}
   L A()const{return e.a+mul(t,e.f+mul(t,c1/2+mul(t,c2/3+mul(t,c3/4))));}
   L B()const{return e.b-mul(t,e.a+mul(t,e.f/2+mul(t,c1/6+mul(t,c2/12))));}
};
L occupation(L z){
   L f=abs(z)>=42*S?0:Taylor(abs(z)).F();
   return z<0?S-f:f;
}

struct Primitive{L u,v;};
struct Terminal{
 L a,b,p,q;
 L logit(L x)const{return a+mul(x,b);}
 L price(L x)const{return p+mul(x,q);}
 Primitive primitive(L x)const{
   L y=logit(x),d=abs(y);
   L A=0,B=0;
   if(d<42*S){Taylor t(d);A=t.A();B=t.B();}
   L u=quot(A,b),v=mul(x,u)+quot(quot(y<0?-B:B,b),b);
   if(y<0){
     u+=quot(a,b);
     v-=quot(quot(mul(a,a)/2-2*table[0].b,b),b);
     if(x>0){u+=x;v+=mul(x,x)/2;}
   }else if(x<0){u-=x;v-=mul(x,x)/2;}
   return {u,v};
 }
};

constexpr int edge[6][2]={{0,2},{1,3},{0,3},{1,2},{0,1},{2,3}};

L vertices=0,pieces=0;
struct Support{
 Terminal a[4];
 W sum=0;
 void cell(L lo,L hi){
   if(hi==lo)return;
   // Cover the one-unit slivers enclosing affine ties.
   if(hi-lo==1){sum+=1200;return;}
   pieces++;
   W z[4],p[4];
   int rows[4]={0,1,2,3},cols[4]={0,1,2,3};
   for(int i=0;i<4;i++){
     z[i]=2*W(S)*a[i].a+W(lo+hi)*a[i].b;
     p[i]=2*W(S)*a[i].p+W(lo+hi)*a[i].q;
   }
   std::sort(rows,rows+4,[&](int i,int j){return p[i]<p[j];});
   std::sort(cols,cols+4,[&](int i,int j){return z[i]<z[j];});
   // Column j feeds row i, so the coefficient of F(z_j) is p_j-p_i.
   for(int k=0;k<4;k++){
     int i=rows[k],j=cols[k];
     if(i==j)continue;
     auto m=a[j].primitive(hi),n=a[j].primitive(lo);
     sum+=mulUpper(a[j].p-a[i].p,W(m.u)-n.u)
         +mulUpper(a[j].q-a[i].q,W(m.v)-n.v)+20000;
   }
 }
 W bound(V y,V w,L rho){
   vertices++;
   L v=y[0],lam=w[4];
   a[0]={v,S/2,rho,-lam};
   a[1]={v+y[1],y[2],w[0],w[1]};
   a[2]={v+y[3],y[4],w[2],w[3]};
   a[3]={v,S,0,0};
   // Adjust for the positive scale rho/v + 2*lambda. Tails <= 11000000/S.
   sum=mulUp(lam,heat)+11000000-mul(target,floorQ(rho,v)+2*lam-S);
   L events[26]={-sizeX,sizeX};
   int n=2;
   auto add=[&](L b,L c){
     if(!c || abs(b)>=W(112)*abs(c))return;
     L x=c>0?floorQ(b,c):floorQ(-b,-c);
     events[n++]=x;
     events[n++]=x+1;
   };
   for(auto &e:edge){
     auto &i=a[e[0]],&j=a[e[1]];
     add(j.a-i.a,i.b-j.b);
     add(j.p-i.p,i.q-j.q);
   }
   std::sort(events,events+n);
   for(int k=1;k<n;k++)cell(events[k-1],events[k]);

   return sum;
 }
};

struct HalfLine{
  // Feasibility on t>=0. Track lower fraction and upper fraction (1/0=+infty).
  L low=0,ld=1,high=1,hd=0;
  bool valid=true;
  void add(L p,L q){
    // p+q t >=0.
    if(q>0 && -W(p)*ld>W(low)*q){low=-p;ld=q;}
    if(q<0 && W(p)*hd<-W(high)*q){high=p;hd=-q;}
    if(q==0 && p<0)valid=false;
  }
  bool possible()const{return valid && W(low)*hd<=W(high)*ld;}
};
struct Box{
 V lo,hi;
 V vertex(int mask)const{
   V y;
   for(int i=0;i<5;i++)y[i]=mask&(1<<i)?hi[i]:lo[i];
   return y;
 }
 void local()const{
   // Nominal root coordinates rounded to nine places.
   constexpr V root={1533815848LL,1228236773LL,874634851LL,1683161093LL,528975237LL};
   for(V y:{lo,hi})for(int i=0;i<5;i++){
     L z=y[i];
     if(i==1||i==3)z+=y[0];
     W delta=W(z)*1000000000-W(root[i])*S;
     assert(-W(5999000)*S<delta && delta<W(5999000)*S);
   }
 }
 W fee(V w,L rho)const{
  struct State{L a,c,b,d,p,r,s;};
  const L l=w[4];
  State z[]={{0,0,S/2,S/2,rho,rho,-l},
            {lo[1],hi[1],lo[2],hi[2],w[0],w[0],w[1]},
            {lo[3],hi[3],lo[4],hi[4],w[2],w[2],w[3]},
            {0,0,S,S,0,0,0}};
  L c0=ceilQ(mulUp(rho,target),lo[0]);
  L cv=(c0+1)/2+2*ceilQ(ceilQ(c0,lo[0]),lo[0]);
  W K[5]={cv,0,0,0,0};
  for(int i=0;i<4;i++){
   auto t=z[i];
   L a=lo[0]+t.a,c=hi[0]+t.c,b=t.b,d=t.d;
   assert(-S<=a && a<=c && c<=42*S/10 && floorQ(319,1000)<=b && b<=d && d<=3*S/2);
   for(int eps:{-1,1}){
    L I=0,D=0;
    for(int j=0;j<4;j++)if(i!=j){
     auto u=z[j];
     bool ok=false;
     for(int sign:{-1,1}){
      HalfLine h;
      int m=sign*eps;
      h.add(eps>0?c:-a,m>0?d:-b);
      h.add(eps>0?t.c-u.a:u.c-t.a,m>0?t.d-u.b:u.d-t.b);
      h.add(eps>0?u.r-t.p:t.r-u.p,m*(u.s-t.s));
      if(h.possible()){ok=true;break;}
     }
     if(!ok)continue;
     L dp=eps>0?u.r-t.p:t.r-u.p;
     L ds=eps*(u.s-t.s);
     I=max(I,dp-small(ds<0?down(W(ds)*c,c<0?d:b):down(W(ds)*a,a<0?b:d)));
     D=max(D,u.s-t.s);
    }
    D=ceilQ(D,b);
    W k=up(W(I+2*D)*S,4*b);

    if(i==0||i==3)continue;
    K[i*2-1]+=k;
    auto second=[&](L x){
      L sq=mulUp(x,x);
      L m2=ceilQ(138630,100000);
      L m3=ceilQ(493481,100000);
      L v=m2-eps*x+(sq+3)/4;
      L h=m3+mulUp(-2*eps*x,eps*x<0?m2:floorQ(138629,100000))+(sq+1)/2;
      assert(v>0 && h>0);
      return mulUpper(I,v)+mulUpper(D,h);
    };
    W curv=max(second(a),second(c));
    for(int j=0;j<3;j++)curv=up(curv*S,b);
    K[i*2]+=curv;
   }
  }
  L top=max({0LL,w[1],w[3]});
  for(int i:{1,3}){
    L dp=top-w[i];
    L h=lo[i+1],k=hi[i+1];
    W c=up(up(W(dp)*S,h)*S,h);
    K[i]=min(K[i],c);
    L m=max(abs(lo[i]+lo[0]),abs(hi[i]+hi[0]));
    W d=mulUpper(c,mulUp(m,m)+ceilQ(3289869,1000000));
    K[i+1]=min(K[i+1],up(up(d*S,k)*S,k));
  }
  W cost=0;
  for(int j=0;j<5;j++){
    L width=hi[j]-lo[j];
    assert(K[j]>=0);
    cost+=up(mulUpper(mulUpper(K[j],width),width),8);
  }
  return cost;
 }
};

L leaves=0,localBoxes=0,swaps=0,deepest=0,worst=0,worstIndex=0,worstVertex=0;
void verify(Box box,L depth){
   assert(depth<=99);
   deepest=max(deepest,depth);
   char marker;
   std::cin>>marker;
   assert(std::cin);
   if(marker>='0' && marker<='4'){
      int j=marker-'0';
      assert((box.lo[j]+box.hi[j])%2==0);
      L mid=(box.lo[j]+box.hi[j])/2;
      assert(box.lo[j]<mid && mid<box.hi[j]);
      Box next=box;
      box.hi[j]=mid;
      next.lo[j]=mid;
      verify(box,depth+1);
      verify(next,depth+1);
      return;
   }
   if(marker=='L'){box.local();localBoxes++;return;}
   if(marker=='S'){
     // Interchanging the probes lands in the same region,
     // with the first inverse temperature strictly larger.
     assert(box.hi[2]<box.lo[4] && box.lo[1]>=-S && box.hi[3]<=4*S/5);
     assert(box.lo[4]>=ceilQ(40,100) && box.hi[4]<=14*S/10);
     assert(box.lo[2]>=ceilQ(32,100) && box.hi[2]<=S);
     swaps++;
     return;
   }
   assert(marker=='P');
   leaves++;
   V w;
   for(L& x:w){
      std::cin>>x;
      assert(std::cin && -3*(1LL<<40)<=x && x<=5*(1LL<<40));
      x*=S>>40;
   }
   assert(-3*S<=w[0] && w[0]<=5*S && -3*S<=w[2] && w[2]<=5*S);
   assert(-S<=w[1] && w[1]<=3*S/2 && -S<=w[3] && w[3]<=3*S/2 && 0<=w[4] && w[4]<=S/2);
   L rho=mul((box.lo[0]+box.hi[0])/2,S-2*w[4]);
   assert(rho>=0 && rho<=3*S && (rho>0 || w[4]>0));
   W charge=box.fee(w,rho);
   for(int i=0;i<32;i++){
      W bound=Support().bound(box.vertex(i),w,rho)+charge;
      if(bound>worst){
         worst=small(bound);
         worstIndex=leaves;
         worstVertex=i;
      }
      if(bound>=target){
         std::cerr<<"failed leaf "<<leaves<<" vertex "<<i<<" at "<<small(bound)<<" fee "<<small(charge)<<std::endl;
         std::abort();
      }
   }
   if(leaves%10000==0)std::cout<<"priced boxes "<<leaves<<" current maximum "<<worst<<std::endl;
}
int main(){
   std::ios::sync_with_stdio(false);
   std::cin.tie(nullptr);
   readTable();
   Box root{{750,-1600,400,-1000,320},{2700,800,1500,1400,1000}};
   constexpr L d=1LL<<32;
   for(auto& i:root.lo)i=small(down(i*d,1000)*(S/d));
   for(auto& i:root.hi)i=small(up(i*d,1000)*(S/d));
   verify(root,0);
   char extra;
   assert(!(std::cin>>extra));
   std::cout<<"priced boxes "<<leaves<<" local boxes "<<localBoxes<<" relabeled boxes "<<swaps<<" maximum depth "<<deepest
            <<" vertices "<<vertices<<" pieces "<<pieces<<"\n"
            <<"largest integer bound "<<worst<<" at priced box "<<worstIndex<<" vertex "<<worstVertex<<"\n"
            <<"integer limit "<<target<<" scale "<<S<<std::endl;
}
