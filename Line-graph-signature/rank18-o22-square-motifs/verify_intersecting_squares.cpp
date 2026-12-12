#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B&s){int i=countr_zero(s);s&=s-1;return i;}
constexpr int ports=4,relations=6;
constexpr B allPorts=15;
struct Graph{int n;vector<E> edges;};
struct Item{B flags;int size;};
using Profile=array<vector<Item>,16>;

// Independent positive audit: loop over endpoint subsets; test a perfect
// matching by a separate memoized recurrence; check each extended induced graph
// from scratch by union-find, including the externally matched ports.
Profile directProfile(const Graph&G){
 array<B,22>A{};
 for(auto[a,b]:G.edges){A[a]|=bit(b);A[b]|=bit(a);}
 vector<int8_t> possible(bit(G.n),-1);possible[0]=1;
 auto pm=[&](auto&&self,B rem)->bool{
  if(possible[rem]>=0)return possible[rem];
  B before=rem;
  int a=take(rem);
  for(B q=rem&A[a];q;){
   int b=take(q);
   if(self(self,rem^bit(b))){possible[before]=1;return true;}
  }
  possible[before]=0;return false;
 };
 array<map<B,int>,16> rows;
 for(B ends=0;ends<bit(G.n);ends++){
  int sz=popcount(ends);
  if(sz%2||!pm(pm,ends))continue;
  B loc=ends&allPorts;
  for(B ex=0;ex<=allPorts;ex++)if(!(loc&ex)){
   B selected=ends|ex;
   array<int,22> p{};
   iota(p.begin(),p.end(),0);
   auto find=[&](int v){while(p[v]!=v)v=p[v];return v;};
   bool forest=true;
   for(auto[u,v]:G.edges)if((selected&bit(u))&&(selected&bit(v))){
    int x=find(u),y=find(v);
    if(x==y){forest=false;break;}
    p[x]=y;
   }
   if(!forest)continue;
   B relation=0;
   int k=0;
   for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,k++)
    if((selected&bit(a))&&(selected&bit(b))&&find(a)==find(b))relation|=bit(k);
   auto& z=rows[ex][(loc<<relations)|relation];
   z=max(z,sz/2);
  }
 }
 Profile answer;
 for(int ex=0;ex<=int(allPorts);ex++)for(auto[f,k]:rows[ex])answer[ex].push_back({f,k});
 return answer;
}

int main() {
 const Graph old{10,{{4,5},{4,6},{6,7},{7,5},{4,8},{8,9},{9,5},
                     {0,6},{1,7},{2,8},{3,9}}};
 const Graph replacement{6,{{4,5},{4,0},{4,1},{5,2},{5,3}}};
 const auto H=directProfile(old),T=directProfile(replacement);
 int oldStates=0,replacementStates=0,minGain=10,audited=0;
 for(int ex=0;ex<=int(allPorts);++ex){
  oldStates+=H[ex].size();replacementStates+=T[ex].size();
  for(auto x:T[ex]){
   int best=-1;
   for(auto y:H[ex])if((y.flags&~x.flags)==0&&y.size>best)best=y.size;
   assert(best>=x.size+1);
   const int gain=best-x.size;
   if(gain<minGain)minGain=gain;
   ++audited;
  }
 }
 assert(oldStates==222&&replacementStates==75&&audited==75&&minGain==1);
 cout<<"Theta(1,3,3) old states "<<oldStates<<" tree states "<<replacementStates
     <<" dominance audits "<<audited<<" minimum gain "<<minGain<<"\n";
}
