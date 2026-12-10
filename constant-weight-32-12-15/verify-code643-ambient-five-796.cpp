#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using Word=std::uint32_t;
using Count=std::uint64_t;
constexpr int ORIGINAL=643;
#ifdef ALT
constexpr bool alternate=true;
#else
constexpr bool alternate=false;
#endif
struct Candidate{Word w;std::vector<int> b;};
std::vector<Word> seed;
std::vector<Candidate> ambient;
std::array<Count,8> histogram{};
std::uint64_t covered=0;
std::array<int,ORIGINAL> testOrder{};
bool conflict(Word a,Word b){
 if constexpr(alternate)return std::popcount(a^b)<12;
 return std::popcount(a&b)>=10;
}
void scan(Word x){
 covered++;
 std::array<int,8> list{};int k=0;
 for(int j:testOrder){
  if(x==seed[j])return;
  if(conflict(x,seed[j])){
   list[k++]=j;if(k==8)return;
  }
 }
 histogram[k]++;
 std::vector<int> b(list.begin(),list.begin()+k);std::sort(b.begin(),b.end());
 ambient.push_back({x,std::move(b)});
}
void tuples(unsigned first,unsigned need,Word x){
 if(!need){scan(x);return;}
 for(unsigned i=first;i+need<=32;i++)tuples(i+1,need-1,x|(Word(1)<<i));
}
void banks(){
 for(Word bank=0;bank<256;bank++){
  const unsigned k=15-std::popcount(bank);
  for(Word lo=(Word(1)<<k)-1;lo<(Word(1)<<24);){
   scan((bank<<24)|lo);
   const Word bit=lo&-lo,n=lo+bit;
   lo=n|((n^lo)>>(std::countr_zero(bit)+2));
  }
 }
}
struct Move{std::vector<Word> add;std::vector<int> drop;};
struct Stats{std::array<Count,7> counts{}; std::vector<Move> neutral;};
Stats exact(std::vector<Candidate> cand,unsigned budget,bool saveNeutral){
 if constexpr(alternate)
  std::sort(cand.begin(),cand.end(),[](const Candidate& a,const Candidate& b){
    if(a.b.size()!=b.b.size())return a.b.size()<b.b.size();return a.w>b.w;
  });
 Stats S;
 std::array<unsigned,ORIGINAL> occupancy{};std::vector<Word> chosen;
 auto walk=[&](auto&& walk,const std::vector<unsigned>& list,unsigned used)->void{
  for(unsigned i=0;i<list.size();i++){
   const auto& a=cand[list[i]];
   unsigned size=used;
   for(int t:a.b)if(!occupancy[t]++)size++;
   assert(size<=budget);
   chosen.push_back(a.w);const auto depth=chosen.size();S.counts[depth]++;
   if(depth>size){
    std::cerr<<"gain: ";
    for(const auto v:chosen)std::cerr<<std::hex<<v<<" ";
    std::cerr<<"drop indices ";
    for(int j=0;j<ORIGINAL;j++)if(occupancy[j])std::cerr<<std::dec<<j<<" ";
    std::cerr<<'\n';std::exit(2);
   }
   if(saveNeutral&&depth==budget){
    Move m{chosen,{}};for(int j=0;j<ORIGINAL;j++)if(occupancy[j])m.drop.push_back(j);
    assert(m.add.size()==m.drop.size());
    std::sort(m.add.begin(),m.add.end());S.neutral.push_back(std::move(m));
   }
   std::vector<unsigned> next;
   for(unsigned j=i+1;j<list.size();j++){
    const auto& b=cand[list[j]];
    if(conflict(a.w,b.w))continue;
    unsigned count=size;
    for(int t:b.b)if(!occupancy[t])count++;
    if(count<=budget)next.push_back(list[j]);
   }
   if(!next.empty())walk(walk,next,size);
   chosen.pop_back();for(int t:a.b)--occupancy[t];
  }
 };
 std::vector<unsigned> all(cand.size());std::iota(all.begin(),all.end(),0);
 walk(walk,all,0);
 return S;
}
std::vector<Candidate> withBudget(unsigned b){
 std::vector<Candidate> v;
 for(auto& a:ambient)if(a.b.size()<=b)v.push_back(a);
 return v;
}
std::vector<Word> apply(const Move& move){
 std::vector<Word> v=seed;
 for(unsigned i=0;i<move.drop.size();i++)v[move.drop[i]]=move.add[i];
 return v;
}
unsigned rank(const std::vector<Word>& word){
 std::array<Word,32> pivot{};unsigned r=0;
 for(Word x:word){x^=word[0];while(x){
   const unsigned k=alternate?std::countr_zero(x):31-std::countl_zero(x);
   if(pivot[k])x^=pivot[k];else{pivot[k]=x;r++;break;}
 }}
 return r;
}
std::vector<Candidate> fromNeighbor(const Move& m,const std::vector<Word>& v){
 std::vector<Candidate> list;std::set<Word> in(v.begin(),v.end());
 auto consider=[&](Word w,const std::vector<int>& oldB){
  if(in.count(w))return;
  std::vector<int> b;
  if constexpr(alternate){
   for(int j=0;j<ORIGINAL;j++)if(conflict(w,v[j])){b.push_back(j);if(b.size()>3)return;}
  }else{
   for(int j:oldB)if(!std::binary_search(m.drop.begin(),m.drop.end(),j))b.push_back(j);
   for(int j:m.drop)if(conflict(w,v[j]))b.push_back(j);
  }
  if(b.size()<=3)list.push_back({w,std::move(b)});
 };
 for(const auto& a:ambient)consider(a.w,a.b);
 for(int j:m.drop)consider(seed[j],{});
 return list;
}
template<class T>void print(const T& a){for(auto x:a)std::cout<<' '<<x;std::cout<<'\n';}
int main(int argc,char **argv){
 std::ifstream in(argc>1?argv[1]:"code643.txt");std::string line;
 while(in>>line){assert(line.size()==8);seed.push_back(std::stoul(line,nullptr,16));}
 assert(seed.size()==ORIGINAL&&rank(seed)==20);
 for(int i=0;i<ORIGINAL;i++){assert(std::popcount(seed[i])==15);for(int j=0;j<i;j++)assert(!conflict(seed[i],seed[j]));}
 std::iota(testOrder.begin(),testOrder.end(),0);
 if constexpr(alternate){std::uint32_t p=0x3cc30fe9;for(int i=ORIGINAL-1;i>0;i--){p^=p<<13;p^=p>>17;p^=p<<5;std::swap(testOrder[i],testOrder[p%(i+1)]);}banks();}
 else tuples(0,15,0);
 assert(covered==565722720);
 assert((histogram==std::array<Count,8>{0,7,200,1118,4680,12466,25121,44268}));
 std::cout<<covered<<" words; blocker counts 0..7"<<std::endl;print(histogram);
 const auto four=exact(withBudget(4),4,true);
 assert((four.counts==std::array<Count,7>{0,6005,30623,5969,96,0,0}));
 const auto five=exact(withBudget(5),5,false);
 assert((five.counts==std::array<Count,7>{0,18471,298875,207532,15496,130,0}));
 std::cout<<"original budget five feasible sets";print(five.counts);
 std::map<unsigned,unsigned> ranks;
 std::array<Count,7> total{};unsigned maxPool=0;
 for(const auto& m:four.neutral){
  const auto v=apply(m);ranks[rank(v)]++;
  for(int i=0;i<ORIGINAL;i++)for(int j=0;j<i;j++)assert(!conflict(v[i],v[j]));
  const auto pool=fromNeighbor(m,v);
  maxPool=std::max(maxPool,(unsigned)pool.size());
  const auto reach=exact(pool,3,false);
  for(int j=0;j<7;j++)total[j]+=reach.counts[j];
 }
 assert((ranks==std::map<unsigned,unsigned>{{20,31},{21,45},{22,20}}));
 assert((total==std::array<Count,7>{0,113492,148324,6854,0,0,0}));
 assert(maxPool==1334);
 std::cout<<"four-for-four ranks";for(const auto& [r,c]:ranks)std::cout<<' '<<r<<':'<<c;std::cout<<'\n';
 std::cout<<"follow-on budget three feasible sets";print(total);
 std::cout<<"largest follow-on pool "<<maxPool<<'\n';
}
