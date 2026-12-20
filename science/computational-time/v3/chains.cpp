// Counts increasing chains by dynamic programming on a single order.
// Floating-point accumulation avoids overflow for the long chains.
// Compile with g++ -std=c++17 -O3 -pthread chains.cpp -o chains
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdint>
#include <random>
#include <thread>
#include <vector>
using namespace std;
struct Point {double t,x,y,z;};
template<int kind> bool precedes(Point a, Point b) {
 double t=b.t-a.t,x=b.x-a.x,y=b.y-a.y,z=b.z-a.z;
 if constexpr(kind==0) return (t>0)&(t*t>x*x+y*y+z*z);
 if constexpr(kind==1) return (t>0)&(t*t>x*x+y*y)&(z>0);
 return (t>0)&(x>0)&(y>0)&(z>0);
}
constexpr int K=12;
using Row=array<double,K>;
template<int kind> Row experiment(int n,int r){
 mt19937_64 rnd(20261219UL+5000UL*kind+100UL*n+r);
 auto u=[&](){return double(rnd()>>11)*0x1.0p-53;};
 vector<Point> points;
 while((int)points.size()<n){
   Point p{u(),u()-.5,u()-.5,u()-.5};
   if constexpr(kind==0) {if(!precedes<0>({0,0,0,0},p) || !precedes<0>(p,{1,0,0,0}))continue;}
   if constexpr(kind==1) {if(!precedes<1>({0,0,0,-.5},p) || !precedes<1>(p,{1,0,0,.5}))continue;}
   points.push_back(p);
 }
 sort(points.begin(),points.end(),[](Point a,Point b){return a.t<b.t;});
 vector<Row> dp(n);
 Row count{};
 double triple=0;
 vector<int> future(n);
 for(int i=0;i<n;i++) {
   Row now{};now[0]=1;
   for(int j=0;j<i;j++)if(precedes<kind>(points[j],points[i])){
       future[j]++;
       for(int k=1;k<K;k++)now[k]+=dp[j][k-1];
   }
   dp[i]=now;
   for(int k=0;k<K;k++)count[k]+=now[k];
 }
 for(int i=0;i<n;i++)triple+=future[i]*dp[i][1];
 assert(triple==count[2] && count.front()==n);
 return count;
}
int main(){
 puts("family,n,rep,k,chains");
 for(int j=0;j<3;j++) for(int n:{16384,32768}) {
  int reps=n==16384?16:4;
  for(int r=0;r<reps;r+=4){
   array<Row,4> data{}; vector<thread> jobs;
   for(int i=0;i<4;i++) jobs.emplace_back([&,i](){
      data[i]=j==0?experiment<0>(n,r+i):j==1?experiment<1>(n,r+i):experiment<2>(n,r+i);
   });
   for(auto &t:jobs)t.join();
   for(int i=0;i<4;i++) for(int k=1;k<=K;k++)
     printf("%s,%d,%d,%d,%.17g\n",j==0?"Lorentz":j==1?"product":"orthant",n,r+i,k,data[i][k-1]);
  }
  fprintf(stderr,"Completed model %d, N=%d\n",j,n);
 }
}
