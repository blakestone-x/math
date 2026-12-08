// Exact new-pattern counts for one insertion in the known row-30 orientation.
// Peak allocation stays below two GiB by freeing the child bitset before ranking.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <vector>
using U=std::uint32_t; using V=std::uint64_t;
static constexpr int m=30;
static constexpr V SCORE=781538861;
static constexpr int parent[m]={12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20};
static constexpr U profile[m]={1,2,6,24,120,720,5040,40290,349683,2598877,12244541,35177607,69333827,104171759,126801898,129133830,111951346,83403013,53631815,29789341,14256392,5845500,2035061,593732,142505,27405,4060,435,30,1};
static constexpr U bit(int i){return U{1}<<i;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static U choose(int n,int k){V z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
int main(int argc,char**argv){
 if(argc<2||argc>3) return 2;
 int gap=std::stoi(argv[1]), depth=argc==3?std::stoi(argv[2]):m;
 if(gap<0||gap>m||depth<0||depth>m)return 2;
 U prefix=0,before[m]{},mask=0;
 for(int j=0;j<m;j++){int x=parent[j]-1;before[x]=mask;mask|=bit(x);if(j<gap)prefix|=bit(x);}
 std::vector<U> ids{0};
 U kinds=1,total=1;
 V gainedAll=0;
 std::vector<V> result;
 for(int k=0;k<=depth;k++){
   const U w=k+1, first=bit(k)-1, nmasks=k<m?choose(m,k+1):0;
   const V nkeys=V(kinds)*w, bins=(nkeys+63)/64;
   if(nkeys>UINT32_MAX)throw std::range_error("too many keys");
   std::vector<V> old(bins);
   for(int v=k;v<m;v++){
     U p=0,l=before[v],end=bit(v);
     for(U s=first;s<end;s=first?next(s):end){
       U key=w*ids[p++]+std::popcount(s&l);
       old[key>>6]|=V{1}<<(key&63);
     }
   }
   V gained=0;
   {
     std::vector<V> recv(bins);
     U p=0;
     for(U s=first;s<bit(m);s=first?next(s):bit(m)){
       U key=w*ids[p++]+std::popcount(s&prefix);
       recv[key>>6]|=V{1}<<(key&63);
     }
     if(p!=total)throw std::logic_error("new masks check");
     for(V j=0;j<bins;j++)gained+=std::popcount(recv[j]&~old[j]);
   }
   gainedAll+=gained;
   result.push_back((k<m?profile[k]:0)+gained);
   std::cerr<<"old-cardinality "<<k<<" gained "<<gained<<" lower "<<(SCORE+gainedAll)<<std::endl;
   if(k==depth)break;
   std::vector<U> rank(bins),nid(nmasks);
   U nids=0,at=0;
   for(V j=0;j<bins;j++){rank[j]=nids;nids+=std::popcount(old[j]);}
   if(nids!=profile[k])throw std::logic_error("pinned parent profile mismatch");
   for(int v=k;v<m;v++){
     U p=0,l=before[v],end=bit(v);
     for(U s=first;s<end;s=first?next(s):end){
       U key=w*ids[p++]+std::popcount(s&l);
       nid[at++]=rank[key>>6]+std::popcount(old[key>>6]&((V{1}<<(key&63))-1));
     }
   }
   if(at!=nmasks)throw std::logic_error("old masks check");
   ids.swap(nid);kinds=nids;total=nmasks;
 }
 std::cout<<"cut=0 gap="<<gap<<" exact="<<(depth==m)<<" lower="<<SCORE+gainedAll<<" |";
 for(V x:result)std::cout<<" "<<x;
 std::cout<<std::endl;
}
