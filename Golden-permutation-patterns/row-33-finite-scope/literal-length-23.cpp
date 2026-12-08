// Recompute the final archived prefix layer for cut 0 / gap 20
// by literal rank standardization, without the core-ID scorer.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using V=std::uint64_t;
constexpr int n=33,d=10;
constexpr std::array<int,n> q={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,33,13,26,5,18,31,10,23,2,15,28,7,20};
static V next(V x){V b=x&-x,y=x+b;return y|(((x^y)>>2)>>std::countr_zero(b));}
int main(){
 std::array<V,n> bit{};
 for(int i=0;i<n;i++)bit[i]=V{1}<<(q[i]-1);
 V count=1;
 for(int j=1;j<=d;j++)count=count*(n-j+1)/j;
 std::vector<std::array<V,2>> all;
 all.reserve(count);
 for(V mask=(V{1}<<d)-1;mask<(V{1}<<n);mask=next(mask)){
   std::array<V,2> key{};
   int k=0;
   for(int i=0;i<n;i++)if((mask&bit[i])==0){
      const V v=q[i]-1-std::popcount(mask&(bit[i]-1));
      key[k/12]|=v<<(5*(k%12));++k;
   }
   if(k!=23)return 2;
   all.push_back(key);
 }
 if(all.size()!=count)return 2;
 std::sort(all.begin(),all.end());
 std::cout<<"cut=0 gap=20 child-length=23 masks="<<count
          <<" distinct="<<std::unique(all.begin(),all.end())-all.begin()<<"\n";
}
