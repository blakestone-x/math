#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
int main(){
 for(int n=2;n<=8;n++){
   vector<int> p(n);iota(p.begin(),p.end(),0);
   uint64_t hosts=0,sum=0,sum2=0;
   array<uint64_t,9> layer{};
   do{
     unordered_map<uint32_t,int> cnt;
     array<uint32_t,256> code{};
     code[0]=1;
     for(int i=0;i<n;i++){
       int earlier_smaller=0;
       for(int j=0;j<i;j++) if(p[j]<p[i])earlier_smaller|=1<<j;
       for(int s=0;s<(1<<i);s++){
         int r=__builtin_popcount(unsigned(earlier_smaller&s));
         uint32_t t=code[s], z=0;
         for(int q=0;q<__builtin_popcount(unsigned(s));q++){
           int a=(t>>(3*q))&7;
           z|=uint32_t(a+(a>=r))<<(3*q);
         }
         code[s|(1<<i)]=(1u<<(3*(__builtin_popcount(unsigned(s))+1)))|(z<<3)|r;
       }
     }
     for(int s=0;s<(1<<n);s++) if(!cnt.count(code[s])){
       cnt[code[s]]=1; layer[__builtin_popcount(unsigned(s))]++;
     }
     // For n=8 all rank digits fit in three bits, with a separate leading sentinel.
     uint64_t d=cnt.size();
     assert(d>=uint64_t(n+1)&&d<=uint64_t(1<<n));
     hosts++;sum+=d;sum2+=d*d;
   }while(next_permutation(p.begin(),p.end()));
   cout<<n<<" "<<hosts<<" "<<sum<<" "<<sum2<<" layers";
   for(int k=0;k<=n;k++)cout<<" "<<layer[k];
   cout<<"\n";
 }
}
