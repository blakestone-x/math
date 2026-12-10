#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using W=std::uint32_t;
std::vector<W> core;
std::uint64_t n=0;
std::array<unsigned,5> hist{};
void leaf(W w){
 ++n;
 std::array<int,5> idx{};int j=0;
 for(int i=0;i<(int)core.size();++i){
  const int a=std::popcount(w&core[i]);
  if(a==15)return;
  if(a>=10){idx[j++]=i;if(j==5)return;}
 }
 ++hist[j];std::cout<<std::hex<<w<<std::dec;for(int i=0;i<j;++i)std::cout<<' '<<idx[i];std::cout<<'\n';
}
void choose(int begin,int left,W w){
 if(!left){leaf(w);return;}
 for(int k=begin;k<=32-left;++k)choose(k+1,left-1,w|(W(1)<<k));
}
int main(int argc,char**argv){
 assert(argc==2);std::ifstream in(argv[1]);for(std::string x;in>>x;)core.push_back(std::stoul(x,nullptr,16));
 assert(core.size()==614);
 for(unsigned i=0;i<core.size();i++){assert(std::popcount(core[i])==15);for(unsigned j=0;j<i;j++)assert(std::popcount(core[i]&core[j])<=9);}
 choose(0,15,0);assert(n==565722720);
 std::cerr<<"scanned "<<n<<" histogram";for(auto x:hist)std::cerr<<' '<<x;std::cerr<<'\n';
}
