// Independent literal patterns for the one archived-prefix candidate.
// Counts only child lengths 24..33; nothing below 24 is enumerated.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using V=std::uint64_t;
using Key=std::array<V,3>;
constexpr int n=33;
constexpr std::array<int,n> q={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,33,13,26,5,18,31,10,23,2,15,28,7,20};
static V next(V x){V b=x&-x,y=x+b;return y|(((x^y)>>2)>>std::countr_zero(b));}
static V choose(int n,int k){V z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
int main(){
 std::array<V,n> bit{};
 V labels=0;
 for(int i=0;i<n;i++){bit[i]=V{1}<<(q[i]-1);labels|=bit[i];}
 if(labels!=(V{1}<<n)-1)return 2;
 std::array<V,10> out{};
 // Length 33 has just one embedding. For every other length here
 // zero-based ranks fit in five bits, twelve positions per word.
 out[0]=1;
 for(int d=9;d>=1;d--){
   std::vector<Key> a;
   a.reserve(choose(n,d));
   for(V mask=(V{1}<<d)-1;mask<(V{1}<<n);mask=next(mask)){
     Key key{};
     int k=0;
     for(int i=0;i<n;i++)if((mask&bit[i])==0){
       const V v=q[i]-1-std::popcount(mask&(bit[i]-1));
       key[k/12]|=v<<(5*(k%12));++k;
     }
     if(k!=n-d)return 2;
     a.push_back(key);
   }
   if(a.size()!=choose(n,d))return 2;
   std::sort(a.begin(),a.end());
   out[d]=std::unique(a.begin(),a.end())-a.begin();
   std::cerr<<"child length "<<n-d<<" embeddings "<<a.size()<<" distinct "<<out[d]<<std::endl;
 }
 V total=0;
 for(V k:out)total+=k;
 std::cout<<"cut=0 gap=20 lengths=24..33 tail="<<total<<" |";
 for(int d=9;d>=0;d--)std::cout<<" "<<out[d];
 std::cout<<"\n";
}
