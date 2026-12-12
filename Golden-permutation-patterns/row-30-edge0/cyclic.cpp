// All-cut exact circular pattern counting. Singleton circular IDs contribute
// once at every cut; only repeated IDs need cut-mask unions.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <set>
using U=std::uint32_t;
using V=std::uint64_t;
using B=std::uint8_t;
using W=std::vector<int>;
static const W parent={9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17};
static constexpr U bit(int i){return U{1}<<i;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static U choose(int n,int k){V r=1;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
struct Out{std::vector<std::vector<U>> profile; std::vector<V> total;int depth;V remain;};
static Out scores(const W&q,V threshold,int maxK,int debug){
 const int n=q.size();
 int h=n/2;
 const U stop=bit(n);
 std::vector<U> pos(n),low(bit(h)),high(bit(n-h)),ids(n);
 std::vector<std::vector<U>> between(n,std::vector<U>(n)),arc(n,std::vector<U>(n));
 for(int j=0;j<n;j++)pos[q[j]-1]=j;
 for(U i=1;i<low.size();i++)low[i]=low[i&(i-1)]|bit(pos[std::countr_zero(i)]);
 for(U i=1;i<high.size();i++)high[i]=high[i&(i-1)]|bit(pos[h+std::countr_zero(i)]);
 for(int a=0;a<n;a++)for(int b=0;b<n;b++){
   for(int j=pos[a];j!=static_cast<int>(pos[b]);j=(j+1)%n)between[a][b]|=bit(q[j]-1);
   int j=a;
   do{j=(j+1)%n;arc[a][b]|=bit(j);}while(j!=b);
 }
 Out out{std::vector<std::vector<U>>(n,{1}),std::vector<V>(n,1),1,V(stop)-1-V(n)};
 U pcnt=1,masks=n;
 for(int k=2;k<=maxK;k++){
   const U w=k-1, nmasks=choose(n,k), first=bit(k-1)-1, start=bit(k)-1;
   U nc=0;
   {
     V nkeys=V(pcnt)*w,bins=(nkeys+63)/64;
     if(nkeys>UINT32_MAX)throw std::range_error("too many keys");
     std::vector<V> present(bins);
     for(int v=k-1;v<n;v++){
       U i=0,end=bit(v);
       for(U s=first;s<end;s=next(s)){
         U t=w*ids[i++]+std::popcount(s&between[std::countr_zero(s)][v])-1;
         present[t>>6]|=V{1}<<(t&63);
       }
     }
     std::vector<U> rank(bins);
     for(V b=0;b<bins;b++){rank[b]=nc;nc+=std::popcount(present[b]);}
     std::vector<U> nextIds(nmasks);
     U idx=0;
     for(int v=k-1;v<n;v++){
       U i=0,end=bit(v);
       for(U s=first;s<end;s=next(s)){
         U t=w*ids[i++]+std::popcount(s&between[std::countr_zero(s)][v])-1;
         V keep=(V{1}<<(t&63))-1;
         nextIds[idx++]=rank[t>>6]+std::popcount(present[t>>6]&keep);
       }
     }
     if(idx!=nmasks)throw std::logic_error("cardinality mismatch");
     ids.swap(nextIds);
   }
   U dup=0,unique=0;
   std::vector<V> repeat((nc+63)/64);
   std::vector<U> prefix(repeat.size());
   {
     std::vector<B> freq(nc);
     for(U id:ids)if(freq[id]<2)freq[id]++;
     for(U i=0;i<nc;i++)if(freq[i]==2)repeat[i>>6]|=V{1}<<(i&63);
     for(U i=0;i<repeat.size();i++){prefix[i]=dup;dup+=std::popcount(repeat[i]);}
     unique=nc-dup;
   }
   std::array<U,32> planes{};
   const U limit=U(100'000'000/k);
   for(U off=0;off<dup;off+=limit){
     const U to=std::min(dup,off+limit);
     std::vector<U> support(V(to-off)*k);
     U idx=0;
     for(U s=start;s<stop;s=next(s)){
       U id=ids[idx++];
       V b=V{1}<<(id&63),t=repeat[id>>6];
       if(!(t&b))continue;
       const U r=prefix[id>>6]+std::popcount(t&(b-1));
       if(r<off||r>=to)continue;
       U mask=low[s&(low.size()-1)]|high[s>>h],anchor=pos[std::countr_zero(s)];
       U left=mask&(bit(anchor)-1),tail=mask^left;
       U at=(r-off)*k;
       int prev=31-std::countl_zero(left?left:mask);
       while(tail){
         int x=std::countr_zero(tail);support[at++]|=arc[prev][x];prev=x;tail&=tail-1;
       }
       while(left){
         int x=std::countr_zero(left);support[at++]|=arc[prev][x];prev=x;left&=left-1;
       }
     }
     if(idx!=nmasks)throw std::logic_error("support subset count");
     for(U t:support)for(int j=0;t;j++){U before=planes[j];planes[j]^=t;t&=before;}
   }
   V best=0;
   for(int c=0;c<n;c++){
     U kcount=unique;
     for(int j=0;j<32;j++)if(planes[j]&bit(c))kcount+=bit(j);
     out.profile[c].push_back(kcount);
     out.total[c]+=kcount;
     best=std::max(best,out.total[c]);
   }
   out.depth=k;out.remain-=nmasks;
   if(debug)std::cerr<<"length "<<k<<" ids "<<nc<<" single "<<unique<<" duplicate "<<dup<<" max upper "<<(best+out.remain)<<std::endl;
   pcnt=nc;masks=nmasks;
   if(best+out.remain<threshold)break;
 }
 return out;
}
static W literal(const W&q){
 std::vector<std::set<W>> distinct(q.size()+1);
 for(U s=1;s<bit(q.size());s++){
   W w;
   for(size_t j=0;j<q.size();j++)if(s&bit(j))w.push_back(q[j]);
   auto ranks=w;std::sort(ranks.begin(),ranks.end());
   for(auto&x:w)x=std::lower_bound(ranks.begin(),ranks.end(),x)-ranks.begin();
   distinct[w.size()].insert(w);
 }
 W result;for(size_t j=1;j<=q.size();j++)result.push_back(distinct[j].size());
 return result;
}
int main(int argc,char**argv){
 if(argc>=2&&std::string(argv[1])=="audit"){
   U c=0;
   for(int n=1;n<=6;n++){
      W q(n);std::iota(q.begin(),q.end(),1);
      do{
        auto a=scores(q,0,n,0);
        W p=q;
        for(int j=0;j<n;j++){
          W k(a.profile[j].begin(),a.profile[j].end());
          if(literal(p)!=k)throw std::logic_error("literal disagreement");
          std::rotate(p.begin(),p.begin()+1,p.end());c++;
        }
      }while(std::next_permutation(q.begin(),q.end()));
   }
   std::cout<<"literal cyclic profile comparisons "<<c<<std::endl;
   return 0;
 }
 if(argc<4)return 2;
 int e=std::stoi(argv[1]);V t=std::stoull(argv[2]);int k=std::stoi(argv[3]);
 if(e<0||e>=29||k<1||k>30)return 2;
 W q=parent;q.insert(q.begin()+e,30);
 auto a=scores(q,t,k,argc>=5);
 for(size_t c=0;c<q.size();c++){
   std::cout<<c<<" "<<q[c]<<" "<<a.depth<<" "<<a.total[c]<<" "<<a.remain<<" "<<a.total[c]+a.remain<<" |";
   for(U p:a.profile[c])std::cout<<" "<<p;
   std::cout<<"\n";
 }
}
