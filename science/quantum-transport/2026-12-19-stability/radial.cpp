#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error "Keep assertions enabled."
#endif
using std::min;
using std::max;
using std::abs;
using L=long long;
using W=__int128;
constexpr L Z=4096,G=1000000000,X=50;
constexpr L T=4*Z;
constexpr int BINS=10;
constexpr W SCALE=W(X)*G*G*Z*Z;
L f[40*Z+1];
L down(L p,L q){assert(q>0);return p/q-(p%q<0);}
L up(L p,L q){return -down(-p,q);}
W ceilW(W p,W q){assert(p>=0&&q>0);return (p+q-1)/q;}
L fm(L z){
 if(abs(z)>=40*Z)return z<0?G-2:0;
 return z>=0?f[z]:G-f[-z]-2;
}
L gm(L z){L h=fm(abs(z));return h*(G-h)/G;}
L gp(L z){return gm(max(0LL,z))+4;}
L average(L z,L s){
 if(!s)return gm(z);
 return max(0LL,(fm(z)-fm(z+s)-2)*Z/s);
}
struct Cell{L x,E,F,W0,a,b,c,d;};
struct Data{L x,E,w,r0,a,b,c,d,R;};
std::vector<Data> data;
void init(std::vector<Cell> const& cells,int i){
 data.clear();
 for(auto o:cells){
   if(i){std::swap(o.E,o.F);std::swap(o.a,o.c);std::swap(o.b,o.d);}
   L reserve=(o.x>=7*X||o.x< -7*X)?o.F:0;
   if(!i&&(o.x>=16*X||o.x< -16*X)){assert(reserve>G/10);reserve-=G/10;}
   L R=max({0LL,fm(o.a)-fm(o.d)+2,fm(o.c)-fm(o.b)+2});
   data.push_back({o.x,(o.x>=7*X||o.x< -7*X)?0:o.E,o.W0,reserve,o.a,o.b,o.c,o.d,R});
 }
}
W charge(const Data& o,int sign,L k,L m,L u,L v,bool big,L &lower){
 // sign of the larger-magnitude perturbation. Directed logits in [a,b],[c,d].
 L a=sign>0?o.a:-o.b,b=sign>0?o.b:-o.a;
 L c=sign>0?o.c:-o.d,d=sign>0?o.d:-o.c;
 L lo=k*u/Z,hi=up(m*v,Z);
 L g=min({average(a,lo),average(b,lo),average(a,hi),average(b,hi)});
 lower=g;
 W fee=0;
 L w=o.w,e=o.r0,R=o.R;
 if(b>=c){
    // Increasing the reference gap.
    L barrier=-b-d;
    if(big)fee=ceilW(W(w)*R*m*Z,4);
    else if(hi>barrier){
      fee=ceilW(W(w)*gp(c)*m*m,4);
      if(u)fee=min(fee,ceilW(W(w)*R*m*Z*Z,u));
      if(barrier>0)fee=min(fee,ceilW(W(w)*R*m*m*Z,barrier));
    }
 }
 if(a>=d||a+c+lo>=0)return fee;
 L r=d-a;
 if(e*lo>=r*(e+w))return fee;
 W dc=u?ceilW(W(w)*G*r*r*Z*Z,16*u*u):W(w)*G*m*m;
 if(dc<=fee)return fee;
 L cap=e?(big?up(r*w,e):min(hi,up(r*w,e))):hi;
 L top=gp(-d-cap);
 if(big){
    if(e)dc=min(dc,ceilW(W(w)*top*m*r*w,4*e));
    return max(dc,fee);
 }
 dc=min(dc,ceilW(W(w)*top*m*m*w,4*(w+e)));
 if(dc<=fee)return fee;
 W best=0;
 for(L j=0;j<BINS;j++){
   L coef=w*BINS-(w+e)*j;
   if(coef<=0)break;
   L t=min(cap,up(hi*(j+1),BINS));
   L h=up(gp(-d-t)*(j+1),BINS);
   if(lo){
     L z=std::clamp<L>(down(-t,2),c,d);
     L val=fm(z)-fm(min(d,z+1)+t)+2;
     h=min(h,up(val*Z,lo));
   }
   best=max(best,W(coef)*h-W(w)*(BINS-j)*g);
 }
 dc=min(dc,ceilW(best*m*m,BINS));
 return max(fee,dc);
}
int who;
L count=0;
W record=1000*SCALE;
void test(int face,L y,L z,L u,L v,bool big){
 L a=(face%2?1:-1)*Z;
 L p=face<2?a:y,P=face<2?a:z,q=face<2?y:a,Q=face<2?z:a;
 W total=0;
 for(const auto &o:data){
   L l=p+down(min(q*o.x,Q*o.x)+min(q,0LL),X);
   L h=P+up(max(q*o.x,Q*o.x)+max(Q,0LL),X);
   W fee=0,ben=0;
   if(h>0){L k=max(0LL,l),g;fee=charge(o,1,k,h,u,v,big,g);ben=W(k)*k*o.E*g;}
   if(l<0){L k=max(0LL,-h),g;fee=max(fee,charge(o,-1,k,-l,u,v,big,g));ben+=W(k)*k*o.E*g;}
   total+=ben-fee;
 }
 W tax=0;
 if(!who&&Q>0){
   // cooling A: <= .1 X_A Y_A <= .15 Y_A^2; also <= .04 Y_A
   tax=big?ceilW(SCALE*Q,100*Z):ceilW(SCALE*3*Q*Q,20*Z*Z);
   if(u&&!big)tax=min(tax,ceilW(SCALE*Q,25*u));
 }
 if(who&&q<0){
   // heating B: <= .1 X_B Y_B <= .2 T_B Y_B^2; also <= .02 T_B Y_B/.5
   L k=big?Z/32:max(Z/32,Z*524/1000-down(-q*v+Z-1,Z));
   tax=big?ceilW(SCALE*(-q),100*k):ceilW(SCALE*q*q,5*k*Z);
   if(u&&!big)tax=min(tax,ceilW(SCALE*(-q)*Z,25*k*u));
 }
 total-=tax;
 if(total>=SCALE/500){count++;record=min(record,total);return;}
 if(z-y<=1&&v-u<=1){std::cerr<<"FAILED "<<face<<" y "<<y<<" u "<<u<<" big "<<big<<" "<<(double)total/(double)SCALE<<std::endl;std::abort();}
 if(z-y>=v-u){L m=y+(z-y)/2;test(face,y,m,u,v,big);test(face,m,z,u,v,big);}
 else{L m=u+(v-u)/2;test(face,y,z,u,m,big);test(face,y,z,m,v,big);}
}
int main(){
 for(L& h:f)std::cin>>h;
 for(int idx=0;idx<7;idx++){
  std::vector<Cell> cells;
  for(L j=-64*X;j<64*X;j++){
    Cell o;
    std::cin>>o.x>>o.E>>o.F>>o.W0>>o.a>>o.b>>o.c>>o.d;
    assert(std::cin&&o.x==j&&o.E>=0&&o.F>=0&&o.W0>0);
    assert(max({o.E,o.F,o.W0})<=G && max({abs(o.a),abs(o.b),abs(o.c),abs(o.d)})<=64*Z);
    assert(max(o.b-o.c,o.d-o.a)<=25*Z);
    cells.push_back(o);
  }
  for(int i=0;i<2;i++){
   count=0;record=1000*SCALE;
   who=i;init(cells,i);
   for(int face=0;face<4;face++){test(face,-Z,Z,0,T,false);test(face,-Z,Z,T,T,true);}
   std::cout<<"device "<<idx<<" probe "<<i<<" accepted boxes "<<count<<" lower * 10^6 "<<L(record*1000000/SCALE)<<std::endl;
  }
 }
}
