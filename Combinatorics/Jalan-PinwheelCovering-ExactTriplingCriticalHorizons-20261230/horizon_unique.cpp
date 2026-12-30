// Exact finite horizon check for k=4,5,6. C++17, standard library.
// Uses Jalan's Lemma 6.1 (period cap) and Theorem 3.1 (compression).
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <unordered_map>
using namespace std;
constexpr int CYCLIC = -2, VISITING = -1;
using Key = uint64_t;
struct Solver {
 int k; array<int,6> P{};
 unordered_map<Key,int> memo;
 int dfs(Key s){
   auto old=memo.find(s);
   if(old!=memo.end())return old->second==VISITING?CYCLIC:old->second;
   memo.emplace(s,VISITING);
   Key tick=0; array<int,6>x{};
   for(int j=0;j<k;j++){x[j]=(s>>(6*j))&63; if(x[j])tick|=Key(x[j]-1)<<(6*j);}
   int best=0;
   for(int i=0;i<k;i++)if(x[i]==0){
     int q=dfs(tick|(Key(P[i]-1)<<(6*i)));
     if(q==CYCLIC){memo[s]=CYCLIC;return CYCLIC;}
     best=max(best,1+q);
   }
   memo[s]=best;return best;
 }
};
int main(){
 for(int k=4;k<=6;k++){
   int cap = k==4?8:k==5?16:35, bound = k==4?15:k==5?34:102;
   // If any period > cap, the source Lemma 6.1 gives finite lifetime <=2cap-1.
   assert(2*cap-1<=bound);
   array<int,6> p{};
   long long all=0, power_prune=0, teams_prune=0, count_prune=0, checked=0, cyclic=0, finite=0;
   int best=0, best_count=0;
   function<void(int,int)> rec=[&](int i,int low){
     if(i<k){for(int v=low;v<=cap;v++){p[i]=v;rec(i+1,v);}return;}
     all++;
     // Small k run exhaustive full state recursion. For k=6 use the
     // source exact compression to eliminate smallest period 2 or
     // a team of two period-3 agents. If such compressed instance fails,
     // finite lifetime <=2*g(5)+1 or <=3*g(4)+2, respectively.
     if(k==6 && p[0]==2){power_prune++;return;}
     if(k==6 && p[0]==3 && p[1]==3){teams_prune++;return;}
     // Window ceiling capacity eliminates tuples that cannot cover bound.
     if(k==6){
       int total=0;
       for(int j=0;j<k;j++)total+=(bound+p[j]-1)/p[j];
       if(total<bound){count_prune++;return;}
     }
     Solver z;z.k=k;z.P=p;
     int g=z.dfs(0);checked++;
     if(g==CYCLIC){cyclic++;return;}
     finite++;
     assert(g<=bound);
     if(g>best){best=g;best_count=1;}else if(g==best)best_count++;
   };
   rec(0,2);
   cout<<"k "<<k<<" tuples "<<all<<" period2 "<<power_prune<<" team3 "<<teams_prune
       <<" capacity "<<count_prune<<" checked "<<checked<<" cyclic "<<cyclic
       <<" finite "<<finite<<" max checked finite "<<best<<" count "<<best_count<<endl;
   assert(checked+power_prune+teams_prune+count_prune==all);
 }
 cout<<"PASS"<<endl;
}
