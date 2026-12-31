// Exact integer interval arithmetic; no floating-point operations.
// A standard diamond has iid equiprobable L,R address steps.
#include <array>
#include <cstdint>
#include <iostream>
#include <string>
#include <cassert>
#include <cstdlib>

using I=__int128_t;
using V=std::array<I,3>;
constexpr I S=1000000000000000LL; // denominator for every interval
struct Box { I lo,hi; };
using Mat=std::array<std::array<Box,3>,3>;
I fl(I x,I y){ assert(x>=0&&y>0);return x/y; }
I ce(I x,I y){ assert(x>=0&&y>0);return x/y+(x%y!=0); }
Box mul(Box a,Box b){return {fl(a.lo*b.lo,S),ce(a.hi*b.hi,S)};}
Box twice(Box a){return {2*a.lo,2*a.hi};}
std::string str(I x){
 if(!x)return "0";
 bool neg=x<0;if(neg)x=-x;
 std::string s;while(x){s.insert(s.begin(),char('0'+x%10));x/=10;}
 return neg?"-"+s:s;
}
Box log_unit(I z){ // S <= z <= 2S. Result enclosing S log(z/S).
 assert(z>=S && z<=2*S);
 Box t{fl(S*(z-S),z+S),ce(S*(z-S),z+S)};
 Box t2=mul(t,t), term=t;
 I low=0,high=0;
 for(int j=0;j<16;++j){
  low+=fl(term.lo,2*j+1); high+=ce(term.hi,2*j+1);
  term=mul(term,t2);
 }
 // Exact mathematical tail of 2*atanh(t) <=3*(1/3)^33/33 <1/S.
 // Rounding of every term was outward already.
 return {2*low,2*high+1};
}
Box ln2;
Box log_pos(I q){
 assert(q>0);
 int k=0;
 while(q<S){q*=2;++k;}
 assert(q<=2*S);
 Box logz=log_unit(q);
 return {logz.lo-I(k)*ln2.hi,logz.hi-I(k)*ln2.lo};
}
I sum(V a){return a[0]+a[1]+a[2];}
V mv(Mat const& m,V const& x,bool upper){
 V y={};
 for(int i=0;i<3;++i){
  I n=0; for(int j=0;j<3;++j){
   assert(x[j]>=0&&x[j]<=2*S&&m[i][j].lo>=0&&m[i][j].hi<=2*S);
   n+=(upper?m[i][j].hi:m[i][j].lo)*x[j];
  } // each numerator <=12 S^2, far below 2^127
  y[i]=upper?ce(n,S):fl(n,S);
 }
 return y;
}
Mat L,R;
I count=0,lo_total=0,hi_total=0,min_q=S,max_q=0;
void dfs(V x,V y,int left){
 if(left==0){
  I a=sum(x),b=sum(y);assert(a>0&&a<=b);
  Box A=log_pos(a),B=log_pos(b);
  lo_total+=A.lo; hi_total+=B.hi; ++count;
  if(a<min_q)min_q=a;if(b>max_q)max_q=b;
  return;
 }
 dfs(mv(L,x,false),mv(L,y,true),left-1);
 dfs(mv(R,x,false),mv(R,y,true),left-1);
}
int main(int argc,char** argv){
 int n=argc>1?atoi(argv[1]):20;assert(n>=1&&n<=26);
 Box p{618033988749894LL,618033988749895LL}; // verified exact sqrt5 enclosure
 assert((2*p.lo+S)*(2*p.lo+S)<5*S*S);
 assert((2*p.hi+S)*(2*p.hi+S)>5*S*S);
 Box b=mul(p,p),c=mul(b,p),D=twice(b),zero{0,0};
 L={{{p,zero,c},{zero,b,zero},{b,c,D}}};
 R={{{b,zero,zero},{zero,p,c},{c,b,D}}};
 // Verify log remainder <1/S exactly.
 I pow3=1;for(int j=0;j<33;++j)pow3*=3;
 assert(3*S<33*pow3);
 ln2=log_unit(2*S);
 V e3{0,0,S};
 // By terminal-exchange symmetry q(w)=q(complement(w)); fix first L.
 dfs(mv(L,e3,false),mv(L,e3,true),n-1);
 assert(count==(I(1)<<(n-1)));
 // Mathematical E log q_n lies in [lo_total/(count*S),hi_total/(count*S)].
 // The two-block quasi-multiplicative constant is D=2 p².
 Box lD=log_pos(D.lo),uD=log_pos(D.hi);
 Box lz=log_pos(2*D.lo),uz=log_pos(2*D.hi); // ζ=2D
 std::cout<<"n="<<n<<" enumerated="<<str(count)<<" scale="<<str(S)<<"\n";
 std::cout<<"log_sum_lo="<<str(lo_total)<<" log_sum_hi="<<str(hi_total)<<"\n";
 std::cout<<"log_D_lo="<<str(lD.lo)<<" log_D_hi="<<str(uD.hi)<<"\n";
 std::cout<<"log_zeta_lo="<<str(lz.lo)<<" log_zeta_hi="<<str(uz.hi)<<"\n";
 std::cout<<"q_min_lo="<<str(min_q)<<" q_max_hi="<<str(max_q)<<"\n";
 // λ=lim n^-1 log q_n in [(E log q_n+log D)/n,E log q_n/n].
 // Dimension=1+λ/log ζ. Here λ<0 and log ζ>0; divide outward.
 I N_lo=lo_total+count*lD.lo, N_hi=hi_total;
 I den_lo=count*n*lz.lo,den_hi=count*n*uz.hi;
 assert(N_lo<0&&N_hi<0&&den_lo>0&&den_hi>=den_lo);
 // 1 + N_lo/den_lo <= dimension <= 1+N_hi/den_hi.
 assert(-N_lo<=I(100000000LL)*S && -N_hi<=I(100000000LL)*S); // both products with S <= 10^38 < 2^127
 I lower=S-ce((-N_lo)*S,den_lo);
 I upper=S-fl((-N_hi)*S,den_hi);
 std::cout<<"dim_lo_scaled="<<str(lower)<<" dim_hi_scaled="<<str(upper)<<"\n";
 // Annealed upper: positive vector (r,r,1), with exact rational entries,
 // and B=(L+R)/2, gives B(r,r,1)^T <= rho_upper*(r,r,1)^T.
 I r=272865440000000LL, rho_upper=932572150000000LL;
 assert((S*r+c.hi*S)<=2*rho_upper*r);
 assert(p.hi*r+D.hi*S<=rho_upper*S); // b+c=p exactly
 Box log_rho=log_pos(rho_upper);
 I upper_annealed=S-fl((-log_rho.hi)*S,uz.hi);
 std::cout<<"annealed_rho_upper_scaled="<<str(rho_upper)
          <<" annealed_dim_upper_scaled="<<str(upper_annealed)<<"\n";
 std::cout<<"final_dim_lo_scaled="<<str(lower)<<" final_dim_hi_scaled="
          <<str(upper<upper_annealed?upper:upper_annealed)<<"\n";
}
