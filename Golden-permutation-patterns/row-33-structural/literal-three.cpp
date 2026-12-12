#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
constexpr std::array<int,32> p={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20};
constexpr int N=33;
static V next(V x){V b=x&-x,y=x+b;return y|(((x^y)>>2)>>std::countr_zero(b));}
int main(){
 std::array<int,N> q{};
 int checked=0;
 for(int c=0;c<32;c++)for(int g=0;g<33;g++){
   int at=0;
   for(int i=0;i<N;i++)q[i]=(i==g?33:p[(c+at++)%32]);
   if(at!=32)return 2;
   int b=2*N;
   for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)
      b=std::min(b,std::abs(q[i]-q[j])+std::min(j-i,N-j+i));
   if(b<5)continue;
   ++checked;
   std::vector<std::array<U,5>> keys;
   keys.reserve(5456);
   for(V mask=7;mask<(V{1}<<N);mask=next(mask)){
      std::array<U,5> key{};
      int k=0;
      for(int v:q){V z=V{1}<<(v-1);if((mask&z)==0){
         U rank=v-1-std::popcount(mask&(z-1));
         key[k/6]|=rank<<(5*(k%6));++k;
      }}
      if(k!=30)return 2;
      keys.push_back(key);
   }
   if(keys.size()!=5456)return 2;
   std::sort(keys.begin(),keys.end());
   if(std::adjacent_find(keys.begin(),keys.end())!=keys.end())return 2;
 }
 if(checked!=660)return 2;
 std::cout<<"660 candidate seams of circular breadth at least 5: all 5456 linear three-deletion patterns distinct.\n";
}
