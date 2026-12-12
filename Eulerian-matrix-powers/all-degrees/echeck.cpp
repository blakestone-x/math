#include <gmpxx.h>
#include <vector>
#include <cstdio>
using Z=mpz_class;
using V=std::vector<Z>;
constexpr int M=400;
V A[M+1];
// Sign P_n(-m/2^d)/(-m/2^d) or its degree n-1 reversal.
// Each floor creates absolute error <1, each multiplication contracts. Initial coefficients scaled by 1024.
int signAt(const V& a,int n,int m,int d,bool rev) {
  Z z=0;
  for(int i=0;i<n;++i){
    z*= -m;
    z>>=d;
    z+=a[rev?i+1:n-i];
  }
  if(z>n)return 1;
  if(z<-n)return -1;
  return 0;
}
int scan(const V& a,int n,int res) {
  int last=1, count=0;
  auto take=[&](int x){if(x && x!=last) {count++;last=x;}};
  for(int r=0;r<2;++r) for(int j=1;j<=n+2;++j) {
    int z=r?j:n+3-j;
    int q=0;while((1<<q)*(z*z+1)<res*(z*z+1+n))++q;
    int m=1<<q;
    for(int h=0;h<m;++h){
      auto s=signAt(a,n,r?2*m-1-h:m+h,q+z,r);
      take(r&&!(n%2)?-s:s);
    }
    if(!r && z==1)take(signAt(a,n,1,0,0));
  }
  take((n%2)?1:-1);
  return count;
}
int main(){
 int total=0;
 for(int n=1;n<=M;++n){
   V power(n+1),bin(n+1); A[n].resize(n+1);
   for(int k=0;k<=n;++k){
     mpz_ui_pow_ui(power[k].get_mpz_t(),k,n);
     mpz_bin_uiui(bin[k].get_mpz_t(),n+1,k);
     if(k%2)bin[k]*=-1;
   }
   for(int k=1;k<=n;++k)
     for(int j=0;j<k;++j)A[n][k]+=power[k-j]*bin[j];
   V a(n+1);
   for(int j=1;j<=n;++j){
     for(int k=j;k<=n;++k)a[j]+=A[n][k]*A[k][j];
     if(a[j]<=0) return 2;
     a[j]<<=10;
   }
   int c=0;
   for(int res=1;res<=8;res*=2)if((c=scan(a,n,res))==n-1)break;
   if(c!=n-1){printf("FAIL n=%d count=%d\n",n,c);return 1;}
   total+=c;
   if(n%25==0){printf("n=%d cumulative=%d\n",n,total);fflush(stdout);}
 }
}
