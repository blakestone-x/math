#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using W=std::uint32_t;std::vector<W> core,valid;std::uint64_t visited=0;
bool conflict(W a,W b){return std::popcount(a&b)>=10;}
void test(W x){visited++;for(W c:core)if(conflict(x,c))return;valid.push_back(x);}
void recurse(unsigned lo,unsigned left,W x){
 if(!left){test(x);return;}
 for(unsigned i=lo;i+left<=32;i++)recurse(i+1,left-1,x|(W(1)<<i));
}
int main(int argc,char **argv){
 assert(argc==2);
 std::ifstream in(argv[1]);std::string x;
 while(in>>x)core.push_back(std::stoul(x,nullptr,16));
 assert(core.size()==614);
 for(unsigned i=0;i<core.size();i++){assert(std::popcount(core[i])==15);for(unsigned j=0;j<i;j++)assert(!conflict(core[j],core[i]));}
 recurse(0,15,0);assert(visited==565722720);
 std::cout<<"scanned "<<visited<<" candidates "<<valid.size()<<'\n';
 for(W w:valid)std::cout<<std::hex<<w<<'\n';
}
