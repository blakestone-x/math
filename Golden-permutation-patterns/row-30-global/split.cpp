// Parent-cut exact extension counters, optimized for singleton core patterns.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <set>
#if defined(__BMI2__)
#include <immintrin.h>
#endif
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
static int select(U mask,int rank){
#if defined(__BMI2__)
 return std::countr_zero(_pdep_u32(bit(rank),mask));
#else
 while(rank--) mask&=mask-1;
 return std::countr_zero(mask);
#endif
}
struct Rec{int g;V parentScore;std::array<V,M+1> cap;V tail=0,part=0;U prefix=0;};
struct Record{int g,k;V upper,part,tail;bool exact;};
constexpr U OLD=bit(31);
static std::vector<Record> scan(const W&p,std::vector<Rec> active,V threshold,int maxK,int debug){
 const int m=p.size();
 std::vector<Record> result;
 if(active.empty())return result;
 std::vector<U> before(m),pos(m);
 U seen=0;
 for(int j=0;j<m;j++){int x=p[j]-1;before[x]=seen;seen|=bit(x);pos[x]=j;}
 int half=m/2;
 std::vector<U> low(bit(half)),high(bit(m-half));
 for(U i=1;i<low.size();i++)low[i]=low[i&(i-1)]|bit(pos[std::countr_zero(i)]);
 for(U i=1;i<high.size();i++)high[i]=high[i&(i-1)]|bit(pos[half+std::countr_zero(i)]);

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
   U unique=0,dup=0,activeBits=0;
   for(auto a:active)activeBits|=bit(a.g);
   std::array<std::int64_t,M+2> lossChanges{};
   std::array<U,32> planes{};
   {
     std::vector<B> freq(pcnt);
     for(U id:ids)if(freq[id]<2)freq[id]++;
     const U fbins=(pcnt+63)/64;
     std::vector<V> repeat(fbins);
     std::vector<U> prefix(fbins);
     for(U i=0;i<pcnt;i++)if(freq[i]==2)repeat[i>>6]|=V{1}<<(i&63);
     for(U i=0;i<fbins;i++){prefix[i]=dup;dup+=std::popcount(repeat[i]);}
     std::vector<B>().swap(freq);
     std::vector<U> support(V(dup)*w);
     U index=0;
     for(U s=start;s<stop;s=start?next(s):stop){
       U id=ids[index++],base=id*w;
       U posmask=low[s&(low.size()-1)]|high[s>>half];
       V old=present[base>>6]>>(base&63);
       if((base&63)+w>64)old|=present[(base>>6)+1]<<(64-(base&63));
       old&=bit(w)-1;
       V idMask=V{1}<<(id&63);
       if(!(repeat[id>>6]&idMask)){
         unique++;
         while(old){
           int r=std::countr_zero(old);
           int g1=r?select(posmask,r-1)+1:0;
           int g2=r==k?m:select(posmask,r);
           lossChanges[g1]++;
           lossChanges[g2+1]--;
           old&=old-1;
         }
       }else{
         const U ib=w*(prefix[id>>6]+std::popcount(repeat[id>>6]&(idMask-1)));
         int r=0,g1=0;
         while(posmask){
           int at=std::countr_zero(posmask);
           const U cover=activeBits&(bit(at+1)-bit(g1));
           if(cover&&!(old&bit(r)))support[ib+r]|=cover;
           r++;g1=at+1;posmask&=posmask-1;
         }
         const U cover=activeBits&(bit(m+1)-bit(g1));
         if(cover&&!(old&bit(r)))support[ib+r]|=cover;
       }
     }
     if(index!=masks)throw std::logic_error("subset enumeration");
     for(U t:support){
       for(int j=0;t;j++){U prior=planes[j];planes[j]^=t;t&=prior;}
     }
   }
   for(int g=1;g<=m;g++)lossChanges[g]+=lossChanges[g-1];
   for(auto&t:active){
     V plus=unique-lossChanges[t.g];
     for(int j=0;j<32;j++)if(planes[j]&bit(t.g))plus+=V{1}<<j;
     if(plus>t.cap[k])throw std::logic_error("invalid tail cap");
     t.part+=plus;t.tail-=t.cap[k];
   }
   if(debug){
     V up=0;int bg=-1;
     for(auto a:active){V v=a.parentScore+a.part+a.tail;if(v>up){up=v;bg=a.g;}}
     std::cerr<<"layer "<<k<<" ids "<<pcnt<<" unique "<<unique<<" duplicate "<<dup<<" candidates "<<active.size()<<" upper "<<up<<" gap "<<bg<<std::endl;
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
static V literal(const W& p){
 const int n=p.size();
 std::set<W> patterns;
 for(U s=1;s<bit(n);s++){
   W w;
   for(int i=0;i<n;i++)if(s&bit(i))w.push_back(p[i]);
   auto ordered=w;
   std::sort(ordered.begin(),ordered.end());
   for(int& x:w)x=std::lower_bound(ordered.begin(),ordered.end(),x)-ordered.begin();
   patterns.insert(w);
 }
 return patterns.size();
}
static void audit(){
 V compared=0;
 for(int n=1;n<=6;n++){
   W p(n);std::iota(p.begin(),p.end(),1);
   do{
     V old=literal(p);
     std::vector<Rec> candidates(n+1);
     for(int g=0;g<=n;g++){
       auto& a=candidates[g];a.g=g;a.parentScore=old;
       V ch=1;
       for(int k=0;k<=n;k++){a.cap[k]=ch;a.tail+=ch;ch=ch*(n-k)/(k+1);}
     }
     auto records=scan(p,candidates,0,n,0);
     if(records.size()!=candidates.size())throw std::logic_error("audit coverage");
     for(auto rec:records){
       if(rec.g<0||rec.g>n||!rec.exact||rec.k!=n)throw std::logic_error("audit record");
       W q(n+1);
       for(int j=0;j<=n;j++)q.at(j)=j==rec.g?n+1:p.at(j-(j>rec.g));
       if(rec.upper!=literal(q))throw std::logic_error("literal audit mismatch");
       compared++;
     }
   }while(std::next_permutation(p.begin(),p.end()));
 }
 std::cout<<"literal optimized extension comparisons "<<compared<<std::endl;
}
int main(int argc,char**argv){
 if(argc==2&&std::string(argv[1])=="audit"){audit();return 0;}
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
