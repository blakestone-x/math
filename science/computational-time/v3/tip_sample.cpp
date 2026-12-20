// Empirical top-m successor ranks versus a fixed planar cap and exact population ranks.
// g++ -std=c++17 -O3 -pthread -Wall -Wextra -pedantic tip_sample.cpp -o tip_sample
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <random>
#include <thread>
#include <utility>
#include <vector>

namespace {
constexpr int M=128, R=96;
constexpr double true_p=1./70, lorentz_b=2./3465, orthant_b=8./17325;
constexpr std::uint64_t seed=271828183;
constexpr std::int64_t fac(int n){return n==0?1:n*fac(n-1);}
static_assert(fac(8)==70*fac(4)*fac(4));
static_assert(17325LL*fac(4)*fac(4)*fac(4)*16==8*fac(12));
// For the ball, 2^(-6)/3 times 4! / ((5/2)(7/2)(9/2)(11/2)).
static_assert(3465LL*fac(4)*16==2*64*3*5*7*9*11);

struct Point {double t,x,y,z;};
double square(double x){return x*x;}
double norm2(Point v){return square(v.x)+square(v.y)+square(v.z);}
template<bool L> inline bool before(Point a,Point b){
    if constexpr(L) return (b.t>a.t) & (square(b.t-a.t)>
         square(b.x-a.x)+square(b.y-a.y)+square(b.z-a.z));
    else return (b.t>a.t)&(b.x>a.x)&(b.y>a.y)&(b.z>a.z);
}
struct Moments {double p,b;};
template<bool L> Moments measure(const std::vector<Point>& points,const std::vector<int>& ids){
    double pairs=0, stars=0;
    double n=ids.size();
    assert(n>=3);
    for(int i:ids){
        int past=0;
        for(int j:ids) past+=before<L>(points[j],points[i]);
        pairs+=past;
        stars+=past*(past-1);
    }
    Moments h{pairs/(n*(n-1)), stars/(n*(n-1)*(n-2))};
    assert(0<=h.b&&h.b<=h.p&&h.p<=.5);
    return h;
}

// A lower bound on the number of nonsuccessors, including self. To pass
// a candidate over, prove that this bound exceeds the current m-th count.
template<bool L> struct Bound {
    static constexpr int bins=4096;
    std::array<std::array<int,bins+1>,L?8:4> count{};
    explicit Bound(const std::vector<Point>& points){
        for(Point v:points){
            int k; double threshold;
            if constexpr(L){
                k=(v.x>=0)+2*(v.y>=0)+4*(v.z>=0);
                threshold=v.t-std::sqrt(norm2(v));
            } else {
                std::array<double,4> a{v.t,v.x,v.y,v.z};
                k=std::min_element(a.begin(),a.end())-a.begin();
                threshold=a[k];
            }
            assert(threshold>=0 && threshold<1);
            ++count[k][1+int(bins*threshold)];
        }
        for(auto &row:count) std::partial_sum(row.begin(),row.end(),row.begin());
    }
    int lower(Point v)const{
        int total=0;
        if constexpr(L){
            // For a successor (s,w), s-|w| > t - dot(x, w/|w|).
            // Bound that dot product above by the norm of the coordinates
            // of x agreeing in sign with the spatial octant of w.
            for(int k=0;k<8;++k){
                double r2=((v.x>=0)==bool(k&1)?square(v.x):0)
                         +((v.y>=0)==bool(k&2)?square(v.y):0)
                         +((v.z>=0)==bool(k&4)?square(v.z):0);
                int j=std::max(0,int(bins*(v.t-std::sqrt(r2)-1e-11)));
                total+=count[k][j];
            }
        } else {
            std::array<double,4> a{v.t,v.x,v.y,v.z};
            for(int i=0;i<4;++i) total+=count[i][int(bins*a[i])];
        }
        return total;
    }
};
struct Result {Moments cap,oracle,rank; double ncap, swapped;};
template<bool L> Result sample(int n,int round){
    std::mt19937_64 rng(seed+std::uint64_t(1000000)*n+10000*L+round);
    auto u=[&](){return double(rng()>>11)*0x1.0p-53;};
    std::vector<Point> points;
    points.reserve(n);
    std::vector<double> q(n);
    std::vector<int> cap, oracle(n);
    double height=std::pow((L?32.:24.)*M/n,.25);
    assert(height<=1);
    for(int i=0;i<n;++i){
        Point v;
        if constexpr(L){
            // Time density proportional to min(t,1-t)^3, uniform spatial ball.
            double radius=.5*std::sqrt(std::sqrt(u()));
            double t=u()<.5?radius:1-radius;
            do {v={t,2*u()-1,2*u()-1,2*u()-1};}while(norm2(v)>=1);
            v.x*=radius; v.y*=radius; v.z*=radius;
            assert(before<L>({0,0,0,0},v)&&before<L>(v,{1,0,0,0}));
            q[i]=1-square(square(1-v.t)-norm2(v));
            if(4*v.t<=height) cap.push_back(i);
        } else {
            v={u(),u(),u(),u()};
            q[i]=1-(1-v.t)*(1-v.x)*(1-v.y)*(1-v.z);
            if(v.t+v.x+v.y+v.z<=height) cap.push_back(i);
        }
        points.push_back(v);
        oracle[i]=i;
    }
    // Start the exact search with the m best population deficits. These
    // affect its cost, never the answer. Break empirical ties by input index.
    std::nth_element(oracle.begin(),oracle.begin()+M,oracle.end(),
                     [&](int a,int b){return q[a]<q[b];});
    oracle.resize(M);
    auto score=[&](int i){
        int successors=0;
        for(Point w:points) successors+=before<L>(points[i],w);
        return n-successors;
    };
    std::vector<bool> done(n);
    std::vector<std::pair<int,int>> ranked;
    int cutoff=0;
    for(int i:oracle){
        done[i]=true;
        int d=score(i);
        cutoff=std::max(cutoff,d);
        ranked.emplace_back(d,i);
    }
    Bound<L> bound(points);
    for(int i=0;i<n;++i){
        if(done[i]||bound.lower(points[i])>cutoff) continue;
        int d=score(i);
        if(d<=cutoff) ranked.emplace_back(d,i);
    }
    std::sort(ranked.begin(),ranked.end());
    ranked.resize(M);
    if(n==4096 && round==0){
        std::vector<std::pair<int,int>> brute;
        for(int i=0;i<n;++i) brute.emplace_back(score(i),i);
        std::sort(brute.begin(),brute.end());
        brute.resize(M);
        assert(brute==ranked);
    }
    std::vector<int> selected;
    int swaps=0;
    for(auto v:ranked){selected.push_back(v.second);swaps+=!done[v.second];}
    return {measure<L>(points,cap),measure<L>(points,oracle),
            measure<L>(points,selected),double(cap.size()),double(swaps)/M};
}
struct Stat {
    double sum=0,s2=0;
    void add(double v){sum+=v;s2+=v*v;}
    double mean()const{return sum/R;}
    double se()const{return std::sqrt(std::max(0.,s2-sum*sum/R)/(R*(R-1)));}
};
template<bool L> void run(int n){
    constexpr int threads=8;
    std::array<Result,R> vals;
    std::vector<std::thread> tasks;
    for(int t=0;t<threads;++t) tasks.emplace_back([&,t](){
        for(int r=t;r<R;r+=threads) vals[r]=sample<L>(n,r);
    });
    for(auto& t:tasks) t.join();
    Stat cap_size,swaps,corrected;
    std::array<Stat,4> p,b;
    for(auto v:vals){
        cap_size.add(v.ncap);
        swaps.add(v.swapped);
        assert(v.rank.p>0);
        corrected.add(1e6*v.rank.b*std::pow(true_p/v.rank.p,27./13));
        std::array<Moments,4> modes={v.cap,v.oracle,v.rank,
                                    Moments{v.rank.p-v.cap.p,v.rank.b-v.cap.b}};
        for(int i=0;i<4;++i){p[i].add(1000*modes[i].p);b[i].add(1e6*modes[i].b);}
    }
    assert(std::abs(cap_size.mean()-M)<6*std::sqrt(double(M)/R));
    assert(std::abs(p[0].mean()-1000*true_p)<6*p[0].se());
    assert(std::abs(b[0].mean()-1e6*(L?lorentz_b:orthant_b))<6*b[0].se());
    std::printf("%-7s %6d   %6.2f   %5.2f%%", L?"Lorentz":"orthant",n,cap_size.mean(),100*swaps.mean());
    for(auto s:p) std::printf("  %5.2f(%4.2f)",s.mean(),s.se());
    for(auto s:b) std::printf("  %5.1f(%4.1f)",s.mean(),s.se());
    std::printf("  %5.1f(%4.1f)\n",corrected.mean(),corrected.se());
}
}
int main(){
    std::printf("D=4, m=%d, %d orders per setting, seed base %llu. Each block gives cap, population, rank, paired rank-cap means (MC SE).\n",M,R,(unsigned long long)seed);
    std::printf("Exact cap: 1000 p=%.3f, 10^6 b=%.3f Lorentz or %.3f orthant. Swap = fraction replaced from population to rank.\n",
                1000*true_p,1e6*lorentz_b,1e6*orthant_b);
    std::printf("model        N     cap n    swap        1000 p (cap, population, rank, difference)        10^6 b (cap, population, rank, difference, corrected)\n");
    for(int n:{4096,65536}){run<true>(n);run<false>(n);}
}
