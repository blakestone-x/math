// A directly observable-in-simulation statistic behind the TV threshold.
// For a spurious tight fit to a different noise vertex, multiply by
// 1-exp(-q*s). This is the conditional empty probability for its fictitious
// clock. Report the product and its square root, averaged over real streets.
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
mt19937_64 gen(720622);
double uniform01(){return ((gen()>>12)+.5)/4503599627370496.;}
struct Point{double x; int bit;};
vector<Point> cars;
void fill_interval(double x,double len){
    if(len<=1.)return;
    double a=uniform01()*(len-1);
    fill_interval(x,a);
    cars.push_back({x+a,int(gen()&1)});
    fill_interval(x+a+1,len-1-a);
}
struct Record{
    double total=0.,square=0.;
    void add(double p){ total+=p; square+=p*p; }
    void print(int n){
        double m=total/n;
        printf(" %.7f %.7f",m,sqrt((square/n-m*m)/(n-1)));
    }
};
void run(int L,int n,double lam){
    const double d=lam/(.31523675168719339806*L);
    Record overlaps[3],aff[3];
    const double z[3]={.5,1.,2.};
    for(int k=0;k<n;k++){
        cars.clear(); fill_interval(0.,L);
        double h[3]={1.,1.,1.};
        for(size_t i=1;i+1<cars.size();i++){
            // The seven difference vectors lie on the integer lattice.
            // Test for an occupied triangle of radius .9.
            double a=(cars[i].x-cars[i-1].x-1)/d;
            double b=(cars[i+1].x-cars[i].x-1)/d;
            if(a+b<1. || a+b>2.9)continue;
            int l=int(a),r=int(b);
            double s=(a-l)+(b-r);
            if(s>=.9)continue;
            int m=cars[i].bit-cars[i-1].bit+l;
            int j=cars[i+1].bit-cars[i].bit+r;
            if(abs(m)>1 || abs(j)>1 || abs(m+j)>1)continue;
            for(int t=0;t<3;t++)h[t]*=-expm1(-z[t]*sqrt(lam)*s);
        }
        for(int t=0;t<3;t++){overlaps[t].add(h[t]);aff[t].add(sqrt(h[t]));}
    }
    for(int t=0;t<3;t++){
        printf("%d %d %.0f %.1f",L,n,lam,z[t]);
        overlaps[t].print(n);aff[t].print(n);puts("");
    }
    fflush(stdout);
}
int main(){
    puts("length trials lambda z mean_product se mean_sqrt_product se");
    run(16384,5000,100);
    run(131072,2500,100);
    run(1048576,650,100);
    run(1048576,650,400);
}
