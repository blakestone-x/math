// Direct clearing sequences for short bridges. No reduction lemmas.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Board=array<unsigned char,13>;
using Arc=pair<int,int>;
struct Hash {
 size_t operator()(const Board& board) const {
  size_t h=0;
  for(int x:board)h=131*h+x;
  return h;
 }
};
vector<Arc> arcs;
unordered_map<Board,int,Hash> move_index;
Board step(Board c,Arc a) {
 assert(c[a.first]>=2);
 c[a.first]-=2; ++c[a.second]; return c;
}
int solve(const Board& c,int t) {
 if(t==1)return int(arcs.size());
 auto it=move_index.find(c);
 if(it!=move_index.end())return it->second;
 for(int a=0;a<int(arcs.size());a++)if(c[arcs[a].first]>=2)
   if(solve(step(c,arcs[a]),t-1)>=0)return move_index[c]=a;
 return move_index[c]=-1;
}
int main() {
 for(int j:{1,2}){
  int n=9+2*j;
  arcs.clear();
  auto add=[](int u,int v) { arcs.emplace_back(u,v);arcs.emplace_back(v,u); };
  for(int u:{0,3}){add(u,5);add(u,6);}
  for(int u:{1,4}){add(u,7);add(u,8);}
  add(0,3);add(1,4);add(2,6);add(2,8);add(6,8);
  add(5,9);for(int i=9;i+1<n;i++)add(i,i+1);add(n-1,7);
  move_index.clear();
  for(int r:{0,6,2}){
   int count=0;
   for(int t:{(16<<j)-2,(16<<j)-1}){
    for(int mask=0;mask<(1<<n);mask++)if(!(mask>>r&1)){
     Board c{};
     c[r]=t;
     for(int i=0;i<n;i++){int bit=mask>>i&1; c[i]+=bit;c[r]-=bit;}
     for(int k=t;k>1;k--){
      int a=solve(c,k);
      assert(a>=0 && a<int(arcs.size()));
      c=step(c,arcs[a]);
     }
     assert(count_if(c.begin(),c.end(),[](int x){return x==1;})==1);
     ++count;
    }
   }
   cout<<"j "<<j<<" source "<<r<<" cleared "<<count<<" memoized "<<move_index.size()<<endl;
  }
 }
}
