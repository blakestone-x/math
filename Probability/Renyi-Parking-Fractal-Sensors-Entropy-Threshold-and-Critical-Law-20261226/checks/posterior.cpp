// Integration over all alternative errors by first differing digit.
// Floating point diagnostic. Low and high use support boxes for the
// unexpanded tails. They do not include rounding or sampling error.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
struct Pair {int x,y;double p,cdf;};
struct Bounds {double lo=0,hi=0;};
struct Model {
    mt19937_64 rng;
    double B,a,t,rho;
    vector<Pair> d;
    static constexpr double R=2.;
    Model(int seed,double base,double phase,double p):rng(seed),B(base),a(phase),t(p),rho(1/(B-1)){
        double mass=0;
        for(int x=-1;x<=1;x++) for(int y=-1;y<=1;y++){
            double prob=0;
            for(int i=0;i<=1;i++)for(int j=0;j<=1;j++)for(int k=0;k<=1;k++)
                if(j-i==x&&k-j==y)prob+=(i?t:1-t)*(j?t:1-t)*(k?t:1-t);
            if(prob>0){mass+=prob;d.push_back({x,y,prob,mass});}
        }
        d.back().cdf=1.;
    }
    double unif(){return ((rng()>>12)+.5)/4503599627370496.;}
    int draw(){double u=unif();int i=0;while(d[i].cdf<u)i++;return i;}
    // v=(x,y); remaining alternative = scale*Z for a fresh difference Z.
    // The smallest and largest possible sums differ from x+y by <=w.
    void integrate(double x,double y,double scale,int depth,double weight,double cutoff,
                   Bounds& total,Bounds& small){
        double w=scale*rho,s=x+y;
        if(min(x,y)+w<=0)return;
        bool ok=min(x,y)>w;
        bool crosses=s-w<=cutoff && s+w>cutoff;
        bool accurate=(w<.08*s && !crosses);
        if(depth>0 && !(ok&&accurate)){
            for(auto z:d)integrate(x-z.x*scale/B,y-z.y*scale/B,scale/B,depth-1,weight*z.p,cutoff,total,small);
            return;
        }
        // On a fully feasible cell E(Z1+Z2)=0. Jensen and the endpoint
        // secant bound the reciprocal sum on the cell.
        double l=ok?weight/s:0;
        double h=(s>w?(ok?weight*s/((s-w)*(s+w)):weight/(s-w)):INFINITY);
        total.lo+=l; total.hi+=h;
        if(s+w<=cutoff)small.lo+=l;
        if(s-w<=cutoff)small.hi+=h;
    }
    void run(int reps){
        const array<int,7> sizes={1,4,16,64,256,1024,4096};
        double stats[7][5]={};
        for(int rep=0;rep<reps;rep++){
            // Sample an insertion under intensity dr on [0,2].
            double r=R*unif(),x=r*unif(),y=r-x,sc=1;
            x/=a;y/=a;
            for(int j=0;j<22;j++){
                auto v=d[draw()];sc/=B;x+=v.x*sc;y+=v.y*sc;
            }
            Bounds den,num;
            integrate(x,y,1.,9,1./a,R/a,den,num);
            double logw=0,scale=1.;
            int col=0;
            for(int j=1;j<=sizes.back();j++){
                int k=draw();
                auto v=d[k];
                x+=v.x;y+=v.y;
                logw-=log(B*v.p);
                if(logw>100.)scale=0.;
                if(scale>0){
                    double fac=B/a*exp(logw);
                    if(j>1 && fac<1e-9*den.lo){
                        den.hi+=fac/(1-2*rho);
                    }else{
                        for(int h=0;h<int(d.size());h++){
                            auto u=d[h];
                            if(k!=h)integrate(x-u.x,y-u.y,1.,j==1?9:3,fac*u.p,j==1?R/a:-10.,den,num);
                        }
                    }
                    // Once the lower denominator makes the posterior
                    // negligible, keep it as an upper bound.
                    if(den.lo>1.e16*num.hi)scale=0.;
                }
                if(scale==0 && den.lo<=1.e16*num.hi){
                    // log weight has crossed 100 without a certificate.
                    // Continue with a conservative upper bound on probability.
                    den.hi=INFINITY;
                }
                if(j==sizes[col]){
                    double pl=scale==0?0:num.lo/den.hi;
                    double ph=min(1.,num.hi/den.lo);
                    if(!(pl>=0 && pl<=ph+1e-9)){puts("bound failure");exit(1);}
                    auto w=stats[col++];
                    w[0]+=pl; w[1]+=ph;w[2]+=ph*ph;
                    double h=1/sqrt(double(j));
                    w[3]+=pl>h;w[4]+=ph>h;
                }
                if(!scale){
                    while(col<int(sizes.size())){
                        double ph=min(1.,num.hi/den.lo);
                        auto w=stats[col];w[1]+=ph;w[2]+=ph*ph;
                        w[4]+=ph>1/sqrt(double(sizes[col++]));
                    }
                    break;
                }
                x/=B;y/=B;
            }
        }
        for(int j=0;j<7;j++){
            double *w=stats[j];
            for(int k=0;k<5;k++)w[k]/=reps;
            printf("%.9f,%.6f,%.4f,%d,%d,%.8f,%.8f,%.8f,%.8f,%.8f\n",B,a,t,sizes[j],reps,w[0],w[1],sqrt(max(0.,w[2]-w[1]*w[1])/(reps-1)),w[3],w[4]);
        }
        fflush(stdout);
    }
};
int main(){
    puts("base,phase,bias,n,trials,posterior_low,posterior_high,se_high,pass_low,pass_high");
    int seed=920370;
    for(double b:{5.,6.,exp2(2.75),7.,8.,64.,4096.}){
        Model(seed++,b,1.,.5).run(3000);
        if(b>=64)Model(seed++,b,sqrt(b),.5).run(3000);
    }
    Model(seed++,6.,1.,.25).run(3000);
}
