// Static one- and simultaneous two-swap shadow bounds. If the recursion
// budget binds, fall back to a smaller fully counted cube union.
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
   V lost=0;
   std::array<std::array<V,m+1>,m+1> weights{};
   int used=cubes.size();
   for(;;){
     V visit=0,trial=0;
     if(layerMode)weights={};
     auto dfs=[&](auto&&self,int j,U yes,U no,int sign)->void{
        for(int i=j;i<used && visit<budget;i++){
           auto [a,b]=cubes[i];
           if((a&no)||(b&yes)) continue;
           a|=yes;b|=no;visit++;
           V t=V{1}<<(m-std::popcount(a|b));
           if(sign>0)trial+=t;else trial-=t;
           if(layerMode) {
              auto& k=weights[std::popcount(a)][std::popcount(b)];
              if(sign>0)++k;else --k;
           }
           self(self,i+1,a,b,-sign);
        }
     };
     dfs(dfs,0,0,0,1);
     if(visit<budget){lost=trial;break;}
     if(!used)return 2;
     used=used*4/5;
   }
   if(lost>CHOICES)return 2;
   const int e=(c+g)%m;
   if(layerMode){
     std::cout<<c<<" "<<g<<" "<<oldScores[c];
     V sum=0;
     for(int j=0;j<=m;j++){
       V removed=0;
       for(int a=0;a<=j;a++)for(int b=0;b<=m-j;b++)removed+=weights[a][b]*binom[m-a-b][j-a];
       if(removed>binom[m][j])return 2;
       sum+=removed;
       std::cout<<" "<<binom[m][j]-removed;
     }
     if(sum!=lost)return 2;
     std::cout<<std::endl;
   }else {
      std::cout<<c<<" "<<g<<" "<<e<<" "<<br<<" "<<cubes.size()<<" "<<used<<" "<<lost<<" "<<oldScores[c]+CHOICES-lost<<"\n";
   }
 }
}
