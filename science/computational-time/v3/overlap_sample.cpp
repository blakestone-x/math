// One synthetic qubit order, same generator/seed as midpoint_check.cpp.
// Compile g++ -O3 -std=c++17 overlap_sample.cpp -o overlap_sample
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
struct Entry { double a,b,u,v; };
static inline bool before(Entry x, Entry y) {
    double a=y.a-x.a, b=y.b-x.b, u=y.u-x.u, v=y.v-x.v;
    return (a>0) & (b>0) & (a*b>u*u+v*v);
}
struct Count {
    std::uint64_t lo=0,hi=0;
    void add(const Count& q) {
        lo+=q.lo;
        std::uint64_t prev=hi;
        hi+=q.hi+(lo<q.lo);
        if(hi<prev || hi>=1000000000ULL) std::abort();
    }
    long double convert() const {return ldexpl((long double)hi,64) + lo;}
};
long double C(int j) {
    return lgammal(4*(j+1))+1.5L*logl(acosl(-1.L))+lgammal(2*j+1)-lgammal(2*j+2.5L);
}
long double exact(int k) {
    return lgammal(k+1)+k*C(1)-C(k)-(k-1)*C(0);
}
int main() {
    constexpr int n=65536,M=16;
    std::mt19937_64 random(94527193);
    auto u=[&](){return double(random()>>11)*0x1.0p-53;};
    std::vector<Entry> p;
    while ((int)p.size()<n) {
        Entry x{u(),u(),u()-.5,u()-.5};
        if (before({0,0,0,0},x) && before(x,{1,1,0,0})) p.push_back(x);
    }
    std::sort(p.begin(),p.end(),[](Entry x,Entry y){return x.a+x.b < y.a+y.b;});
    std::vector<std::array<Count,M+1>> a(n);
    std::array<Count,M+1> sums{};
    for(int i=0;i<n;++i) {
        a[i][1].lo=1;
        for(int j=0;j<i;++j) {
            if(!before(p[j],p[i])) continue;
            for(int k=2;k<=M;++k) a[i][k].add(a[j][k-1]);
        }
        for(int k=1;k<=M;++k) sums[k].add(a[i][k]);
    }
    assert(sums[1].lo==n && sums[2].lo==217767467u);
    std::array<long double,M+1> logp{};
    std::printf("one sample n=%d. Chain counts exact in hex, probabilities floating point.\n",n);
    for(int k=1;k<=M;++k) {
        logp[k]=logl(sums[k].convert())-lgammal(n+1)+lgammal(n-k+1)+lgammal(k+1);
        std::printf("k=%2d chains=0x%llx%016llx U=%11.5Le P=%11.5Le U/P=%.7Lf\n",k,
            (unsigned long long)sums[k].hi,(unsigned long long)sums[k].lo,
            expl(logp[k]),expl(exact(k)),expl(logp[k]-exact(k)));
    }
    std::printf("scaled ratio from one order, exact finite Lorentz ratio, limiting value\n");
    for(int k=1;k<=M/2;++k) {
        long double scale=3*k*logl(4.L)-1.5L*logl(acosl(-1.L)*k);
        std::printf("k=%d estimated %.8Lf exact %.8Lf limit %.8Lf\n",k,
          expl(scale+logp[2*k]-2*logp[k]),expl(scale+exact(2*k)-2*exact(k)),2/acosl(-1.L));
    }
}
