#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using Word=std::uint32_t;
std::vector<Word> seed;
std::array<Word,32> pivot{};
struct Hit{Word w;std::vector<int> b;bool out;};
std::vector<Hit> cand;
using Row=std::array<unsigned,5>;
std::array<Row,2> census{};
std::uint64_t covered=0;
bool conflict(Word a,Word b){return std::popcount(a&b)>=10;}
Word remainder(Word x){while(x){unsigned i=std::countr_zero(x);if(!pivot[i])break;x^=pivot[i];}return x;}
void examine(Word x){
 covered++;
 std::array<int,5> b{};int k=0;bool incumbent=false;
 for(int i=int(seed.size())-1;i>=0;i--){
  if(x==seed[i]){incumbent=true;break;}
  if(conflict(x,seed[i])){
   b[k++]=i;if(k==5)return;
  }
 }
 if(incumbent)return;
 const bool out=remainder(x^seed.back())!=0;
 census[out][k]++;
 cand.push_back({x,{b.begin(),b.begin()+k},out});
}
// Ascending coordinate tuples; each 15-subset has one strictly increasing tuple.
void generate(unsigned first,unsigned need,Word x){
 if(!need){examine(x);return;}
 for(unsigned i=first;i+need<=32;i++)generate(i+1,need-1,x|(Word(1)<<i));
}
std::array<std::array<unsigned,6>,2> sets{};
std::array<unsigned,643> blockers{};
std::vector<Word> chosen;
void exchanges(unsigned first,unsigned count,bool out){
 for(unsigned i=first;i<cand.size();i++){
  const auto &h=cand[i];bool valid=true;
  for(Word x:chosen)if(conflict(x,h.w)){valid=false;break;}
  if(!valid)continue;
  unsigned d=count;
  for(int j:h.b)if(!blockers[j]++)d++;
  if(d<=4){
   const unsigned depth=chosen.size()+1;assert(depth<=d);
   sets[out||h.out][depth]++;
   if(depth<5){
    chosen.push_back(h.w);
    exchanges(i+1,d,out||h.out);
    chosen.pop_back();
   }
  }
  for(int j:h.b)blockers[j]--;
 }
}
template<class A>void print(A a){for(auto x:a)std::cout<<' '<<x;std::cout<<'\n';}
int main(int argc,char **argv){
 std::ifstream in(argc>1?argv[1]:"code643.txt");std::string line;
 while(in>>line){assert(line.size()==8);seed.push_back(std::stoul(line,nullptr,16));}
 assert(seed.size()==643);
 unsigned rank=0;
 for(unsigned i=0;i<seed.size();i++){
  assert(std::popcount(seed[i])==15);
  for(unsigned j=0;j<i;j++)assert(!conflict(seed[i],seed[j]));
  Word x=remainder(seed[i]^seed.back());
  if(x){pivot[std::countr_zero(x)]=x;rank++;}
 }
 assert(rank==20);
 generate(0,15,0);
 assert(covered==565722720);
 assert((census[0]==Row{0,6,171,978,4065}&&census[1]==Row{0,1,29,140,615}));
 exchanges(0,0,false);
 assert((sets[0]==std::array<unsigned,6>{0,5220,22714,3327,31,0}&&sets[1]==std::array<unsigned,6>{0,785,7909,2642,65,0}));
 std::cout<<covered<<" words\n";
 print(census[0]);print(census[1]);print(sets[0]);print(sets[1]);
}
