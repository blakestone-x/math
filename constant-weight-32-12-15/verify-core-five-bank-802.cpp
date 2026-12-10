#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using W=std::uint32_t;std::vector<W> core;std::uint64_t visited=0;
bool conflict(W a,W b){return std::popcount(a^b)<12;}
std::array<unsigned,6> hist{};
void test(W x){
 visited++;
 std::array<int,6> blockers{};unsigned n=0;
 for(unsigned j=0;j<core.size();j++){
  if(x==core[j])return;
  if(conflict(x,core[j])){blockers[n++]=j;if(n==6)return;}
 }
 hist[n]++;
 std::cout<<std::hex<<x<<std::dec;for(unsigned t=0;t<n;t++)std::cout<<' '<<blockers[t];std::cout<<'\n';
}
int main(int argc,char **argv){
 assert(argc==2);
 std::ifstream in(argv[1]);std::string x;
 while(in>>x)core.push_back(std::stoul(x,nullptr,16));
 assert(core.size()==614);
 for(unsigned i=0;i<core.size();i++){assert(std::popcount(core[i])==15);for(unsigned j=0;j<i;j++)assert(!conflict(core[j],core[i]));}
 for(W b=0;b<256;b++){
  const unsigned k=15-std::popcount(b);
  for(W lo=(W(1)<<k)-1;lo<(W(1)<<24);){
   test((b<<24)|lo);const W bit=lo&-lo,n=lo+bit;
   lo=n|((n^lo)>>(std::countr_zero(bit)+2));
  }
 }
 assert(visited==565722720);
 std::cerr<<"scanned "<<visited<<" histogram";for(const auto z:hist)std::cerr<<' '<<z;std::cerr<<'\n';
}
