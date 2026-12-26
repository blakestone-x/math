// Probability of surviving to digit n, for several list-size ceilings.
// S_m=m-4*j in units log(2)/4 where j is the number of zeros.
// Retain states up to 5 sqrt(n) above the expected zero count.
// The total discarded probability is at most n*exp(-50).
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <vector>
using namespace std;
double survive(int n,double barrier,double drift){
    vector<double> p(n+2);
    p[0]=1;
    int lastlow=0;
    for(int i=1;i<=n;i++){
        int a=max(0,int(ceil((i*(1+drift)-barrier)/4.)));
        int b=min(i,int(i/4.+5*sqrt(n)));
        for(int j=b;j>=a;j--)p[j]=.75*p[j]+(j==0?0:.25*p[j-1]);
        for(int j=lastlow;j<a;j++)p[j]=0;
        lastlow=a;
    }
    double s=0.;
    for(double x:p)s+=x;
    return s;
}
int main(){
    const double d=log(2.)/4;
    puts("n n_name_to_one_ratio critical_x=0.7 critical_x=1.5 base6_x=-1 base6_x=0 base6_x=1");
    double m=(2.75*log(2.)-log(6.))/d;
    for(int e:{8,12,16,18}){
        int n=1<<e;
        printf("%d %.7f",n,survive(n,6*e,0)/survive(n,2*e,0));
        for(double x:{.7,1.5})printf(" %.7f",survive(n,x*sqrt(3.*n),0.));
        for(int x:{-1,0,1})printf(" %.7f",survive(n,n*m+x*sqrt(3.*n),m));
        puts("");
    }
    printf("limit 3");
    for(double x:{.7,1.5})printf(" %.7f",erf(x/sqrt(2.)));
    for(int x:{-1,0,1})printf(" %.7f",.5*erfc(-x/sqrt(2.)));
    puts("");
}
