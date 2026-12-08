// A full literal-union audit. No matching search, cube generator, or combinadic pages.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
int main(int argc,char **argv){
 assert(argc==2); ifstream f(argv[1]); assert(f);
 constexpr unsigned L=16,H=17, lm=(1u<<L)-1, hm=(1u<<H)-1;
 const unsigned lim=13884156; const U full=(U(1)<<33)-1;
 array<vector<unsigned>,9> lo;vector<unsigned> rank(lm+1);
 for(unsigned l=0;l<=lm;l++){unsigned w=popcount(l);if(w<=8){rank[l]=lo[w].size();lo[w].push_back(l);}}
 vector<unsigned> base(hm+1); unsigned total=0;
 for(unsigned h=0;h<=hm;h++){base[h]=total;int k=8-popcount(h);if(k>=0)total+=lo[k].size();}
 assert(total==lim);vector<unsigned char> seen(total,0);
 string word,s;int id;assert(f>>word>>id&&word=="seed");for(int i=0;i<33;i++)assert(f>>s);
 unsigned cnt=0,rows=0;U volume=0;
 while(f>>word){
  U q,p,n,reported;assert(word=="cube"&&(f>>q>>p>>n>>reported));
  for(int i=0;i<9;i++)assert(f>>s);
  assert((q&~full)==0&&(p&n)==0&&!(p&~q)&&!(n&q)&&!(n&~full)&&popcount(q)==8);
  assert(!seen[base[q>>L]+rank[q&lm]]);
  unsigned pl=p&lm,ph=p>>L;unsigned freeL=lm&~(pl|(n&lm)),freeH=hm&~(ph|(n>>L));
  array<vector<unsigned>,9> compatible;
  for(unsigned x=freeL;;x=(x-1)&freeL){unsigned l=x|pl;int w=popcount(l);
   if(w<=8)compatible[w].push_back(rank[l]);if(!x)break;}
  unsigned cleared=0;
  for(unsigned x=freeH;;x=(x-1)&freeH){unsigned h=x|ph;int k=8-popcount(h);
   if(k>=0){unsigned start=base[h];volume+=compatible[k].size();
    for(unsigned j:compatible[k]){auto &b=seen[start+j];cleared+=!b;b=1;}}
   if(!x)break;}
  assert(cleared==reported);assert(seen[base[q>>L]+rank[q&lm]]);cnt+=cleared;rows++;
 }
 assert(f.eof()&&cnt==total);for(unsigned char v:seen)assert(v==1);
 cout<<"seed "<<id<<" cubes "<<rows<<" cube-mask memberships "<<volume<<" distinct literal masks "<<cnt<<"\n";
}
