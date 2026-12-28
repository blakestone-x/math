// C++17. Coupled finite streets with E=xi/8. Bin reports are the only
// inputs to the blind rule. The oracle uses two additional bit differences.
// The label's score is 1/number_of_ties if it is one of the minima.
// Independent subtrees are the Poisson process after the first arrival.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>

namespace {
constexpr int length = 16384, trials = 12000;
std::mt19937_64 rng(14729);
double uniform() { return ((rng()>>12)+.5)/4503599627370496.; }
struct Car { double time; int bit; std::array<int,2> bins; };
std::vector<Car> cars;
void fill_interval(double x, double len, double time) {
    if (len<=1.) return;
    const double width=len-1., a=width*uniform();
    time-=std::log(uniform())/width;
    fill_interval(x,a,time);
    const int bit=int(rng()&1);
    const double y=x+a+bit/8.;
    cars.push_back({time,bit,{int(64*y),int(65*y)}});
    fill_interval(x+a+1.,width-a,time);
}
constexpr int digits[7][2]={{0,0},{0,1},{1,-1},{-1,0},{1,0},{-1,1},{0,-1}};
constexpr int inf=100000000;
// Units of 1/8 pixel. Return a candidate for one possible correction.
int candidate(int a,int b,int dx,int dy,int k) {
    int x=a-k*dx, y=b-k*dy;
    return x>-8 && y>-8 && x+y>-8 ? 8+x+y : inf;
}
int blind(int a,int b,int k) {
    int s=inf;
    for (auto &v:digits) s=std::min(s,candidate(a,b,v[0],v[1],k));
    return s;
}
struct Minima {
    int val=inf, count=0; bool hit=false;
    void add(int v,bool winner) {
        if (v<val) {val=v; count=0; hit=false;}
        if (v==val) { ++count; hit|=winner; }
    }
    double score() const {return (hit && val!=inf) ? 1./count : 0.;}
};
struct Stats {
    double sum=0.,sq=0.;
    void add(double x){sum+=x;sq+=x*x;}
    void report(const char* label) const {
        double p=sum/trials, se=std::sqrt((sq/trials-p*p)/(trials-1));
        std::printf("%-24s %.8f  %.8f\n",label,p,se);
    }
};
}
int main() {
    std::array<Stats,6> stats{};
    for(int rep=0;rep<trials;rep++){
        cars.clear();
        fill_interval(0,length,0);
        int win=int(std::max_element(cars.begin(),cars.end(),
            [](Car a,Car b){return a.time<b.time;})-cars.begin());
        std::array<Minima,4> rules{};
        for(int i=1;i+1<int(cars.size());i++){
            auto &l=cars[i-1], &m=cars[i], &r=cars[i+1];
            for(int d=0;d<2;d++){
                int k=64+d;
                int x=8*(m.bins[d]-l.bins[d]-k),y=8*(r.bins[d]-m.bins[d]-k);
                rules[d].add(blind(x,y,k),i==win);
                rules[d+2].add(candidate(x,y,m.bit-l.bit,r.bit-m.bit,k),i==win);
            }
        }
        for(int i=0;i<4;i++)stats[i].add(rules[i].score());
        for(int i=0;i<2;i++)stats[4+i].add(rules[2*i+1].score()-rules[2*i].score());
    }
    std::printf("L=%d  trials=%d  E=bit/8  seed=14729\n",length,trials);
    std::puts("rule                     mean        standard error");
    const char* names[]={"64 from photograph","65 from photograph","64 with bits","65 with bits",
                         "paired change, photo","paired change, bits"};
    for (int i=0;i<6;i++)stats[i].report(names[i]);
}
