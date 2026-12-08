// Full row-33 score at the single declared alternative orientation. Disk-stream the parent IDs,
// and snapshot one key bitset before adding the new maximum's keys in place.
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <filesystem>
#include <iostream>
#include <memory>
#include <stdexcept>
#include <vector>
using U=std::uint32_t;
using V=std::uint64_t;
constexpr int m=32;
constexpr V SCORE=3253746652;
constexpr int parent[m]={12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20};
constexpr U profile[m]={1,2,6,24,120,720,5040,40314,358599,3083439,18868450,70017136,169622989,302450260,429769835,508196433,511942833,445181845,336655883,222177948,128034733,64297865,28013479,10514146,3365546,906181,201376,35960,4960,496,32,1};
static constexpr V bit(int i){return V{1}<<i;}
static V next(V x){V b=x&-x,y=x+b;return y|(((y^x)>>2)>>std::countr_zero(b));}
static U choose(int n,int k){V z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
struct Close{void operator()(std::FILE* f)const noexcept{if(f)std::fclose(f);}};
using F=std::unique_ptr<std::FILE,Close>;
struct Slot {
 std::filesystem::path path;
 bool owned=false;
 F create(){
   if(owned||std::filesystem::exists(path))
       throw std::runtime_error("scratch filename in use");
   F f(std::fopen(path.string().c_str(),"w+b"));
   if(!f)throw std::runtime_error("cannot create scratch file");
   owned=true;return f;
 }
 void remove(){
   if(owned){std::filesystem::remove(path);owned=false;}
 }
 ~Slot(){if(owned){std::error_code ignored;std::filesystem::remove(path,ignored);}}
};
struct Reader {
 std::FILE* f;
 std::vector<U> block=std::vector<U>(1<<17);
 std::size_t k=0,n=0;
 void rewind(){
   if(std::fseek(f,0,SEEK_SET))throw std::runtime_error("ID-layer seek failed");
   k=n=0;
 }
 U read(){
   if(k==n){n=std::fread(block.data(),sizeof(U),block.size(),f);k=0;}
   if(!n)throw std::runtime_error("unexpected end of ID-layer file");
   return block[k++];
 }
};
struct Writer {
 std::FILE* f;
 std::vector<U> block=std::vector<U>(1<<17);
 std::size_t n=0;
 void flush(){
   if(n && std::fwrite(block.data(),sizeof(U),n,f)!=n)
       throw std::runtime_error("ID-layer write failed");
   n=0;
 }
 void write(U x){block[n++]=x;if(n==block.size())flush();}
};
int main(int argc,char**argv){
 if(argc!=2)return 2;
 constexpr int cut=20,gap=12,depth=32;
 std::filesystem::path work=argv[1];
 if(!std::filesystem::is_directory(work))return 2;
 Slot slots[2]={{work/"rows-a.bin"},{work/"rows-b.bin"}}, snap{work/"keys.bin"};
 int sidx=0;auto ids=slots[sidx].create();
 U zero=0;
 if(std::fwrite(&zero,sizeof(U),1,ids.get())!=1||std::fflush(ids.get()))return 2;
 V prefix=0,before[m]{},mask=0;
 for(int j=0;j<m;j++){int x=parent[(j+cut)%m]-1;before[x]=mask;mask|=bit(x);if(j<gap)prefix|=bit(x);}
 U kinds=1,total=1;
 V gainedAll=0,oldAll=0;
 std::vector<V> result, parentProfile;
 for(int k=0;k<=depth;k++){
   const U w=k+1,nmasks=k<m?choose(m,k+1):0;
   const V first=bit(k)-1;
   const V nkeys=V(kinds)*w,bins=(nkeys+63)/64;
   std::vector<V> old(bins);
   Reader src{ids.get()};
   for(int v=k;v<m;v++){
     src.rewind(); const V l=before[v],end=bit(v);
     for(V s=first;s<end;s=first?next(s):end){
       const V key=V(w)*src.read()+std::popcount(s&l);
       old[key>>6]|=V{1}<<(key&63);
     }
   }
   U oldCount=0;
   for(V x:old)oldCount+=std::popcount(x);
   if(k<m){oldAll+=oldCount;parentProfile.push_back(oldCount);}
   F saved;
   if(k<depth){
     saved=snap.create();
     if(std::fwrite(old.data(),sizeof(V),bins,saved.get())!=bins||std::fflush(saved.get()))
       throw std::runtime_error("key snapshot write failed");
   }
   V gained=0;
   U checked=0;
   src.rewind();
   for(V s=first;s<bit(m);s=first?next(s):bit(m)){
     const V key=V(w)*src.read()+std::popcount(s&prefix);
     V& x=old[key>>6];const V bit=V{1}<<(key&63);
     if(!(x&bit)){x|=bit;gained++;}
     checked++;
   }
   if(checked!=total)throw std::logic_error("masks check");
   gainedAll+=gained;result.push_back(oldCount+gained);
   std::cerr<<"old-cardinality "<<k<<" gained "<<gained<<" accumulated "<<oldAll+gainedAll<<std::endl;
   if(k==depth)break;
   if(std::fseek(saved.get(),0,SEEK_SET)||std::fread(old.data(),sizeof(V),bins,saved.get())!=bins)
      throw std::runtime_error("key snapshot read failed");
   saved.reset();snap.remove();
   // Store an exact rank checkpoint every four machine words.
   std::vector<U> rank((bins+3)/4);
   U nc=0;
   for(V j=0;j<bins;j++){if(j%4==0)rank[j/4]=nc;nc+=std::popcount(old[j]);}
   if(nc!=oldCount)throw std::logic_error("snapshot check");
   auto nid=slots[1-sidx].create(); Writer dst{nid.get()};
   U at=0;
   for(int v=k;v<m;v++){
      src.rewind();const V l=before[v],end=bit(v);
      for(V s=first;s<end;s=first?next(s):end){
        const V key=V(w)*src.read()+std::popcount(s&l), j=key>>6, group=j&~V{3};
        U id=rank[j/4];
        for(V w0=group;w0<j;w0++)id+=std::popcount(old[w0]);
        id+=std::popcount(old[j]&((V{1}<<(key&63))-1));
        dst.write(id);at++;
      }
   }
   if(at!=nmasks)throw std::logic_error("parent subsets check");
   dst.flush();
   if(std::fflush(nid.get()))throw std::runtime_error("ID-layer flush failed");
   ids.reset();slots[sidx].remove();
   ids=std::move(nid);sidx=1-sidx;kinds=nc;total=nmasks;
 }
 if(oldAll>SCORE)throw std::logic_error("parent score exceeds certified maximum");
 std::cout<<"cut="<<cut<<" gap="<<gap<<" exact=1 score="<<oldAll+gainedAll<<" |";
 for(V x:result)std::cout<<" "<<x;
 std::cout<<" | old="<<oldAll;
 for(V x:parentProfile)std::cout<<" "<<x;
 std::cout<<std::endl;
}
