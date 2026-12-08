// Exact new-pattern counts for one insertion at any row-30 old seam.
// Stream the exact ID layers through two anonymous temporary files.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <array>
#include <cstdio>
#include <memory>
#include <numeric>
#include <stdexcept>
#include <vector>
using U=std::uint32_t; using V=std::uint64_t;
static constexpr int m=30;
static constexpr V SCORE=781538861;
static constexpr int parent[m]={12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20};
static constexpr U profile[m]={1,2,6,24,120,720,5040,40290,349683,2598877,12244541,35177607,69333827,104171759,126801898,129133830,111951346,83403013,53631815,29789341,14256392,5845500,2035061,593732,142505,27405,4060,435,30,1};
static constexpr U bit(int i){return U{1}<<i;}
static U next(U x){U b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static U choose(int n,int k){V z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
struct Close{void operator()(std::FILE* f) const noexcept{std::fclose(f);}};
using Temp = std::unique_ptr<std::FILE,Close>;
static Temp temp(){
 auto p=std::tmpfile();
 if(!p)throw std::runtime_error("cannot create an ID-layer temporary file");
 return Temp(p);
}
struct Reader{
 std::FILE* f;
 std::array<U,1u<<17> buffer{};
 std::size_t pos=0,count=0;
 void rewind(){
   if(std::fseek(f,0,SEEK_SET))throw std::runtime_error("cannot rewind ID-layer file");
   pos=count=0;
 }
 U get(){
   if(pos==count){
     count=std::fread(buffer.data(),sizeof(U),buffer.size(),f);
     pos=0;
     if(count==0)throw std::runtime_error("unexpected end of ID-layer file");
   }
   return buffer[pos++];
 }
};
struct Writer{
 std::FILE* f;
 std::array<U,1u<<17> buffer{};
 std::size_t count=0;
 void flush(){
   if(std::fwrite(buffer.data(),sizeof(U),count,f)!=count)
      throw std::runtime_error("cannot write ID-layer file");
   count=0;
 }
 void put(U x){
   buffer[count++]=x;
   if(count==buffer.size())flush();
 }
};
int main(int argc,char**argv){
 if(argc<3||argc>4)return 2;
 int cut=std::stoi(argv[1]), gap=std::stoi(argv[2]), depth=argc==4?std::stoi(argv[3]):m;
 if(cut<0||cut>=m||gap<0||gap>m||depth<0||depth>m)return 2;
 U prefix=0,before[m]{},mask=0;
 for(int j=0;j<m;j++){int x=parent[(cut+j)%m]-1;before[x]=mask;mask|=bit(x);if(j<gap)prefix|=bit(x);}
 auto ids=temp();
 U initial=0;
 if(std::fwrite(&initial,sizeof(U),1,ids.get())!=1 || std::fflush(ids.get()))
   throw std::runtime_error("cannot initialize ID-layer file");
 U kinds=1,total=1;
 V gainedAll=0,oldAll=0;
 std::vector<V> result;
 for(int k=0;k<=depth;k++){
   const U w=k+1, first=bit(k)-1, nmasks=k<m?choose(m,k+1):0;
   const V nkeys=V(kinds)*w, bins=(nkeys+63)/64;
   if(nkeys>UINT32_MAX)throw std::range_error("too many keys");
   std::vector<V> old(bins);
   Reader source{ids.get()};
   for(int v=k;v<m;v++){
     source.rewind();
     U l=before[v],end=bit(v);
     for(U s=first;s<end;s=first?next(s):end){
       U key=w*source.get()+std::popcount(s&l);
       old[key>>6]|=V{1}<<(key&63);
     }
   }
   V gained=0,oldCount=0;
   {
     std::vector<V> recv(bins);
     U p=0;
     source.rewind();
     for(U s=first;s<bit(m);s=first?next(s):bit(m)){
       U key=w*source.get()+std::popcount(s&prefix);
       p++;
       recv[key>>6]|=V{1}<<(key&63);
     }
     if(p!=total)throw std::logic_error("new masks check");
     for(V j=0;j<bins;j++) {
       gained+=std::popcount(recv[j]&~old[j]);
       oldCount+=std::popcount(old[j]);
     }
   }
   if(cut==0&&k<m&&oldCount!=profile[k])throw std::logic_error("pinned parent profile mismatch");
   gainedAll+=gained;oldAll+=oldCount;
   result.push_back(oldCount+gained);
   std::cerr<<"old-cardinality "<<k<<" old "<<oldCount<<" gained "<<gained<<" cutoff "<<(oldAll+gainedAll)<<std::endl;
   if(k==depth)break;
   std::vector<U> rank(bins);
   auto nid=temp();
   Writer out{nid.get()};
   U nids=0,at=0;
   for(V j=0;j<bins;j++){rank[j]=nids;nids+=std::popcount(old[j]);}
   if(nids!=oldCount)throw std::logic_error("old pattern count mismatch");
   for(int v=k;v<m;v++){
     source.rewind();
     U l=before[v],end=bit(v);
     for(U s=first;s<end;s=first?next(s):end){
       U key=w*source.get()+std::popcount(s&l);
       out.put(rank[key>>6]+std::popcount(old[key>>6]&((V{1}<<(key&63))-1)));
       at++;
     }
   }
   if(at!=nmasks)throw std::logic_error("old masks check");
   out.flush();
   if(std::fflush(nid.get()))throw std::runtime_error("cannot flush ID-layer file");
   ids=std::move(nid);kinds=nids;total=nmasks;
 }
 if(cut==0&&depth==m&&oldAll!=SCORE)throw std::logic_error("pinned parent score mismatch");
 std::cout<<"cut="<<cut<<" gap="<<gap<<" exact="<<(depth==m)
          <<" lower="<<oldAll+gainedAll<<" |";
 for(V x:result)std::cout<<" "<<x;
 std::cout<<std::endl;
}
