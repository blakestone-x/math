#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <set>
#include <string>
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
using W=std::vector<int>;
static const W parent={9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17};
static U bit(int at){return U{1}<<at;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static int pc(U x){return std::popcount(x);}
static W candidate(int c,int g){ W q=parent;std::rotate(q.begin(),q.begin()+c,q.end());q.insert(q.begin()+g,30);return q;}
static U choose(int n,int k){V r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
static W score(const W&q){
 int n=q.size(); if(n>30)throw std::range_error("n>30");
 std::vector<U> lt(n);for(int j=0;j<n;++j)for(int i=0;i<j;++i)if(q[i]<q[j])lt[j]|=bit(i);
 std::vector<U> ids{0};U prior=1;
 W result;
 for(int k=1;k<=n;k++){
   U cnt=k<n?choose(n-1,k):0; // next pass only queries subsets not using position n-1
   V keyCount=V(k)*prior;
   if(keyCount>UINT32_MAX)throw std::range_error("key count");
   U bins=(keyCount+63)/64;
   std::vector<V> seen(bins);
   U first=bit(k-1)-1;
   for(int j=k-1;j<n;j++){
     U a=0,end=bit(j),sm=lt[j];
     for(U s=first;s<end;s=first?next(s):end){
       U t=k*ids[a++]+pc(s&sm); seen[t>>6]|=V{1}<<(t&63);
     }
   }
   std::vector<U> rank(bins);
   U tally=0;
   for(U i=0;i<bins;i++){ rank[i]=tally; tally+=std::popcount(seen[i]); }
   std::vector<U> nextIds(cnt);
   U i=0;
   // Preserve global ranks, but cache only the prefix of the subset order
   // on [0,n-2]. A later pass always appends a position at most n-1.
   for(int j=k-1;j<n-1;j++){
     U a=0,end=bit(j),sm=lt[j];
     for(U s=first;s<end;s=first?next(s):end){
       U t=k*ids[a++]+pc(s&sm),p=t>>6; V b=V{1}<<(t&63);
       nextIds[i++]=rank[p]+std::popcount(seen[p]&(b-1));
     }
   }
   assert(i==cnt);
   ids.swap(nextIds);prior=tally;result.push_back(tally);
 }
 return result;
}
static W literal(const W& q){
 std::vector<std::set<W>> schemes(q.size()+1);
 for(U s=1;s<bit(q.size());s++){
   W seq;
   for(size_t i=0;i<q.size();i++)if(s&bit(i))seq.push_back(q[i]);
   auto ordered=seq;std::sort(ordered.begin(),ordered.end());
   for(int& x:seq)x=std::lower_bound(ordered.begin(),ordered.end(),x)-ordered.begin();
   schemes[seq.size()].insert(seq);
 }
 W result;
 for(size_t k=1;k<=q.size();k++)result.push_back(schemes[k].size());
 return result;
}
int main(int argc,char**argv){
 if(argc>1&&std::string(argv[1])=="audit"){
   int cases=0;
   for(int n=1;n<=6;n++){
     W q(n);std::iota(q.begin(),q.end(),1);
     do{
       if(score(q)!=literal(q))throw std::logic_error("literal profile mismatch");
       cases++;
     }while(std::next_permutation(q.begin(),q.end()));
   }
   std::cout<<"literal full-profile comparisons "<<cases<<std::endl;
   return 0;
 }
 if(argc<3) return 2;
 const int c=std::atoi(argv[1]),g=std::atoi(argv[2]);
 if(c<0||c>=29||g<0||g>29) return 2;
 auto h=score(candidate(c,g));
 std::cout<<c<<" "<<g<<" "<<std::accumulate(h.begin(),h.end(),V{0})<<" |";
 for(int x:h)std::cout<<" "<<x;
 std::cout<<std::endl;
}
