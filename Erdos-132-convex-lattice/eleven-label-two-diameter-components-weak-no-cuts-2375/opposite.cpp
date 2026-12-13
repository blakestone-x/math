// Independent review: label path by its actual vertex IDs. Start orders
// collapse by interchanging rows and interchanging the edge endpoints.
// Give every possible single a permanent ID, then restrict to present IDs.
// An eligibility constraint in a row becomes "some earlier and some later
// element retained" after deleting high partners; predecessor/successor
// tests set a permanent obstruction on one side.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <vector>
using namespace std;
using M=uint64_t;
M one(int k){assert(0<=k&&k<64);return M(1)<<k;}
struct Pair{M requiresMask;vector<pair<M,M>> bans;int wit;};
int main(){
for(int t=4;t<=20;t++){
 long long lists=0,positive=0; int most=0,worst=0;
 for(int m1=0;m1<4;m1++)for(int m2=0;m2<4;m2++){
   int A=t+1,B=t+2,nA=B+1,E=t-t%2,H=t-1+t%2;
   vector<int> order; for(int j=0;j<=t;j+=2)order.push_back(j);
   order.push_back(A);for(int j=1;j<=t;j+=2)order.push_back(j);order.push_back(B);
   assert(int(order.size())==nA);
   int prev[64],next[64],sel[64],first[64],center[64];M D[64]{},unit[64]{},high[64]{},manage[64]{},side[64]{};
   fill(sel,sel+64,-1);fill(first,first+64,-1);fill(center,center+64,-1);
   for(int j=0;j<nA;j++)prev[order[j]]=order[(j+nA-1)%nA],next[order[j]]=order[(j+1)%nA];
   auto link=[](M *tbl,int x,int y){tbl[x]|=one(y);tbl[y]|=one(x);};
   for(int i=0;i<t;i++)link(D,i,i+1);
   link(D,A,B);for(int i=0;i+3<=t;i++)link(unit,i,i+3);
   int n=nA;
   auto jump=[&](int l,int r,int a,int b,int m){
     assert(next[l]==a&&next[r]==b);
     // With two selections, m=2 omits l--b, m=3 omits r--a.
     if(m!=2)link(unit,l,b);
     if(m!=3)link(unit,r,a);
     M left=one(l)|one(a),right=one(r)|one(b);
     side[l]=m>=2?left|right:right;
     side[r]=m>=2?left|right:left;
     for(int i:{l,r})if(m>=2 || (i==l)==(m==0)){
       sel[i]=n;link(unit,i,n);link(unit,next[i],n);manage[n++]=side[i];
     }
   };
   jump(E,H,A,B,m1);jump(A,B,1,0,m2);
   int fixed=n;
   vector<int> piles;
   for(int i:order)if(!side[i]){
     assert(i<=t&&next[i]==i+2);side[i]=one(i+1);
   }
   for(int i:order){
     if(t>=9&&3<=i&&i<=t-3)continue;
     first[i]=n;piles.push_back(n);
     for(int l=0;l<2;l++){
       center[n]=i;link(unit,i,n);
       if(sel[i]<0)manage[n]|=side[i];
       if(sel[prev[i]]<0)manage[n]|=side[prev[i]];
       n++;
     }
   }
   M act=one(nA)-1;
   vector<vector<int>> rows(nA);
   for(int i=0;i<n;i++)high[i]=unit[i]|D[i];
   for(int i:order){
     auto &r=rows[i];
     for(int j:order)if((unit[i]&one(j))&&(D[j]&one(prev[i])))r.push_back(j);
     if(sel[prev[i]]>=0)r.push_back(sel[prev[i]]);
     if(first[i]>=0){r.push_back(first[i]);r.push_back(first[i]+1);}
     if(sel[i]>=0)r.push_back(sel[i]);
     for(int j:order)if((unit[i]&one(j))&&(D[j]&one(next[i])))r.push_back(j);
     M urow=0;for(int j:r)urow+=one(j);assert(urow==unit[i]);
   }
   auto targets=[&](int x,int y){
     return y>=nA || ((one(prev[y])|one(next[y]))&high[x]);
   };
   vector<Pair> pairs;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
     if((high[i]&one(j))||!targets(i,j)||!targets(j,i))continue;
     if(t>=7&&j<=t&&j-i==5)continue;
     if(i>=nA&&(!(manage[i]&high[j])||!(manage[j]&high[i])))continue;
     Pair P{one(i)|one(j),{},-1};
     if(i<=t&&center[j]>=2&&center[j]<=t-2&&abs(center[j]-i)==2)P.wit=j;
     bool impossible=false;
     for(int x:{i,j}){
       int y=i+j-x;
       for(int c:order)if(unit[x]&one(c)){
         auto &r=rows[c];
         bool before=true;M left=0,right=0;
         for(int a:r){
           if(a==x){before=false;continue;}
           if(high[y]&one(a))continue;
           if(before)left|=one(a);else right|=one(a);
         }
         if(y==prev[c])right|=one(0);
         if(y==next[c])left|=one(0);
         if((left&(one(fixed)-1))&&(right&(one(fixed)-1)))impossible=true;
         else if(left&&right)P.bans.emplace_back(left,right);
       }
     }
     if(!impossible)pairs.push_back(P);
   }
   auto gen=[&](auto& self,int j,M mask)->void{
      if(j<int(piles.size())){
        self(self,j+1,mask);
        self(self,j+1,mask|one(piles[j]));
        self(self,j+1,mask|one(piles[j])|one(piles[j]+1));return;
      }
      int cost=0,kept=__builtin_popcountll(mask);M some=0,both=0;
      for(auto &p:pairs)if((mask&p.requiresMask)==p.requiresMask){
        bool valid=true;
        for(auto [l,r]:p.bans)if((mask&l)&&(mask&r)){valid=false;break;}
        if(valid){cost++;if(p.wit>=0){both|=some&one(p.wit);some|=one(p.wit);}}
      }
      lists++;most=max(most,cost);
      int e=t>=9?cost-kept+(t-5):cost-max(23,kept);
      worst=max(worst,e);
      if(t<=6)assert(cost<=23);
      if(t>=9)assert(e<=2);
      if(t<=8&&e>0){
        positive++;int cnt[3]={};
        for(int x=fixed;x<n;x++)if(both&one(x)){
          int c=center[x];cnt[c%2]++;cnt[2]+=max(c,t-c)>=5;
        }
        assert(*min_element(cnt,cnt+3)>=e);
      }
   };
   gen(gen,0,one(fixed)-1);
 }
 // restore the other orientation via row exchange (same graph).
 printf("%d %lld %d %lld %d\n",t,2*lists,most,2*positive,worst);
}
}
