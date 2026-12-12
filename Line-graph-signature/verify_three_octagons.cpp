#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Bits=uint32_t;
using Edge=pair<int,int>;
constexpr int N=24;
vector<int> ordinary;
array<Bits,N> G{};
vector<Edge> factor, chosen;
vector<Bits> third;
array<int,3> inside={};
long long checked=0,fail=0;
int cyc(int u,int add){return 8*(u/8)+(u%8+add+8)%8;}
void add(int u,int v){G[u]|=1u<<v;G[v]|=1u<<u;}
void drop(int u,int v){G[u]^=1u<<v;G[v]^=1u<<u;}
int dist(int u,int v){const int w=abs(u-v);return min(w,8-w);}
bool shortPath(int u,int v){
 Bits seen=1u<<u,front=seen;
 for(int i=0;i<3;i++){
   Bits next=0;
   for(Bits T=front;T;T&=T-1)next|=G[__builtin_ctz(T)];
   if(next>>v&1u)return true;front=next&~seen;seen|=next;
 }
 return false;
}
bool forest(Bits b){
 int par[N];iota(par,par+N,0);
 auto rt=[&](int u){while(par[u]!=u)u=par[u];return u;};
 for(Bits s=b;s;s&=s-1){
   int u=__builtin_ctz(s);
   for(Bits t=(s&~(1u<<u))&G[u];t;t&=t-1){
     int v=__builtin_ctz(t),i=rt(u),j=rt(v);
     if(i==j)return false;
     par[i]=j;
   }
 }
 return true;
}
Bits withAnchor(int u){
 Bits p=1u<<u;
 for(int i:{2,3,5,6})p|=1u<<cyc(u,i);
 return p;
}
bool verify(){
 for(auto [u,v]:chosen)if(u/8!=v/8){
   const int thirdCycle=3-u/8-v/8;
   const Bits fixed=withAnchor(u)|withAnchor(v);
   for(Bits p:third)if(forest(fixed|(p<<(8*thirdCycle))))return true;
 }
 return false;
}
void scan(Bits free){
 if(!free){
  checked++;
  if(!verify()){fail++;if(fail<=5){cout<<"FAIL ";for(auto [u,v]:chosen)cout<<u<<"-"<<v<<" ";cout<<"\n";}}
  return;
 }
 const int u=__builtin_ctz(free);free^=1u<<u;
 for(Bits s=free;s;s&=s-1){
   const int v=__builtin_ctz(s);const bool internal=u/8==v/8;
   if(internal&&(inside[u/8]||dist(u,v)<4))continue;
   if(shortPath(u,v))continue;
   if(internal)inside[u/8]++;
   add(u,v);chosen.emplace_back(u,v);
   scan(free^(1u<<v));
   drop(u,v);chosen.pop_back();if(internal)inside[u/8]--;
 }
}
int main(){
 Bits free=0;
 for(int block=0;block<3;block++)for(int i=0;i<8;i++){
  const int u=8*block+i;add(u,cyc(u,1));
  if(i!=0&&i!=3)free|=1u<<u;
 }
 for(int a=0;a<8;a++)for(int b=3;b<=5;b++){
    Bits p=(1u<<a)|(1u<<((a+1)%8))|(1u<<((a+b)%8))|(1u<<((a+b+1)%8));
    third.push_back(p);
 }
 sort(third.begin(),third.end());third.erase(unique(third.begin(),third.end()),third.end());
 assert(third.size()==12);
 scan(free);
 assert(checked==1447360&&fail==0);
 cout<<"checked="<<checked<<" unresolved="<<fail<<" patterns="<<third.size()<<endl;
}
