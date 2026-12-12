// Certify every square row through degree 400 at dyadic points.
#include <gmpxx.h>
#include <iostream>
#include <vector>
using Row = std::vector<mpz_class>;
int sign(const Row& p, int m, int e) {
    // Evaluate P_n(x)/x at x = -m 2^e, clearing denominators.
    int n = int(p.size())-1;
    mpz_class y = p[n];
    for(int j=n-1; j>=1; --j) {
        if(e>=0) y = p[j] - ((m*y)<<e);
        else y = (p[j]<<((-e)*(n-j))) - m*y;
    }
    return sgn(y);
}
int certify(const Row& p, int scale) {
    int n = int(p.size())-1;
    int last=1, count=0;
    for(int z=-n-2; z<=n+2; z++) {
        int d=scale*(1+ n/(z*z+1)), b=0;
        while((1<<b)<d) ++b;
        for(int m=(1<<b); m<(2<<b); ++m) {
            int s=sign(p,m,z-b);
            if(s && s!=last) { ++count; last=s; }
        }
    }
    return count+(last!=((n%2)?1:-1));
}
int main() {
    std::vector<Row> A(1,Row(1,1));
    int total=0;
    for(int n=1;n<=400;++n) {
        Row a(n+1), p(n+1);
        for(int i=1; i<=n; ++i) {
            if(i<n) a[i]=i*A.back()[i];
            a[i]+=(n-i+1)*A.back()[i-1];
        }
        A.push_back(a);
        for(int i=1;i<=n;++i)
            for(int j=1;j<=i;++j)
                p[j]+=a[i]*A[i][j];
        if(p[0]!=0 || p[1]<=0 || p[n]!=1) return 1;
        int c=0;
        for(int b : {1,2,4,8,16}) {
            c=certify(p,b);
            if(c==n-1) break;
        }
        if(c!=n-1) {std::cerr<<"FAIL "<<n<<" "<<c<<std::endl;return 1;}
        total+=c;
        if(n%50==0) std::cout<<"Through degree "<<n<<": "<<total<<" distinct negative roots certified"<<std::endl;
    }
}
