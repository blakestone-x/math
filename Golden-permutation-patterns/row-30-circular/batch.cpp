// Parent-cut exact extension counters, using low-memory batches of gaps.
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
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
using W=std::vector<int>;
using B=std::uint8_t;
static constexpr int M=29;
static const W parent={9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17};
static constexpr U bit(int i){return U{1}<<i;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
struct Rec{int g;V parentScore;std::array<V,M+1> cap;V tail=0,part=0;U prefix=0;};
struct Record{int g,k;V upper,part,tail;bool exact;};
constexpr U OLD=bit(31);
static std::vector<Record> scan(const W&p,std::vector<Rec> active,V threshold,int maxK,int debug){
 const int m=p.size();
 std::vector<Record> result;
 if(active.empty())return result;
 std::vector<U> before(m);
 U seen=0;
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
   const U start=bit(k)-1,stop=bit(m),w=k+1;
   const U nmasks=V(masks)*(m-k)/(k+1);
   const V nkeys=V(pcnt)*w, bins=(nkeys+63)/64;
   if(nkeys>UINT32_MAX)throw std::range_error("too many keys");
   std::vector<V> present(bins);
   for(int v=k;v<m;v++){
     U cursor=0,l=before[v],end=bit(v);
     for(U s=start;s<end;s=start?next(s):end){
       U key=ids[cursor++]*w+std::popcount(s&l);
       present[key>>6]|=V{1}<<(key&63);
     }
   }
   for(size_t at=0;at<active.size();at+=8){
     std::unique_ptr<B[]> support(new B[nkeys]());
     const size_t batch=std::min(size_t{8},active.size()-at);
     std::vector<U> pre(batch);
     for(size_t r=0;r<batch;r++)pre[r]=active[at+r].prefix;
     U cursor=0;
     for(U s=start;s<stop;s=start?next(s):stop){
       const U base=ids[cursor++]*w;
       for(size_t r=0;r<batch;r++){
         const U key=base+std::popcount(s&pre[r]);
         if(!(present[key>>6]&(V{1}<<(key&63))))support[key]|=1u<<r;
       }
     }
     if(cursor!=masks)throw std::logic_error("subset enumeration");
     std::array<V,256> hist{};
     for(V i=0;i<nkeys;i++)++hist[support[i]];
     for(size_t r=0;r<batch;r++){
       auto&t=active[at+r];
       V count=0;
       for(U h=1;h<bit(batch);h++)if(h&bit(r))count+=hist[h];
       if(count>t.cap[k])throw std::logic_error("invalid tail cap");
       t.part+=count;t.tail-=t.cap[k];
     }
   }
   if(debug){
     V up=0;int bg=-1;
     for(auto a:active){V v=a.parentScore+a.part+a.tail;if(v>up){up=v;bg=a.g;}}
     std::cerr<<"layer "<<k<<" ids "<<pcnt<<" candidates "<<active.size()<<" upper "<<up<<" gap "<<bg<<std::endl;
   }
   settle(k);
   if(active.empty())break;
   std::vector<U> rank(bins);
   U nk=0;
   for(V i=0;i<bins;i++){rank[i]=nk;nk+=std::popcount(present[i]);}
   std::vector<U> nextIds(nmasks);
   U out=0;
   for(int v=k;v<m;v++){
     U cursor=0,l=before[v],end=bit(v);
     for(U s=start;s<end;s=start?next(s):end){
       U key=ids[cursor++]*w+std::popcount(s&l);
       V keep=(V{1}<<(key&63))-1;
       nextIds[out++]=rank[key>>6]+std::popcount(present[key>>6]&keep);
     }
   }
   if(out!=nmasks)throw std::logic_error("parent next enumeration");
   ids.swap(nextIds);pcnt=nk;masks=nmasks;
 }
 return result;
}
int main(int argc,char**argv){
 if(argc<4)return 2;
 int c=std::stoi(argv[1]), maxK=std::stoi(argv[3]); V threshold=std::stoull(argv[2]);
 if(c<0||c>=M||maxK<0||maxK>M)return 2;
 int cut,g;
 std::vector<Rec> active;
 while(std::cin>>cut>>g){
   if(cut<0||cut>=M||g<0||g>M)return 2;
   Rec row;row.g=g;std::cin>>row.parentScore;
   for(auto&x:row.cap){if(!(std::cin>>x))return 2;row.tail+=x;}
   if(c==cut)active.push_back(row);
 }
 W q=parent;std::rotate(q.begin(),q.begin()+c,q.end());
 auto result=scan(q,active,threshold,maxK,argc>=5);
 for(auto r:result)std::cout<<c<<" "<<r.g<<" "<<r.k<<" "<<r.upper<<" "<<r.part<<" "<<r.tail<<" "<<r.exact<<"\n";
}
