#include <vector>
#include <cmath>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <thread>
#include <cassert>
#include <limits>
using namespace std;
void run(bool A,int T){const int lo=-80,U=ceil(11*sqrt(double(T)))+100,L=U-lo+4; vector<double> x(L),y(L),s(L),cap(L);for(int i=0;i<L;i++){int j=i+lo;s[i]=ldexp(1.,-1-j);cap[i]=j>=0?1:ldexp(1.,j);if(j<=0&&j%2==0)x[i]=cap[i];}x[0]=0;
int last[2]={-1,-1};
for(int n=1;n<=T;n++){int upper=min(L-3,int(ceil(11*sqrt((double)n)))+2-lo); upper-=((upper+lo-n)&1);assert(upper>=last[n&1]);last[n&1]=upper;long long omitted=upper+2+lo;assert(omitted>0&&omitted*omitted>=121LL*n);int first=(n&1)?1:2;double bcoef=A?3.0/14:7.0/28,ci=A?28:56;
 if(A){ for(int i=first;i<=upper;i+=2){double b=x[i-1],d=x[i+1],B=4*s[i]*b,D=s[i]*d,H=-6+D*(4-D),P=4+D*H,c4=.5*d*D*H; y[i]=max(0.,min(cap[i],.5*(b+d)-bcoef*b*B+(c4-.5*B*d*P)/ci));}}
 else {for(int i=first;i<=upper;i+=2){double b=x[i-1],d=x[i+1],B=4*s[i]*b,D=s[i]*d,H=-6+D*(4-D),P=4+D*H,c4=.5*d*D*H;y[i]=max(0.,min(cap[i],.5*(b+d)-bcoef*b*B+(2*c4-.5*d*D*P*P)/ci));}}
 swap(x,y); if(n%2==0 && (n==12000||n==60000||n==200000||n==500000||n==1000000||n==2000000||n==T)){long double m0=0,m1=0,mx=0;for(int i=2;i<=upper;i+=2){m0+=x[i];m1+=max(i+lo,0)*x[i];mx=max(mx,(long double)x[i]);}if(A&&n==200000){assert(m0<.0035872L&&m1<1.94614L);}if(A&&n==4000000)assert(m1<2.009512L);if(!A&&n==4000000){assert(m1>1.874856L&&m0>.0007553247L&&mx<.000000457732L);}printf("%c %d M0 %.15Lf M1 %.15Lf max %.15Lf G0 %.15g\n",A?'A':'B',n,m0,m1,mx,x[-lo]);fflush(stdout);}
 }
}
int main(int argc,char**argv){static_assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53);int T=argc>1?atoi(argv[1]):4000000;assert(T==4000000);thread a(run,true,T),b(run,false,T);a.join();b.join();}
