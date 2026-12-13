// Exact finite certificates for both all-horizon threshold normalizations.
// Compile: g++ -std=c++17 -O3 -Wall -Wextra verify.cpp -o verify
// Requires the signed 128-bit integer extension. No floating-point operations.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using I = std::int64_t;
using W = __int128_t;
using std::vector;
void check(bool test) {
    if (!test) {
        std::fputs("certificate check failed\n",stderr);
        std::abort();
    }
}

namespace slope {
constexpr I S=I(1)<<24, J=8192, K=4096;
void certify(bool base) {
    // States x_i=X[i]/B, slopes and curvature lower bounds scaled by S.
    const I B=base ? I(1)<<20 : K*2048;
    vector<I> X;
    if (base) {
        for (I i=0;i<=B;++i) X.push_back(i);
    } else {
        for (I i=0;i<=K;++i) X.push_back(i);
        for (I u=1;u<2048;u*=2)
            for (I i=1;i<=K;++i) X.push_back((K+i)*u);
    }
    check(X.front()==0 && X.back()==B && S%B==0);
    I end=I(X.size())-1, cells=0, tests=0;
    vector<I> p(end+1,S), next(end+1), R(end+1);
    for (I i=1;i<=end;++i) {
        check(X[i]>X[i-1] && (i==1 || X[i]-X[i-1]>=X[i-1]-X[i-2]));
        if (base) R[i]=X[i-1]*(S/B); // R_1(x)=x, left edge of entire cell
    }
    for (I j=1;j<=(base ? 64 : J);++j) {
        // Keep all cells meeting 0<=jx<=11/2 plus the base-case domain.
        if (!base) while (j*X[end-1]>11*B/2) --end;
        const bool tail=(!base && j==J);
        const I adjust=tail ? 6*S : 0;
        if (!base) check(j*X[end]<6*B || (end==B && j<6));
        auto low=[&](I i) {return p[i]-adjust;};
        auto up=[&](I i) {
            I error=(i==0 ? 0 : j+j*(j-1)*(X[i]-X[i-1])*(S/B));
            return std::min(j*S,p[i]+error+adjust);
        };
        auto area=[&](I i) {return low(i)*(X[i]-X[i-1]);};
        I l=0, previous=0, sum=0;
        check(p[0]==j*S);
        for (I i=1;i<=end;++i) {
            I x=X[i], left=X[i-1];
            check(0<low(i) && p[i]<=j*S);
            // l is the largest index with integral >=1, or 0 if capped.
            sum+=area(i);
            while (l<i && sum>=S*B+area(l+1)) {
                sum-=area(l+1);
                ++l;
            }
            check(l<i && (l==0 || sum>=S*B) && sum<S*B+area(l+1));
            I width=x-X[l];
            ++cells;
            if (base && j==64 && j*x>=2*B) check(R[i]>=0);
            if (j>=64 && j*x>=2*B) {
                // D_j>=sqrt(2j)-.19/r; when not base also check the
                // source 1-2xP_j(x)d'_j(x)>=0 on the whole cell.
                W a=W(200)*left*low(i)+W(19)*B*S;
                W b=W(20000)*j*x*B*S*S;
                check(a*a>=b);
                if (!base) {
                    check(previous>0);
                    I m=low(i), v=up(previous);
                    check(v>=m);
                    if (2*m<=v) check(W(x)*v<=W(2)*S*B);
                    else check(W(2)*x*m*(v-m)<=W(B)*S*v);
                }
                ++tests;
            }
            if (base && j<64) {
                // Lower R on the whole cell from its source and retention.
                I m=low(i), w=up(i-1), v=up(previous);
                check(v>=m && w>=m);
                I g=S;
                if (previous==0) g-=(2*x*w+B-1)/B;
                else g-=I((W(2)*x*w*(v-m)+W(B)*v-1)/(W(B)*v));
                I retention=R[i]>=0 ? B-width : B-std::min(left,B/j);
                W a=W(retention)*R[i]+W(g)*(g>=0 ? left : x);
                R[i]=I(a/B-(a%B<0)); // signed floor
            }
            if (!tail) next[i]=S+((B-width)*p[i])/B;
            previous=l; // predecessor index for the next cell's left endpoint
        }
        if (!tail) {
            next[0]=(j+1)*S;
            p.swap(next);
        }
    }
    std::printf("%s: %lld grid updates/tests, %lld certified cells\n",
                base ? "base" : "compact including tail", (long long)cells,(long long)tests);
}
} // namespace slope

namespace affine {
constexpr I M=I(1)<<19,S=I(1)<<36,T=I(1)<<20,N0=338;
I root(const vector<I>& a,I drop,bool up) {
    I cut=a[M]-drop;
    if (cut<=0) return M*T;
    I l=std::lower_bound(a.begin(),a.end(),cut)-a.begin();
    check(l>=1 && l<=M && a[l-1]<cut && cut<=a[l]);
    I den=a[l]-a[l-1];
    I part=I((W(T)*(a[l]-cut)+(up ? den-1 : 0))/den);
    return (M-l)*T+part;
}
void certify() {
    vector<I> a(M+1),b(M+1);
    I oldlo=0,oldhi=0;
    for (I n=1;n<=N0;++n) {
        I l=0,sum=a[0];
        for (I i=1;i<=M;++i) {
            I t=a[i]-S;
            sum+=a[i];
            while (l<i && a[l]<=t) sum-=a[l++];
            I gain=2*sum-a[l]-a[i]-2*t*(i-l);
            if (l) gain+=I(W(a[l]-t)*(a[l]-t)/(a[l]-a[l-1]));
            check(gain>=0);
            b[i]=a[i]+gain/(2*M);
            check(b[i]>b[i-1] && b[i]<=32*S);
        }
        a.swap(b);
        I den=48*M*M;
        I err=n+I((W(n)*(n*n-1)*S+den-1)/den);
        I lo=root(a,S-err,false),hi=root(a,S+err,true);
        check(0<lo && lo<=hi && hi<=M*T);
        if (n>=2) {
            check(W(lo)*lo*n>W(oldhi)*oldhi*(n-1));
            if (n==2) check(W(hi)*hi*(n+1)<W(oldlo)*oldlo*n);
            else check(W(lo)*lo*(n+1)>W(oldhi)*oldhi*n);
        }
        if (n==1 || n==2 || n==3 || n==N0 || n%64==0)
            std::printf("n=%lld d_n(1) in [%lld,%lld] / %lld\n",
                (long long)n,(long long)lo,(long long)hi,(long long)(M*T));
        oldlo=lo; oldhi=hi;
    }
    std::puts("finite: 337 continuation-normalized increases, 1 drop and 336 horizon-normalized increases");
}
} // namespace affine

int main() {
    slope::certify(true);
    slope::certify(false);
    affine::certify();
    std::puts("PASS");
}

