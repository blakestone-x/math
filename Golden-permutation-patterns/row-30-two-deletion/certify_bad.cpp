// Exact first-layer counting and a certified external tail cap.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <set>
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
using W=std::vector<int>;
static const W parent={9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17};
static constexpr U bit(int at){return U{1}<<at;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static constexpr int m=29;
struct Result{int g,k;V upper,partial,tail;bool retired;};
struct Rec{
 int g;V parent;
 std::array<V,m+1> cap;
 V tail=0,partial=0;
};
static std::vector<Result> certify(const W& p,std::vector<Rec> run,V target,int maxK){
 const int m=p.size();
 std::vector<Result> result;
 if(run.empty())return result;
 std::vector<U> before(m); U seen=0;
 for(int x:p){before[x-1]=seen;seen|=bit(x-1);}
 auto retirement=[&](int k){
   for(auto i=run.begin();i!=run.end();){
      V u=i->parent+i->partial+i->tail;
      if(u<target || k==maxK){
        result.push_back({i->g,k,u,i->partial,i->tail,u<target});
        i=run.erase(i);
      }else ++i;
   }
 };
 retirement(-1);
 if(run.empty())return result;
 std::vector<U> ids{0};
 U kinds=1,count=1;
 for(int k=0;k<=maxK&&!run.empty();++k){
   const U width=k+1,begin=bit(k)-1;
   const U nextCount=V(count)*(m-k)/(k+1);
   const V entries=V(kinds)*width;
   if(entries>UINT32_MAX)throw std::range_error("entries");
   std::vector<U> tr(entries);
   std::vector<U> nextIds(nextCount);
   U nk=0,out=0;
   for(int v=k;v<m;++v){
     U cursor=0,end=bit(v),left=before[v];
     for(U s=begin;s<end;s=begin?next(s):end){
       U key=width*ids[cursor++]+std::popcount(s&left);
       if(!tr[key])tr[key]=++nk;
       nextIds[out++]=tr[key]-1;
     }
   }
   if(out!=nextCount)throw std::logic_error("old subset count");
   static constexpr U OLD=bit(31);
   for(auto&t:tr)if(t)t=OLD;
   if(run.size()>30)throw std::range_error("gap batch too large");
   std::array<U,30> gapBefore{};
   for(size_t r=0;r<run.size();r++){
     for(int j=0;j<run[r].g;j++)gapBefore[r]|=bit(p[j]-1);
   }
   U cursor=0,end=bit(m);
   for(U s=begin;s<end;s=begin?next(s):end){
     U base=width*ids[cursor++];
     for(size_t r=0;r<run.size();r++){
       U key=base+std::popcount(s&gapBefore[r]);
       if(tr[key]!=OLD)tr[key]|=bit(r);
     }
   }
   if(cursor!=count)throw std::logic_error("new subset count");
   std::array<V,30> gainedAll{};
   if(run.size()<=8){
     std::array<V,256> hist{};
     for(U t:tr)if(t!=OLD)++hist[t];
     for(size_t r=0;r<run.size();r++)
       for(U t=1;t<bit(run.size());t++)if(t&bit(r))gainedAll[r]+=hist[t];
   }else{
     std::array<U,32> planes{};
     for(U t:tr)if(t!=OLD){
       for(int j=0;t;j++){U old=planes[j];planes[j]^=t;t&=old;}
     }
     for(size_t r=0;r<run.size();r++)
       for(int j=0;j<32;j++)if(planes[j]&bit(r))gainedAll[r]+=V{1}<<j;
   }
   for(size_t r=0;r<run.size();r++){
     V gained=gainedAll[r];
     if(gained>run[r].cap[k])throw std::logic_error("inconsistent shadow bound");
     run[r].partial+=gained;
     run[r].tail-=run[r].cap[k];
   }
   retirement(k);
   kinds=nk;
   count=nextCount;
   ids.swap(nextIds);
 }
 return result;
}
static V literal(const W& p){
 int n=p.size(); std::set<W> seen;
 for(U s=1;s<bit(n);s++){
   W seq;
   for(int i=0;i<n;i++)if(s&bit(i))seq.push_back(p[i]);
   auto ordered=seq; std::sort(ordered.begin(),ordered.end());
   for(int& x:seq)x=std::lower_bound(ordered.begin(),ordered.end(),x)-ordered.begin();
   seen.insert(seq);
 }
 return seen.size();
}
static void audit(){
 int checked=0;
 for(int t=1;t<=6;t++){
   W p(t);std::iota(p.begin(),p.end(),1);
   do{
     std::vector<Rec> gaps(t+1);
     V s=literal(p),comb=1;
     for(int k=0;k<=t;k++){
       for(int g=0;g<=t;g++){
         gaps[g].parent=s;
         gaps[g].g=g;
         gaps[g].cap[k]=comb;
         gaps[g].tail+=comb;
       }
       comb=comb*(t-k)/(k+1);
     }
     for(auto outcome:certify(p,gaps,0,t)){
       if(outcome.g<0||outcome.g>t)throw std::logic_error("audit slot range");
       W q(t+1);
       for(int j=0;j<=t;j++)q.at(j)=j==outcome.g?t+1:p.at(j-(j>outcome.g));
       if(outcome.upper!=literal(q))throw std::logic_error("literal mismatch");
       checked++;
     }
   }while(std::next_permutation(p.begin(),p.end()));
 }
 std::cout<<"literal extension score comparisons "<<checked<<std::endl;
}
int main(int argc,char**argv){
 if(argc>1&&std::string(argv[1])=="audit"){audit();return 0;}
 const V target=argc>1?std::stoull(argv[1]):762762753;
 const int maxK=argc>2?std::stoi(argv[2]):12;
 if(maxK<0||maxK>14)return 2;
 std::array<std::vector<Rec>,m> rows;
 int c,g;
 while(std::cin>>c>>g){
   if(c<0||c>=m||g<0||g>m)return 2;
   Rec row;row.g=g;std::cin>>row.parent;
   for(auto&v:row.cap){if(!(std::cin>>v))return 2;row.tail+=v;}
   rows[c].push_back(row);
 }
 for(int c=0;c<m;c++){
   W p=parent;std::rotate(p.begin(),p.begin()+c,p.end());
   for(auto r:certify(p,rows[c],target,maxK))
     std::cout<<c<<" "<<r.g<<" "<<r.k<<" "<<r.upper<<" "<<r.partial<<" "<<r.tail<<" "<<r.retired<<std::endl;
 }
}
