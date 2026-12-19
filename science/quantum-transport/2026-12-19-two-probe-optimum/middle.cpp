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
constexpr L sizeX=96*S;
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
constexpr L target=L(W(370380774)*S/1000000000);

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
struct Point{L x,f[4],value[3];};
L vertices=0,pieces=0,splits=0;
struct Support{
 Terminal a[4];
 int pattern[3];
 L r[3][4],s[3][4];
 W sum=0;
 int last=0;
 L start=-sizeX;
 void commit(L x,int mask){
    if(last==mask)return;
    if(last){
      pieces++;
      int b=last;
      while(b){
       int e=__builtin_ctz(unsigned(b));b&=b-1;
       const Terminal& i=a[edge[e][0]];
       const Terminal& j=a[edge[e][1]];
       auto p=i.primitive(x),q=i.primitive(start);
       auto m=j.primitive(x),n=j.primitive(start);
       sum+=mulUpper(i.p-j.p,W(p.u)-q.u-m.u+n.u)
           +mulUpper(i.q-j.q,W(p.v)-q.v-m.v+n.v)+10000;
      }
    }
    start=x;last=mask;
 }
 Point point(L x,int m)const{
    Point pt{};
    pt.x=x;
    L p[4];
    for(int i=0;i<4;i++){pt.f[i]=occupation(a[i].logit(x));p[i]=a[i].price(x);}
    for(int j=0;j<m;j++){
      int b=pattern[j];
      while(b){
        int e=__builtin_ctz(unsigned(b));b&=b-1;
        int g=edge[e][0],h=edge[e][1];
        pt.value[j]+=mul(p[g]-p[h],pt.f[g]-pt.f[h]);
      }
    }
    return pt;
 }
 void part(const Point& l,const Point& h,int m,int depth){
   splits++;
   L w=h.x-l.x;
   assert(0<w && w<=8*S);
   L G[4];
   for(int i=0;i<4;i++){
     L f=l.f[i],g=h.f[i];
     G[i]=max(mul(f,S-f),mul(g,S-g))+16;
     if(f>=S/2-8 && g<=S/2+8)G[i]=S/4;
   }
   int best=0;
   for(int j=1;j<m;j++)
     if(W(l.value[j])+h.value[j]>W(l.value[best])+h.value[best])best=j;
   W fee=0;
   L split=w/2;
   for(int j=0;j<m;j++)if(j!=best){
     W R=0;
     for(int i=0;i<4;i++){
       L u=r[j][i]-r[best][i],d=s[j][i]-s[best][i];
       L B=max(abs(u+mul(d,l.x)),abs(u+mul(d,h.x)))+1;
       R+=mulUpper(B+2*abs(d),G[i]);
     }
     W y=W(l.value[j])-l.value[best],z=W(h.value[j])-h.value[best];
     W q=up(mulUpper(mulUpper(R,w),w),8)+8000;
     W left=max(W(0),y+q),right=max(W(0),z+q);
     if(left==0 && right==0)continue;
     if((y<0 && z>0)||(y>0 && z<0))
       split=std::clamp(small(y*w/(y-z)),w/8,w-w/8);
     fee+=up(mulUpper(left+right,w),2);
   }
   if(fee<=4000 || depth>=48 || w<16){
     sum+=fee;
     commit(l.x,pattern[best]);
     return;
   }
   Point c=point(l.x+split,m);
   part(l,c,m,depth+1);
   part(c,h,m,depth+1);
 }
 void cell(L lo,L hi){
   if(hi==lo)return;
   if(hi-lo==1){
     // Adjacent points bracketing an exact tie.
     commit(lo,0);
     sum+=400;
     return;
   }
   W z[4],p[4];
   for(int i=0;i<4;i++){
     z[i]=2*W(S)*a[i].a+W(lo+hi)*a[i].b;
     p[i]=2*W(S)*a[i].p+W(lo+hi)*a[i].q;
   }
   int m=0;
   for(int j=0;j<3;j++){
     int mask=0;
     for(int e=2*j;e<2*j+2;e++){
      int g=edge[e][0],h=edge[e][1];
      if((p[g]>p[h]&&z[h]>z[g])||(p[g]<p[h]&&z[h]<z[g]))mask|=1<<e;
     }
     if(mask)pattern[m++]=mask;
   }
   if(m>1){
     // Remove single swaps dominated in both positive gaps.
     for(int j=0;j<m;j++){
       if(__builtin_popcount(unsigned(pattern[j]))!=1)continue;
       int e=__builtin_ctz(unsigned(pattern[j]));
       int g=edge[e][0],h=edge[e][1];
       if(z[g]>z[h])std::swap(g,h);
       bool dominated=false;
       for(int t=0;t<m;t++)if(j!=t){
         int b=pattern[t];
         while(b){
           int d=__builtin_ctz(unsigned(b));b&=b-1;
           int i=edge[d][0],l=edge[d][1];
           if(z[i]>z[l])std::swap(i,l);
           if(z[i]<=z[g]&&z[h]<=z[l]&&p[i]>=p[g]&&p[h]>=p[l])dominated=true;
         }
       }
       if(dominated){pattern[j]=pattern[--m];j--;}
     }
     // Coincident extremes in occupations and prices.
     if(m>1){
       int i=0,j=0;
       for(int g=1;g<4;g++){if(z[g]<z[i])i=g;if(z[g]>z[j])j=g;}
       if(i!=j){
         bool upper=true;
         for(int g=0;g<4;g++)upper&=p[i]>=p[g]&&p[j]<=p[g];
         if(upper){
           for(int d=0;d<6;d++)if((edge[d][0]==i&&edge[d][1]==j)||(edge[d][1]==i&&edge[d][0]==j)){
             for(int t=0;t<m;t++)if(pattern[t]&(1<<d)){
               pattern[0]=pattern[t];m=1;break;
             }
           }
         }
       }
     }
   }
   if(m<2){commit(lo,m?pattern[0]:0);return;}
   for(int j=0;j<m;j++){
     for(int h=0;h<4;h++)r[j][h]=s[j][h]=0;
     int b=pattern[j];
     while(b){
       int e=__builtin_ctz(unsigned(b));b&=b-1;
       int i=edge[e][0],h=edge[e][1];
       r[j][h]=-(r[j][i]=a[i].p-a[h].p);
       s[j][h]=-(s[j][i]=a[i].q-a[h].q);
     }
   }
   auto current=point(lo,m);
   while(lo<hi){
     L next=min(lo+8*S,hi);
     auto end=point(next,m);
     part(current,end,m,0);
     current=end;
     lo=next;
   }
 }
 W bound(V y,V w){
   vertices++;
   L v=y[0],lam=w[4];
   a[0]={v,S/2,mul(v,S-2*lam),-lam};
   a[1]={v+y[1],y[2],w[0],w[1]};
   a[2]={v+y[3],y[4],w[2],w[3]};
   a[3]={v,S,0,0};
   // Rounding hot price by <=1/S on an interval of length 192. Tail <=4/S.
   sum=mulUp(lam,heat)+196;
   L events[26]={-sizeX,sizeX};
   int n=2;
   auto add=[&](L b,L c){
     if(!c || abs(b)>=96*abs(c))return;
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
   commit(sizeX,0);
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
   constexpr V root={1514069200LL,1194730090LL,870755900LL,1656391334LL,527798633LL};
   for(V y:{lo,hi})for(int i=0;i<5;i++){
     L z=y[i];
     if(i==1||i==3)z+=y[0];
     W delta=W(z)*1000000000-W(root[i])*S;
     assert(-W(9999990)*S<delta && delta<W(9999990)*S);
   }
 }
 W fee(V w)const{
  struct State{L a,c,b,d,p,r,s;};
  const L l=w[4];
  State z[]={{0,0,S/2,S/2,mul(lo[0],S-2*l),mulUp(hi[0],S-2*l),-l},
            {lo[1],hi[1],lo[2],hi[2],w[0],w[0],w[1]},
            {lo[3],hi[3],lo[4],hi[4],w[2],w[2],w[3]},
            {0,0,S,S,0,0,0}};
  W K[5]={4*(S-2*l),0,0,0,0};
  for(int i=0;i<4;i++){
   auto t=z[i];
   L a=lo[0]+t.a,c=hi[0]+t.c,b=t.b,d=t.d;
   assert(0<a && a<=c && c<3*S && S/2<=b && b<=d && d<=S);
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
     I=max(I,dp-small(ds<0?down(W(ds)*c,b):down(W(ds)*a,d)));
     D=max(D,u.s-t.s);
    }
    D=ceilQ(D,b);
    W k=up(W(I+2*D)*S,4*b);
    K[0]+=k;
    if(i==0||i==3)continue;
    K[i*2-1]+=k;
    auto second=[&](L x){
      L sq=mulUp(x,x);
      L m2=ceilQ(138630,100000);
      L m3=ceilQ(493481,100000);
      L v=m2-eps*x+(sq+3)/4;
      L h=m3+mulUp(-2*eps*x,eps<0?m2:floorQ(138629,100000))+(sq+1)/2;
      assert(v>0 && h>0);
      return mulUpper(I,v)+mulUpper(D,h);
    };
    W curv=max(second(a),second(c));
    for(int j=0;j<3;j++)curv=up(curv*S,b);
    K[i*2]+=curv;
   }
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

L leaves=0,localBoxes=0,deepest=0,worst=0,worstIndex=0,worstVertex=0;
void verify(Box box,L depth){
   assert(depth<=72);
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
   assert(marker=='P');
   leaves++;
   V w;
   for(L& x:w){
      std::cin>>x;
      assert(std::cin && -3*(1LL<<40)<=x && x<=3*(1LL<<40));
      x*=S>>40;
   }
   assert(-S<=w[0] && w[0]<=3*S && -S<=w[2] && w[2]<=3*S);
   assert(abs(w[1])<=S/2 && abs(w[3])<=S/2 && 0<=w[4] && w[4]<=S/2);
   W charge=box.fee(w);
   for(int i=0;i<32;i++){
      W bound=Support().bound(box.vertex(i),w)+charge;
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
   Box root{{1150,-550,750,40,500},{1950,-120,960,300,580}};
   constexpr L d=1LL<<32;
   for(auto& i:root.lo)i=small(down(i*d,1000)*(S/d));
   for(auto& i:root.hi)i=small(up(i*d,1000)*(S/d));
   verify(root,0);
   char extra;
   assert(!(std::cin>>extra));
   std::cout<<"priced boxes "<<leaves<<" local boxes "<<localBoxes<<" maximum depth "<<deepest
            <<" vertices "<<vertices<<" pieces "<<pieces<<" chord tests "<<splits<<"\n"
            <<"largest integer bound "<<worst<<" at priced box "<<worstIndex<<" vertex "<<worstVertex<<"\n"
            <<"integer limit "<<target<<" scale "<<S<<std::endl;
}
