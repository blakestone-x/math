// One-, two- and three-replacement shadow bounds via disjoint Shannon splitting.
// If the recursion budget binds, count only the completed covered leaves.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using U=std::uint64_t;
using V=std::uint64_t;
constexpr int m=33,n=34;
constexpr V SCORE=6617973188, CHOICES=V{1}<<m;
constexpr int parent[m]={13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21};
constexpr U bit(int i){return U{1}<<i;}
int main(int argc,char**argv){
 int cap=argc>1?std::stoi(argv[1]):14;
 if(cap<5||cap>18)return 2;
 std::array<V,m> oldScores{};
 for(auto&s:oldScores)if(!(std::cin>>s)||s>SCORE)return 2;
 V budget=argc>2?std::stoull(argv[2]):350000;
 if(!budget)return 2;
 const bool layerMode=true;
 std::array<std::array<V,m+1>,m+1> binom{};
 for(int a=0;a<=m;a++){binom[a][0]=1; for(int b=1;b<=a;b++)binom[a][b]=binom[a-1][b-1]+binom[a-1][b];}
 std::set<std::pair<int,int>> filter;
 int ci,gi;
 while(std::cin>>ci>>gi){
   if(ci<0||ci>=m||gi<0||gi>m)return 2;
   filter.insert({ci,gi});
 }
 if(filter.empty())return 2;
 for(int c=0;c<m;c++)for(int g=0;g<=m;g++){
   if(!filter.count({c,g}))continue;
   std::vector<int> q(parent,parent+m);
   std::rotate(q.begin(),q.begin()+c,q.end());
   q.insert(q.begin()+g,n);
   int br=2*n;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
       br=std::min(br,std::min(j-i,n-(j-i))+std::abs(q[i]-q[j]));
   std::array<int,n+1> pos{};
   for(int j=0;j<n;j++)pos[q[j]]=j;
   std::set<std::pair<U,U>> unique;
   for(int a=1;a<n;a++)for(int b=a+1;b<=n;b++){
      const int lo=std::min(pos[a],pos[b]), hi=std::max(pos[a],pos[b]);
      U required=b<n?bit(b-1):0;
      U excluded=(bit(b-1)-1)^(bit(a-1)-1);
      for(int j=lo+1;j<hi;j++)excluded|=bit(q[j]-1);
      if(excluded&bit(m) || std::popcount(excluded)>33)continue;
      unique.emplace(required,excluded);
   }

   // bad[a][b] contains exactly the third labels whose value or position
   // is strictly between a and b. Donors themselves are removed below:
   // their mutual comparisons are handled by the order test.
   std::array<std::array<U,n+1>,n+1> bad{};
   for(int a=1;a<n;a++)for(int b=a+1;b<=n;b++){
      const int lo=std::min(pos[a],pos[b]),hi=std::max(pos[a],pos[b]);
      U v=(bit(b-1)-1)^(bit(a)-1);
      for(int j=lo+1;j<hi;j++)v|=bit(q[j]-1);
      bad[a][b]=bad[b][a]=v;
   }
   for(int a=1;a<=n-3;a++)for(int b=a+1;b<=n-2;b++)
      for(int d=b+1;d<=n-1;d++)for(int z=d+1;z<=n;z++){
      std::array<int,3> near{a,b,d};
      for(int i=0;i<3;i++){
         int s=near[i],t=z,x=near[(i+1)%3],y=near[(i+2)%3];
         const U from=bit(s-1)|bit(t-1), to=bit(x-1)|bit(y-1);
         if(pos[s]>pos[t])std::swap(s,t);
         if(pos[x]>pos[y])std::swap(x,y);
         if((s<t)!=(x<y))continue;
         const U required=from&~bit(m);
         const U excluded=(to|bad[s][x]|bad[t][y])&~from;
         if(excluded&bit(m) || std::popcount(required|excluded)>cap)continue;
         unique.emplace(required,excluded);
      }
   }

   // Also allow three simultaneous replacements. The highest changed
   // label is always donor z. Match the sorted triples by positions.
   for(int a=1;a<=n-5;a++)for(int b=a+1;b<=n-4;b++)
   for(int d=b+1;d<=n-3;d++)for(int e=d+1;e<=n-2;e++)
   for(int f=e+1;f<=n-1;f++)for(int z=f+1;z<=n;z++){
     const std::array<int,5> small{a,b,d,e,f};
     for(int ii=0;ii<5;ii++)for(int jj=ii+1;jj<5;jj++){
       std::array<int,3> A{z,small[ii],small[jj]},B{};
       int used=0;for(int k=0;k<5;k++)if(k!=ii&&k!=jj) B[used++]=small[k];
       const auto bypos=[&](int x,int y){return pos[x]<pos[y];};
       std::sort(A.begin(),A.end(),bypos);std::sort(B.begin(),B.end(),bypos);
       bool ok=true;
       for(int x=0;x<3;x++)for(int y=x+1;y<3;y++)
         if((A[x]<A[y])!=(B[x]<B[y]))ok=false;
       if(!ok)continue;
       U from=0,to=0,between=0;
       for(int k=0;k<3;k++){from|=bit(A[k]-1);to|=bit(B[k]-1);between|=bad[A[k]][B[k]];}
       const U required=from&~bit(m), excluded=(to|between)&~from;
       if((excluded&bit(m))||std::popcount(required|excluded)>cap)continue;
       unique.emplace(required,excluded);
     }
   }

   std::vector<std::pair<U,U>> cubes;
   for(auto [yes,no]:unique){
      bool redundant=false;
      for(auto [a,b]:unique){
          if((a!=yes||b!=no) && ((yes&a)==a) && ((no&b)==b)){
              redundant=true;break;
          }
      }
      if(!redundant)cubes.emplace_back(yes,no);
   }
   std::sort(cubes.begin(),cubes.end(),[](auto a,auto b){
     const int da=std::popcount(a.first|a.second),db=std::popcount(b.first|b.second);
     return da==db ? a<b : da<db;
   });
   // A Shannon split partitions assignments, so all counted leaves
   // contribute nonnegative, disjoint exact binomial layer counts.
   std::array<V,m+1> removed{};
   std::uint64_t visits=0;
   using Cube=std::pair<U,U>;
   auto search=[&](auto&& self,U free,int ones,const std::vector<Cube>& cubes)->void{
       if(cubes.empty())return;
       if(++visits>budget)return; // safe: leaves not counted are only omitted
       int w=std::popcount(free), n0=0,n1=0;
       std::array<int,m> occur{};
       auto add=[&](U p,int k){
          while(p){auto j=std::countr_zero(p);occur[j]+=k;p&=p-1;}
       };
       for(auto [yes,no]:cubes){
          int d=std::popcount(yes|no);
          if(!d){for(int j=0;j<=w;j++)removed[ones+j]+=binom[w][j];return;}
          add(yes|no,1+(32>>std::min(d,5)));
       }
       int best=std::max_element(occur.begin(),occur.end())-occur.begin();
       U b=bit(best);
       if(!(free&b)) std::abort();
       std::vector<Cube> lo,hi;
       lo.reserve(cubes.size());hi.reserve(cubes.size());
       for(auto [a,c]:cubes){
           if(!(a&b))lo.emplace_back(a,c&~b);
           if(!(c&b))hi.emplace_back(a&~b,c);
       }
       self(self,free^b,ones,lo);
       if(visits<=budget)self(self,free^b,ones+1,hi);
   };
   search(search,CHOICES-1,0,cubes);
   std::cout<<c<<" "<<g<<" "<<oldScores[c];
   for(int j=0;j<=m;j++){
      if(removed[j]>binom[m][j])return 2;
      std::cout<<" "<<binom[m][j]-removed[j];
   }
   std::cout<<std::endl;
   std::cerr<<c<<" "<<g<<" "<<cap<<" "<<cubes.size()<<" "<<visits<<"\n";
 }
}
