#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using U = uint64_t;
int d,q;U fullmask;std::vector<int> seq,L;
uint64_t nodes=0,limit=200000000;
std::mt19937_64 rng(1729);
int pc(U x){return __builtin_popcountll(x);}
bool dfs(U used,U labels,int last){
  if(++nodes>limit)return false;
  int k=pc(used);
  if(k==q)return !(labels&(U(1)<<L[last]));
  std::vector<std::pair<int,int>> cand;
  U avail=fullmask^used;
  for(U v=avail;v;v&=v-1){
    int y=__builtin_ctzll(v),c=L[last]^y;
    if(labels&(U(1)<<c))continue;
    if(k==q-1 && ((labels|(U(1)<<c))&(U(1)<<L[y])))continue;
    U lab2=labels|(U(1)<<c);int score=0;
    for(U w=avail^(U(1)<<y);w;w&=w-1){int z=__builtin_ctzll(w);score+=!(lab2&(U(1)<<(L[y]^z)));}
    cand.push_back({score*100+(rng()%100),y});
  }
  std::sort(cand.begin(),cand.end());
  for(auto [sc,y]:cand){
    U u2=used|(U(1)<<y),l2=labels|(U(1)<<(L[last]^y));
    // Every still unused label must occur on some possible remaining edge.
    U remaining=fullmask^u2,possible=0;
    for(U v=remaining|(U(1)<<y);v;v&=v-1){
      int x=__builtin_ctzll(v);
      for(U w=remaining|1;w;w&=w-1){int z=__builtin_ctzll(w);if(z!=x)possible|=U(1)<<(L[x]^z);}
    }
    if((possible|l2)!=fullmask)continue;
    seq.push_back(y);
    if(dfs(u2,l2,y))return true;
    seq.pop_back();
    if(nodes>limit)return false;
  }
  return false;
}
int main(int argc,char**argv){
  d=argc>1?atoi(argv[1]):4;q=1<<d;fullmask=q==64?~U(0):(U(1)<<q)-1;
  L.resize(q);for(int x=0;x<q;++x)L[x]=((x<<1)&(q-1))|(x>>(d-1));
  if(argc==d+2){for(int x=0;x<q;++x){L[x]=0;for(int j=0;j<d;++j)if((x>>j)&1)L[x]^=atoi(argv[j+2]);}}
  seq={0};bool ok=dfs(1,0,0);
  std::cout<<"dimension="<<d<<" nodes="<<nodes<<" found="<<ok<<"\n";
  if(ok){std::cout<<"cycle:";for(auto x:seq)std::cout<<' '<<x;std::cout<<"\nlabels:";for(int i=0;i<q;++i)std::cout<<' '<<(L[seq[i]]^seq[(i+1)%q]);std::cout<<'\n';}
}
