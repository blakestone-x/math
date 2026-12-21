// Independent front-versus-middle diagnostic for directed ordered graphs.
// Simulate only profiles within each side. Integrate all edges crossing the cut.
#include <algorithm>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <random>
#include <vector>
using std::vector;
struct Profile {
    int count=0;
    vector<int> bins;
    void step(int rank,bool free_start=false) {
        int h=-1;
        if(rank<=count){
            h=int(bins.size())-1;
            while(rank>bins[h]) rank-=bins[h--];
        } else if(!free_start) return;
        ++h; ++count;
        if(h==int(bins.size())) bins.push_back(0);
        ++bins[h];
    }
    int height() const {return int(bins.size())-1;}
};
// Given forward depths and all suffix path lengths, edges between sides are
// conditionally independent. Also integrate one extra head at the boundary.
double conditional(const Profile& left,const vector<int>& tail,double p,double q,
                   double *one_p=nullptr,double *one_q=nullptr) {
    int hi=left.height(), nlevels=int(tail.size());
    int cap=hi+nlevels;  // largest across-cut depth before adding a head
    double u=std::log1p(-p),v=std::log1p(-q),mean=cap;
    bool pulse=one_p!=nullptr;
    for(int h=cap+int(pulse);h>hi;--h){
        double pairs=0, wp=0, wq=0;
        int preceding=0;
        for(int d=hi;d>=0;--d){
            int j=h-1-d;
            if(j>=nlevels+int(pulse)) break;
            int m=left.bins[d];
            if(j<nlevels) pairs+=double(m)*tail[j];
            if(pulse) {
                double f=(j==0?1.:-std::expm1(v*tail[j-1]));
                wp+=f*std::exp(u*preceding)*(-std::expm1(u*m))/p;
                wq+=f*std::exp(v*preceding)*(-std::expm1(v*m))/q;
                preceding+=m;
            }
        }
        double miss=std::exp(v*pairs);
        if(h<=cap) mean-=miss;
        if(pulse){*one_p+=miss*wp;if(one_q)*one_q+=miss*wq;}
        // Remaining terms are each <= miss for the height and <= miss/q
        // for the scaled one-head gains. Under the input caps total < 1e-20.
        if(v*pairs < -95.) break;
    }
    return mean;
}
int main(){
    int k,b,reps;
    double p,q;
    std::mt19937_64 rng(700162026);
    std::cout<<std::setprecision(16);
    while(std::cin>>k>>b>>p>>q>>reps){
        if(k<1||b<2||b%2||k+b>10000000||!(1>p&&p>q&&q>=1e-6)||reps<2) return 2;
        double a=1/std::log1p(-p),c=1/std::log1p(-q);
        auto pick=[&](double factor){
            double u=((rng()>>12)+.5)*0x1.0p-52;
            return 1+int(std::log(u)*factor);
        };
        // Reuse a suffix of the reverse simulation at both cuts. Its extra
        // reverse steps need only have the correct law for the front test.
        auto tail_of=[](const Profile& x){
            auto t=x.bins;
            for(int j=int(t.size())-2;j>=0;--j)t[j]+=t[j+1];
            return t;
        };
        constexpr int draws=12;
        for(int z=0;z<reps;++z){
            Profile root,suffix;
            root.step(1,true);
            Profile base=root;
            for(int j=0;j<b/2;++j){
                base.step(pick(c));
                suffix.step(pick(c),true);
            }
            auto tail=tail_of(suffix);
            for(int j=0;j<b/2;++j)suffix.step(pick(c),true);
            auto full=tail_of(suffix);
            double wp=0,wq=0;
            double oldmid=conditional(base,tail,p,q,&wp,&wq);
            double oldfront=conditional(root,full,p,q);
            double first=0,mid=0,lastfirst=0,lastmid=0;
            for(int r=0;r<draws;++r){
                Profile f=root,m=base;
                for(int j=0;j<k;++j){
                    int i=pick(a);f.step(i);m.step(i);
                }
                first+=conditional(f,full,p,q,&lastfirst)-oldfront;
                mid+=conditional(m,tail,p,q,&lastmid)-oldmid;
            }
            std::cout<<oldmid<<' '<<first/draws<<' '<<mid/draws<<' '<<wp<<' '<<wq
                     <<' '<<lastfirst/draws<<' '<<lastmid/draws<<' '<<oldfront<<'\n';
        }
    }
}
