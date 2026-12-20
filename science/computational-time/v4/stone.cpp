// Direct simulation of minimum rounds in two homogeneous families.
// The first d coordinates represent a Lorentz interval. Remaining
// coordinates are independent intervals. d=1 gives the orthant.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <iomanip>
#include <numeric>
#include <random>
#include <thread>
#include <vector>
using namespace std;
using P=array<double,6>;
struct Row {int D,n,d,r; vector<int> counts;};
void sample(Row& z){
 int n=z.n,d=z.d,D=z.D;
 mt19937_64 rng(6338388ULL+1000000*D+10000*n+d*100000000);
 auto u=[&](){return double(rng()>>11)*0x1.0p-53;};
 normal_distribution<double> normal;
 vector<P> x(n);
 vector<int> h(n);
 z.counts.assign(n+1,0);
 auto before=[&](const P& a,const P& b){
   for(int l=d;l<D;l++)if(a[l]>=b[l])return false;
   double dt=b[0]-a[0]; if(dt<=0)return false;
   double s=0;for(int j=1;j<d;j++){double v=a[j]-b[j];s+=v*v;}
   return s<dt*dt;
 };
 for(int trial=0;trial<z.r;trial++){
  for(auto& a:x){
    if(d==1)a[0]=u();
    else {
     double r=pow(u(),1./d)/2;
     a[0]=u()<.5?r:1-r;
     double s=0;
     for(int i=1;i<d;i++){double v=normal(rng);s+=v*v;a[i]=v;}
     double f=r*pow(u(),1./(d-1))/sqrt(s);
     for(int i=1;i<d;i++)a[i]*=f;
    }
    for(int i=d;i<D;i++)a[i]=u();
  }
  sort(x.begin(),x.end(),[](const P& a,const P& b){return a[0]<b[0];});
  int best=0;
  for(int i=0;i<n;i++){
    h[i]=1;
    for(int j=i-1;j>=0;j--) if(h[j]>=h[i]&&before(x[j],x[i]))h[i]=h[j]+1;
    best=max(best,h[i]);
  }
  if(trial<5){
   vector<int> rank(n,1);
   for(int i=n-1;i>=0;i--)for(int j=i+1;j<n;j++)if(before(x[i],x[j]))rank[i]=max(rank[i],rank[j]+1);
   assert(*max_element(rank.begin(),rank.end())==best);
  }
  z.counts[best]++;
 }
 assert(accumulate(z.counts.begin(),z.counts.end(),0)==z.r);
}
int main(){
 vector<Row> rows;
 for(int D:{3,4,5,6})for(int n:{5,8,16,32,64,128,256})for(int d:{D,D-1,1}){
  if(d==2)continue;
  int r=n<=16?40000:n<=32?16000:n<=64?6000:n<=128?2600:1150;
  rows.push_back({D,n,d,r,{}});
 }
 vector<thread> jobs;
 for(int off=0;off<4;off++)jobs.emplace_back([&,off](){for(unsigned i=off;i<rows.size();i+=4)sample(rows[i]);});
 for(auto& t:jobs)t.join();
 cout<<"dimension,sites,lorentz_dimension,replicates,height,count\n";
 for(auto& z:rows)for(int i=1;i<=z.n;i++)if(z.counts[i])cout<<z.D<<','<<z.n<<','<<z.d<<','<<z.r<<','<<i<<','<<z.counts[i]<<'\n';
}
