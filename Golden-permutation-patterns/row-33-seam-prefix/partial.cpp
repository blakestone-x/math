// Exact depth-11 prefix bounds for the declared twenty edge-0 seams only.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <new>
#include <numeric>
#include <stdexcept>
#include <set>
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
using W=std::vector<int>;
using B=std::uint8_t;
static constexpr int M=32;
static const W parent={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20};
static constexpr V bit(int i){return V{1}<<i;}
static V next(V x){V b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
struct Rec{int g;V parentScore;std::array<V,M+1> cap;V tail=0,part=0;V prefix=0;};
struct Record{int g,k;V upper,part,tail;bool exact;};
static std::vector<Record> scan(const W&p,std::vector<Rec> active,V threshold,int maxK,int debug){
 const int m=p.size();
 std::vector<Record> result;
 if(active.empty())return result;
 std::vector<V> before(m);
 V seen=0;
 for(int x:p){before[x-1]=seen;seen|=bit(x-1);}
 for(auto&r:active)for(int i=0;i<r.g;i++)r.prefix|=bit(p[i]-1);
 auto settle=[&](int k){
   for(auto a=active.begin();a!=active.end();){
     V up=a->parentScore+a->part+a->tail;
     if(up<threshold||k==maxK){
       result.push_back({a->g,k,up,a->part,a->tail,k==m});a=active.erase(a);
     }else ++a;
   }
 };
 settle(-1);
 std::vector<U> ids{0};
 U pcnt=1,masks=1;
 for(int k=0;k<=maxK&&!active.empty();k++){
   const V start=bit(k)-1,stop=bit(m);
   const U w=k+1;
   const U nmasks=V(masks)*(m-k)/(k+1);
   const V nkeys=V(pcnt)*w, bins=(nkeys+63)/64;
   if(nkeys>V{1}<<36)throw std::range_error("too many keys");
   std::vector<V> present(bins);
   for(int v=k;v<m;v++){
     U cursor=0;
     V l=before[v],end=bit(v);
     for(V s=start;s<end;s=start?next(s):end){
       V key=V(ids[cursor++])*w+std::popcount(s&l);
       present[key>>6]|=V{1}<<(key&63);
     }
   }
   for(auto& candidate:active){
     std::vector<V> realized(bins);
     U cursor=0;
     for(V s=start;s<stop;s=start?next(s):stop){
       const V key=V(ids[cursor++])*w+std::popcount(s&candidate.prefix);
       realized[key>>6]|=V{1}<<(key&63);
     }
     if(cursor!=masks)throw std::logic_error("subset enumeration");
     V count=0;
     for(V t=0;t<bins;t++)count+=std::popcount(realized[t]&~present[t]);
     if(count>candidate.cap[k])throw std::logic_error("invalid tail cap");
     candidate.part+=count;candidate.tail-=candidate.cap[k];
   }
   if(debug){
     V up=0;int bg=-1;
     for(auto a:active){V v=a.parentScore+a.part+a.tail;if(v>up){up=v;bg=a.g;}}
     std::cerr<<"layer "<<k<<" ids "<<pcnt<<" candidates "<<active.size()<<" upper "<<up<<" gap "<<bg<<std::endl;
   }
   settle(k);
   if(active.empty())break;
   std::vector<U> rank((bins+3)/4);
   U nk=0;
   for(V i=0;i<bins;i++){if(i%4==0)rank[i/4]=nk;nk+=std::popcount(present[i]);}
   std::vector<U> nextIds(nmasks);
   U out=0;
   for(int v=k;v<m;v++){
     U cursor=0;
     V l=before[v],end=bit(v);
     for(V s=start;s<end;s=start?next(s):end){
       V key=V(ids[cursor++])*w+std::popcount(s&l);
       V keep=(V{1}<<(key&63))-1;
       V j=key>>6;
       U id=rank[j/4];
       for(V h=j&~V{3};h<j;h++)id+=std::popcount(present[h]);
       nextIds[out++]=id+std::popcount(present[j]&keep);
     }
   }
   if(out!=nmasks)throw std::logic_error("parent next enumeration");
   ids.swap(nextIds);pcnt=nk;masks=nmasks;
 }
 return result;
}
int main(int argc,char**argv){
 if(argc!=4)return 2;
 int c=std::stoi(argv[1]), maxK=std::stoi(argv[3]); V threshold=std::stoull(argv[2]);
 static const std::set<int> cuts={3,4,5,6,7,9,10,14,15,17,18,19,21,22,23,24,25,26,27,28};
 std::set<std::pair<int,int>> allowed;
 for(auto cut:cuts)allowed.emplace(cut,32-cut);
 if(maxK!=11||threshold!=6617973188ULL||!cuts.count(c))return 2;
 std::set<std::pair<int,int>> read;
 int cut,g;
 std::vector<Rec> active;
 while(std::cin>>cut>>g){
   if(!allowed.count({cut,g})||!read.insert({cut,g}).second)return 2;
   Rec row;row.g=g;std::cin>>row.parentScore;
   for(auto&x:row.cap){if(!(std::cin>>x))return 2;row.tail+=x;}
   if(c==cut)active.push_back(row);
 }
 if(read!=allowed)return 2;
 W q=parent;std::rotate(q.begin(),q.begin()+c,q.end());
 auto result=scan(q,active,threshold,maxK,0);
 for(auto r:result)std::cout<<c<<" "<<r.g<<" "<<r.k<<" "<<r.upper<<" "<<r.part<<" "<<r.tail<<" "<<r.exact<<"\n";
}
