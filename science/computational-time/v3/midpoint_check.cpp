// Count predecessors and successors for a complete random order.
// Build with g++ -std=c++17 -O3 midpoint_check.cpp -o midpoint_check
#include <algorithm>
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
int main() {
    constexpr int n=65536;
    std::mt19937_64 random(94527193);
    auto u=[&](){return double(random()>>11)*0x1.0p-53;};
    std::vector<Entry> p;
    while ((int)p.size()<n) {
        Entry x{u(),u(),u()-.5,u()-.5};
        if (before({0,0,0,0},x) && before(x,{1,1,0,0})) p.push_back(x);
    }
    // Trace only gives a topological sort. The statistic needs just the comparisons.
    std::sort(p.begin(),p.end(),[](Entry x,Entry y){return x.a+x.b < y.a+y.b;});
    std::vector<int> past(n),future(n);
    for(int i=0;i<n;++i) {
        int count=0;
        for(int j=i+1;j<n;++j){
            int ok=before(p[i],p[j]);
            count+=ok;
            past[j]+=ok;
        }
        future[i]=count;
    }
    std::int64_t a=0,b=0;
    int k=0;
    for(int i=0;i<n;++i) {
        a+=past[i]; b+=future[i];
        if (std::min(past[i],future[i])>std::min(past[k],future[k])) k=i;
    }
    assert(a==b);
    int ps=0,fs=0;
    for(auto x:p){ps+=before(x,p[k]);fs+=before(p[k],x);}
    assert(ps==past[k] && fs==future[k]);
    double M=std::min(ps,fs)/double(n-1);
    std::printf("sample %d, ordered pairs %lld, past %d, future %d, M %.10f, raw -log2(M) %.6f\n",n,(long long)a,ps,fs,M,-std::log2(M));
    double delta=.05,lambda=std::log(6.*n/delta);
    for(int d=1;d<=5;++d) {
        double eta=std::pow(std::log(2/delta)/n,1./d);
        double l=std::pow((1-eta)/2,d), h=std::pow(.5,d);
        double lo=l-std::sqrt(2*l*lambda/(n-1));
        double hi=h+std::sqrt(2*h*lambda/(n-1))+2*lambda/(3*(n-1));
        std::printf("dimension %d, band [%.9f, %.9f] %s\n",d,lo,hi, (lo<=M && M<=hi) ? "retained" : "excluded");
        assert((lo<=M && M<=hi)==(d==4));
    }
}
