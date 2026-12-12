#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <array>
#include <set>
// Independent scalar trivalent DP on the full support, no symbolic lemmas.
int main(){
 const std::array<int,6> limits{3,7,13,16,22,25};
 std::set<std::pair<int,int>> losses;
 unsigned cases=0;
 for(int n=2;n<=24;++n){
  const unsigned K=1u<<(n-1);
  std::vector<unsigned short> sum(K,0);
  for(unsigned S=1;S<K;++S)sum[S]=sum[S&(S-1)]+2+__builtin_ctz(S);
  std::vector<int8_t> cache(size_t(K)*(n+1),2);
  const auto f=[&](auto&& self,unsigned S,int d)->int{
   if(sum[S]<d)return -1;
   if(sum[S]==d)return 0;
   auto& c=cache[size_t(S)*(n+1)+d];if(c!=2)return c;
   int best=-1;
   for(unsigned T=S;T;){
    int i=31-__builtin_clz(T);const unsigned bit=1u<<i;T^=bit;
    const int a=i+2,next=a<d?self(self,S^bit,d-a):-self(self,S^bit,a-d);
    best=std::max(best,next);
    if(best==1)break;
   }
   return c=best;
  };
  for(int t=0;t<6;t++){
   const int b=n-t;if(b<2 || n>=limits[t])continue;
   ++cases;const int val=f(f,(K-1)^(1u<<(b-2)),b-1);
   if(val<0)losses.emplace(n,t);
   std::cout<<n<<' '<<t<<' '<<val<<'\n';
  }
 }
 const std::set<std::pair<int,int>> expected{{2,0},{5,2},{6,1},{6,4},{10,5}};
 assert(losses==expected);
 std::cout<<"PASS "<<cases<<" independent trivalent position checks; "<<losses.size()<<" losses\n";
}
