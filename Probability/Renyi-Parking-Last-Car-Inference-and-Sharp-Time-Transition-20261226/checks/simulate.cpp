// First-split sampler, C++17. Gaps in sites when k>0, physical units otherwise.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
mt19937_64 rng(202612261604ULL);
double uniform01(){ return ((rng()>>12)+0.5)/4503599627370496.; }
vector<double> gaps, times;
void park(double d, int k, double birth){
    if (k ? d<k : d<=1.) {gaps.push_back(d); return;}
    double slack=d-(k?k:1);
    double rate=k?(slack+1)/k:slack;
    double now=birth-log(uniform01())/rate;
    double a=k?uniform_int_distribution<long long>(0,(long long)slack)(rng):uniform01()*slack;
    park(a,k,now); times.push_back(now); park(slack-a,k,now);
}
void study(int L,int k,int reps){
    double c=exp(-2*0.57721566490153286061), h=k?1./k:0.;
    if(k){double H=0;for(int i=1;i<k;i++) H+=1./i;c=k*double(k)*exp(-2*H);}
    double b=c*L*h, cutoff=k?log1p(b)/h:c*L;
    double n[14]={};
    for(int j=0;j<reps;j++){
        gaps.clear(); times.clear(); park(L*double(k?k:1),k,0);
        int size=times.size(); assert(gaps.size()==times.size()+1);
        int last=max_element(times.begin(),times.end())-times.begin();
        double T=times[last], z=k?b/expm1(h*T):c*L/T;
        auto width=[&](int i){return k?(1+gaps[i]+gaps[i+1])/k:gaps[i]+gaps[i+1];};
        double win=width(last),prod=1;
        int rank=1,late=0;
        for(int i=0;i<size;i++){
            double w=width(i); assert(w>0);
            rank+=(w<win || (w==win && i<last));
            if(w*cutoff<40) prod*=-expm1(-w*cutoff);
            late+=(times[i]>cutoff);
        }
        if(rank<=4) n[rank-1]++;
        n[4]+=(z>=1); n[5]+=(late==1); n[6]+=(late==2);
        n[7]+=prod*prod; n[8]+=prod*(T<=cutoff);
        if(!k){
            auto ends=minmax_element(gaps.begin(),gaps.end());
            int m=ends.first-gaps.begin();
            double born=max(m?times[m-1]:0.,m<size?times[m]:0.);
            bool below=c*L*(1-*ends.second)<=1;
            n[9]+=below; n[10]+=below && z>=1;
            n[11]+=2*c*L*log(L)*(*ends.first)<=1;
            n[12]+=born<=sqrt(L);
            n[13]+=last==m || last==m-1;
        }
    }
    printf("%d,%d,%d",L,k,reps);
    for(int j=0;j<14;j++){
        if(k && j>=9) printf(",NA");
        else printf(",%.7f",n[j]/reps);
    }
    printf("\n"); fflush(stdout);
}
int main(){
    puts("L,k,trials,rank1,rank2,rank3,rank4,late0,late1,late2,proxy2,proxy_actual,maxdef,joint,minscaled,birth_half,last_touches_min");
    for(int L:{256,2048,8192}) study(L,0,12000);
    for(int k:{2048,512,128,4,1}) study(2048,k,10000);
    study(4096,2,12000);
}
