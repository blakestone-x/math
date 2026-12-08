// Independent inclusion-exclusion of swap shadows with the new maximum fixed.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <string>
#include <iostream>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>
using U=std::uint64_t;
using V=std::int64_t;
constexpr int m=32,n=33;
constexpr V PARENT_UPPER=3253746652;
constexpr V CHOICES=V{1}<<m;
constexpr int parent[m]={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20};
constexpr U bit(int i){return U{1}<<i;}
int main(int argc,char**argv){
 if(argc>2 || (argc==2&&std::string(argv[1])!="circular-extra"))return 2;
 const bool extra=argc==2;
 const int cap=extra?12:6;
 for(int c=0;c<m;c++)for(int g=0;g<=m;g++){
   std::vector<int> q(parent,parent+m);
   std::rotate(q.begin(),q.begin()+c,q.end());
   q.insert(q.begin()+g,n);
   int linear=2*n,circular=2*n;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
     linear=std::min(linear,j-i+std::abs(q[i]-q[j]));
     circular=std::min(circular,std::min(j-i,n-(j-i))+std::abs(q[i]-q[j]));
   }
   if(extra ? (linear<4 || circular>=4) : linear>=4)continue;
   const int breadth=extra?circular:linear;
   std::array<int,n+1> pos{};
   for(int j=0;j<n;j++)pos[q[j]]=j;
   std::set<std::pair<U,U>> unique;
   for(int a=1;a<n;a++)for(int b=a+1;b<=n;b++){
      const int lo=std::min(pos[a],pos[b]), hi=std::max(pos[a],pos[b]);
      U required=b<n?bit(b-1):0;
      U excluded=(bit(b-1)-1)^(bit(a-1)-1);
      for(int j=lo+1;j<hi;j++)excluded|=bit(q[j]-1);
      if(excluded&bit(m) || std::popcount(excluded)>cap)continue;
      unique.emplace(required,excluded);
   }
   if(unique.size()>160)throw std::logic_error("inclusion-exclusion resource limit");
   const std::vector<std::pair<U,U>> cubes(unique.begin(),unique.end());
   // Exact signed integer accumulation. A hard visit limit ensures
   // every intermediate absolute sum is at most 2,000,000 * 2^32.
   V lost=0,visits=0;
   auto dfs=[&](auto&&self,int j,U yes,U no,int sign)->void{
      for(int i=j;i<static_cast<int>(cubes.size());i++){
          auto [a,b]=cubes[i];
          if((a&no)||(b&yes))continue;
          a|=yes; b|=no;
          if(++visits>2'000'000)throw std::runtime_error("inclusion-exclusion visit limit");
          const V count=V{1}<<(m-std::popcount(a|b));
          lost+=sign*count;
          self(self,i+1,a,b,-sign);
      }
   };
   dfs(dfs,0,0,0,1);
   if(lost<0||lost>CHOICES)throw std::logic_error("union size range");
   std::cout<<c<<" "<<g<<" "<<breadth<<" "<<unique.size()<<" "<<lost<<" "<<PARENT_UPPER+CHOICES-static_cast<V>(lost)<<"\n";
 }
}
