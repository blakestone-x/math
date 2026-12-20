// Build random qubit effects and the actual cover graph, with no geometry in its construction.
// A greedy edge-disjoint path certificate. C++17, no external libraries.
#include <algorithm>
#include <cassert>
#include <iomanip>
#include <iostream>
#include <cmath>
#include <array>
#include <vector>
#include <random>
using namespace std;
struct E {double a,b,u,v;};
const E O{0,0,0,0},I{1,1,0,0};
inline bool lt(const E&x,const E&y){
 double a=y.a-x.a,b=y.b-x.b,u=y.u-x.u,v=y.v-x.v;
 return a>0&&b>0&&a*b>u*u+v*v;
}
inline double R(E x){double d=(1-x.a)*(1-x.b)-x.u*x.u-x.v*x.v;return d*d;}
struct Link{int start,end;};
void experiment(int n,int rep){
 mt19937_64 rng(63923ULL+123401ULL*n+rep);
 auto u=[&](){return double(rng()>>11)*0x1.0p-53;};
 vector<E> z;
 while(int(z.size())<n){ E x{u(),u(),u()-.5,u()-.5};if(lt(O,x)&&lt(x,I))z.push_back(x); }
 sort(z.begin(),z.end(),[](E x,E y){return x.a+x.b<y.a+y.b;});
 vector<double> prob(n);
 for(int i=0;i<n;i++)prob[i]=R(z[i]);
 vector<int> h(n,1),hc(n,1);
 vector<Link> g;
 int words=(n+63)/64;
 vector<vector<unsigned long long>> up(n,vector<unsigned long long>(words,0));
 for(int i=n-1;i>=0;i--){
    vector<unsigned long long> skip(words,0);
    for(int j=i+1;j<n;j++)if(lt(z[i],z[j])){
       h[i]=max(h[i],h[j]+1);
       up[i][j/64]|=1ULL<<(j%64);
       if((skip[j/64]>>(j%64))&1)continue;
       g.push_back({i,j});
       hc[i]=max(hc[i],hc[j]+1);
       for(int w=j/64;w<words;w++)skip[w]|=up[j][w];
    }
 }
 assert(hc==h);
 int height=*max_element(h.begin(),h.end());
 if(n<=256){
   int count=0;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(lt(z[i],z[j])){
       bool cover=true;
       for(int k=i+1;k<j;k++)if(lt(z[i],z[k])&&lt(z[k],z[j])){cover=false;break;}
       count+=cover;
   }
   assert(count==int(g.size()));
 }
 for(int pct:{25,50,75,90}){
   int r=max(1,height*pct/100);
   vector<bool> used(g.size(),false);
   vector<long double> dp(1,1);
   vector<int> prev((r+1)*n);
   double best1=0;long double expectation=0;
   for(int iter=0;iter<48;iter++){
     // Minimum R(start) for every end vertex and exact path length.
     vector<double> a=prob,b(n);
     for(int t=1;t<=r;t++){
        fill(b.begin(),b.end(),2.);
        for(int e=0;e<(int)g.size();e++)if(!used[e]){
           auto [i,j]=g[e];
           if(a[i]<b[j]){b[j]=a[i];prev[n*t+j]=e;}
        }
        swap(a,b);
     }
     double p=0;int j=-1;
     for(int u=0;u<n;++u)if(a[u]<1&&prob[u]/a[u]>p){p=prob[u]/a[u];j=u;}
     if(j<0)break;
     if(iter==0)best1=p;
     assert(p>0&&p<=1);
     double prod=1;
     for(int t=r;t>=1;--t){
       int e=prev[n*t+j];auto edge=g[e];
       assert(edge.end==j&&!used[e]);used[e]=true;
       prod*=prob[j]/prob[edge.start];j=edge.start;
     }
     assert(abs(p-prod)<1e-12);
     dp.push_back(0);
     for(int t=int(dp.size())-1;t>=1;--t)dp[t]=dp[t]*(1-p)+dp[t-1]*p;
     dp[0]*=1-p;
     expectation+=p;
   }
   // W=4^(number of entirely live paths) is a lower bound on every schedule cost.
   long double cap=1,err=0,cost=1,mass=0;
   for(long double m:dp){long double get=min(cap/cost,m);cap=max(0.L,cap-cost*get);err+=m-get;cost*=4;mass+=m;}
   assert(abs(mass-1)<1e-11);
   cout<<n<<","<<rep<<","<<g.size()<<","<<height<<","<<pct<<","<<r<<","<<dp.size()-1<<","<<best1<<","<<expectation<<","<<err<<"\n";
 }
}
int main(){
 cout<<setprecision(15)<<"n,rep,edges,height,percent,rounds,paths,top_survival,expected_active,error_lower_bound\n";
 for(int n:{256,1024,4096,8192}){
   int reps=n<=1024?12:(n==4096?6:3);
   for(int i=0;i<reps;i++)experiment(n,i);
   cerr<<"Certified "<<n<<endl;
 }
}
