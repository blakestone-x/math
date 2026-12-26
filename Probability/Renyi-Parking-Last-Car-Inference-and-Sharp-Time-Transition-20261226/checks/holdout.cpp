// New seed. Measure births at the time of the split, before building any layout.
#include <cmath>
#include <random>
#include <cstdio>
#include <vector>
using namespace std;
struct Gap {double space, epoch;};
int main(){
    mt19937_64 rng(812154331);
    uniform_real_distribution<double> U(0.,1.);
    const int L=4096, trials=30000;
    const double y=0.00003760269133755005713, c=0.315236751687193398, raw=1/(2*c*L*log(L));
    long creators=0, small=0, leading=0, total=0;
    long count[5]={}, bins[4]={};
    vector<Gap> stack;
    for(int i=0;i<trials;++i){
        stack.push_back({L,0}); int hits=0; bool found=false;
        while(!stack.empty()){
            auto g=stack.back(); stack.pop_back();
            double w=g.space-1, x=w*U(rng), z=w-x, s=g.epoch-log1p(-U(rng))/w;
            hits+=(x<=y || z<=y);
            small+=(x<=y)+(z<=y);
            found|=(x<=raw || z<=raw);
            if(s>c*L) bins[int(4*c*L/s)]++;
            if(x>1) stack.push_back({x,s});
            if(z>1) stack.push_back({z,s});
            total++;
        }
        creators+=hits; count[hits>4?4:hits]++; leading+=found;
    }
    printf("L %d trials %d cars %ld\n",L,trials,total);
    printf("creator mean %.8f small gap mean %.8f\n",creators/double(trials),small/double(trials));
    printf("corrected CDF %.8f raw CDF %.8f\n",1-count[0]/double(trials),leading/double(trials));
    printf("creator counts 0 1 2 3 >=4:");
    for(auto n:count)printf(" %ld",n);
    printf("\nlate cars in successive quarters of (0,1):");
    for(auto n:bins)printf(" %ld",n);
    printf("\n");
}
