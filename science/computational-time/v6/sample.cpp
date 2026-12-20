// Fixed-seed direct sampling of rooted path height via the rank of the best parent.
// Compiled by path_check.py in a temporary directory. No input files.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
int main(){
    int n, denom, trials;
    std::mt19937_64 engine(16260516);
    while(std::cin>>n>>denom>>trials){
        if(n<2 || n>1000000 || denom<2 || trials<=0) return 1;
        double scale=1./std::log1p(-1./denom);
        // pop[h] is the number of reachable vertices at depth h or deeper.
        std::vector<int> pop(n+1,0);
        for(int z=0; z<trials; z++){
            int h=0; pop[0]=1;
            for(int i=1;i<n;i++){
                double u=((engine()>>12)+0.5)*0x1.0p-52;
                auto r=static_cast<int>(std::floor(std::log(u)*scale))+1;
                if(r>pop[0]) continue;
                int j=h;
                while(pop[j]<r) j--;
                h=std::max(h,j+1);
                for(int k=0;k<=j+1;k++) ++pop[k];
            }
            std::cout<<h<<" ";
            std::fill(pop.begin(),pop.begin()+h+1,0);
        }
        std::cout<<"\n";
    }
}
