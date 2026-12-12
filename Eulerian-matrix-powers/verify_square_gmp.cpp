// Exact sign certificates for Eulerian-square rows.
// Build: g++ -O3 -fopenmp verify_square_gmp.cpp -lgmpxx -lgmp -o verify_square_gmp
// Run: ./verify_square_gmp 257 512
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
struct I { double l,h; long e; };
static const double INF=std::numeric_limits<double>::infinity();
double lo(double x) {return std::nextafter(x,-INF);}
double hi(double x) {return std::nextafter(x,INF);}
I norm(I a) {
  double m=std::max(std::abs(a.l),std::abs(a.h)); 
  if(m==0) return {0,0,0};
  int k; std::frexp(m,&k);
  double l=std::ldexp(a.l,-k),h=std::ldexp(a.h,-k);
  return {lo(l),hi(h),a.e+k};
}
I enc(const Z& x) {
  if(x==0) return {0,0,0};
  signed long k; double m=mpz_get_d_2exp(&k,x.get_mpz_t());
  return {m,hi(m),k};
}
I step(I a,I b,unsigned long m,int e) { // a - b*m*2^e
  if (b.l==0 && b.h==0) return a;
  b={lo(b.l*double(m)),hi(b.h*double(m)),b.e+e};
  long k=std::max(a.e,b.e);
  auto reb=[&](double x,long d){return d < -1200 ? 0.0 : std::ldexp(x,int(d));};
  return norm({lo(lo(reb(a.l,a.e-k))-hi(reb(b.h,b.e-k))),
               hi(hi(reb(a.h,a.e-k))-lo(reb(b.l,b.e-k))),k});
}
int exact(const std::vector<Z>& a,unsigned long m,int e) {
  Z y=a.back(),s;
  if(e>=0) for(int k=int(a.size())-2;k>=0;--k) {
    y*=m; y<<=e; y=a[k]-y;
  } else for(int k=int(a.size())-2,j=1;k>=0;--k,++j) {
    y*=m; s=a[k]; s<<=(-e)*j; y=s-y;
  }
  return mpz_sgn(y.get_mpz_t());
}
int signat(const std::vector<Z>& a,const std::vector<I>& b,unsigned long m,int e,int last) {
  I y=b.back(); for(int k=int(b.size())-2;k>=0;--k) y=step(b[k],y,m,e);
  // Floating-point estimates only suppress a candidate. Every counted
  // sign change is certified by exact GMP arithmetic, even if this filter is wrong.
  if((y.l>0 && last==1)||(y.h<0 && last==-1)) return last;
  return exact(a,m,e);
}
bool certify(const std::vector<Z>& a) {
  int n=a.size();
  if(a.front()<=0 || a.back()!=1) return false;
  std::vector<I> b; for(const auto& x:a)b.push_back(enc(x));
  for(int f: {1,2,4,8,16}) {
    int last=1, count=0, end=(n%2?1:-1);
    for(int o=-2*n-8;o<=2*n+8;++o) {
      int target=f*(2+(3*n)/(1+o*o)),bits=0;
      while((1<<bits)<target) ++bits;
      for(unsigned m=1u<<bits;m<2u<<bits;++m) {
        int s=signat(a,b,m,o-bits,last);
        if(s && s!=last) {last=s;++count;}
      }
    }
    if(last!=end) ++count;
    if(count==n-1) return true;
  }
  return false;
}
int main(int argc,char**argv) {
  if(argc!=3) return 2;
  int low=std::atoi(argv[1]),max=std::atoi(argv[2]);
  if(low<1||max<low||max>10000)return 2;
  std::vector<std::vector<Z>> A(max+1);
  A[0]={1};
  for(int n=1;n<=max;++n) {
    A[n].resize(n+1);
    for(int k=1;k<=n;++k) {
      A[n][k]=(n-k+1)*A[n-1][k-1];
      if(k<n) A[n][k]+=k*A[n-1][k];
    }
  }
  int fails=0;
  #pragma omp parallel for schedule(dynamic) reduction(+:fails)
  for(int n=low;n<=max;++n) {
    std::vector<Z> q(n);
    for(int k=1;k<=n;++k) for(int j=1;j<=k;++j)
      mpz_addmul(q[j-1].get_mpz_t(),A[n][k].get_mpz_t(),A[k][j].get_mpz_t());
    bool ok=certify(q);
    if(!ok) ++fails;
    #pragma omp critical
    if(!ok||n%25==0||n==max) std::cerr<<n<<": "<<(ok?"certified":"not certified")<<"\n";
  }
  if(fails)return 1;
  std::cout<<"Rows "<<low<<" through "<<max<<": all simple real roots, "
    <<(long(max-low+1)*(low+max-2)/2)<<" strictly negative roots.\n";
}
