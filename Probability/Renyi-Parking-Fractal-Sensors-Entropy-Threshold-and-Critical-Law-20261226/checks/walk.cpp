// Survival of the reversed information walk, in units log(2)/4.
// j counts the zero symbols. The ceiling is exactly 2*exponent centered units.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <vector>
using namespace std;
double survival(int exponent,int kappa){
    const int n=1<<exponent;
    const double slope=kappa*sqrt(3./n);
    vector<double> p(n+2);
    p[0]=1;
    int lastlow=0;
    for(int i=1;i<=n;i++){
        int a=max(0, int(ceil((i*(1-slope)-2*exponent)/4.)));
        int b=min(i,int(i/4.+5*sqrt(n)));
        for(int j=b;j>=a;j--)p[j]=.75*p[j]+(j==0?0:.25*p[j-1]);
        for(int j=lastlow;j<a;j++)p[j]=0;
        lastlow=a;
    }
    double total=0;
    for(double x:p)total+=x;
    return total;
}
int main(){
    const double sigma=log(2.)*sqrt(3.)/4;
    puts("n kappa survival asymptote ratio scaled");
    for(int e:{8,11,14,16,18}){
        int n=1<<e;
        for(int k:{-1,0,1}){
            double f=exp(-.5*k*k)/sqrt(2*acos(-1.))+.5*k*erfc(-k/sqrt(2.));
            double pred=f*log(n)/(sigma*sqrt(n)),s=survival(e,k);
            printf("%d %d %.10f %.10f %.8f %.8f\n",n,k,s,pred,s/pred,s*sqrt(n)/log(n));
        }
    }
}
