#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
using namespace std;
struct D{array<int,8> p{}, c{}, b{}; int R=0;};
int main(){long long total=0, allpairs=0, checks=0; for(int n=1;n<=7;n++){
 vector<D> v; vector<int> p(n);iota(p.begin(),p.end(),0);
 do{
 D d;for(int j=0;j<n;j++)d.p[p[j]]=j;
 for(int i=1;i<n;i++){d.c[d.p[i]]=d.c[d.p[i-1]]+(d.p[i]>d.p[i-1]);d.b[d.p[i]]=i-d.c[d.p[i]];}
 for(int cut=0;cut<n-1;cut++){
 vector<int> pos(n,-1);int j=0;
 for(int off=1;off<n;off++){int x=p[(d.p[cut]+off)%n];if(x>cut)pos[x]=j++;}
 int coch=0;for(int i=cut+2;i<n;i++){coch+=pos[i]<pos[i-1];d.R+=coch;}
 }
 int alt=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)alt+=(d.p[b]-d.p[a]+n*(d.b[d.p[b]]-d.b[d.p[a]]))/n;
 assert(alt==d.R);checks++;v.push_back(d);
 }while(next_permutation(p.begin(),p.end()));
 long long arrows=0, noncon=0, pairs=0;int minDrop=1000,minGap=1000,maxR=0;
 for(size_t i=0;i<v.size();i++)for(size_t j=0;j<v.size();j++){pairs++;const auto &s=v[i],&t=v[j];int mask=0, mn=100, mx=-1;bool ok=true;
 for(int u=0;u<n;u++){int z=s.b[u]+t.c[u];if(mask&(1<<z)){ok=false;break;}mask|=1<<z;mn=min(mn,z);mx=max(mx,z);}
 if(!ok || i==j)continue;
 arrows++;int drop=s.R-t.R;assert(drop>0);minDrop=min(minDrop,drop);
 if(mx-mn>n-1){noncon++;minGap=min(minGap,drop);assert(drop>=n-1);}
 }
 allpairs+=pairs;total+=arrows;
 for(auto &d:v)maxR=max(maxR,d.R);
 cout<<n<<" permutations "<<v.size()<<" pairs "<<pairs<<" arrows "<<arrows<<" nonconsecutive "<<noncon<<" min drop "<<(arrows?minDrop:0)<<" min nonconsecutive "<<(noncon?minGap:0)<<" max rank "<<maxR<<"\n";
 }cout<<"TOTAL pairs "<<allpairs<<" arrows "<<total<<" rank identity "<<checks<<"\n";}
