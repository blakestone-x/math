#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using W=std::uint32_t;
using U=std::uint64_t;
using Mask=std::vector<int>;
using R=std::pair<int,U>;
bool conflict(W a,W b){return std::popcount(a^b)<12;}
U pack(const Mask&s){U k=0;for(int x:s)k=(k<<10)|(x+1);return k;}
Mask unpack(U k){Mask s;for(;k;k>>=10)s.push_back((k&1023)-1);std::reverse(s.begin(),s.end());return s;}
U mul(U a,U b){assert(a==0||b<=std::numeric_limits<U>::max()/a);return a*b;}
U add(U a,U b){assert(b<=std::numeric_limits<U>::max()-a);return a+b;}
R better(R a,R b){return a.first==b.first?R{a.first,add(a.second,b.second)}:(a.first>b.first?a:b);}
std::array<U,64> adj{};
std::unordered_map<U,R> memo{{0,{0,1}}};
std::array<int,64> color;
R base(U rem){
 auto it=memo.find(rem);if(it!=memo.end())return it->second;
 U comp=0,front=rem&-rem;
 do{U acc=0;comp|=front;for(U p=front;p;p&=p-1)acc|=adj[std::countr_zero(p)];front=acc&rem&~comp;}while(front);
 R ans;
 if(comp!=rem){
   R a=base(comp),b=base(rem^comp);ans={a.first+b.first,mul(a.second,b.second)};
 }else{
   int j=0,d=-1;for(U p=rem;p;p&=p-1){int i=std::countr_zero(p),di=std::popcount(adj[i]&rem);if(di>d){j=i;d=di;}}
   U rest=rem&~(U(1)<<j);R a=base(rest&~adj[j]),b=base(rest);++a.first;ans=better(a,b);
 }
 memo.emplace(rem,ans);return ans;
}
std::unordered_map<U,int> bipmemo;
int bip(U rem){
 auto it=bipmemo.find(rem);if(it!=bipmemo.end())return it->second;
 int card=0;std::array<int,64> mr;mr.fill(-1);
 auto aug=[&](auto&& self,int i,U& seen)->bool{
   U a=adj[i]&rem;
   while(a&~seen){U b=(a&~seen)&-(a&~seen);seen|=b;int j=std::countr_zero(b);
     if(mr[j]<0||self(self,mr[j],seen)){mr[j]=i;return true;}
   }return false;
 };
 for(U p=rem;p;p&=p-1){int i=std::countr_zero(p);if(color[i]==0){U seen=0;if(aug(aug,i,seen))++card;}}
 return bipmemo.emplace(rem,std::popcount(rem)-card).first->second;
}
int main(int argc,char** argv){
 assert(argc==3);
 std::vector<W> core,zero;std::unordered_map<U,std::vector<W>> bins;
 std::unordered_set<W> all;std::array<std::size_t,6> hist{};
 std::ifstream aa(argv[1]),bb(argv[2]);std::string s;
 while(aa>>s){W x=std::stoul(s,nullptr,16);assert(std::popcount(x)==15);for(W y:core)assert(!conflict(x,y));assert(all.insert(x).second);core.push_back(x);}
 assert(core.size()==614);
 while(std::getline(bb,s)){std::istringstream row(s);std::string h;assert(row>>h);W w=std::stoul(h,nullptr,16);assert(std::popcount(w)==15&&all.insert(w).second);
   Mask b,exact;for(int x;row>>x;)b.push_back(x);for(int i=0;i<614;++i)if(conflict(w,core[i]))exact.push_back(i);
   assert(b==exact&&b.size()<=5);++hist[b.size()];
   if(b.empty())zero.push_back(w);else bins[pack(b)].push_back(w);
 }
 assert(zero.size()==64);
 for(int i=0;i<64;i++)for(int j=0;j<64;j++)if(i!=j&&conflict(zero[i],zero[j]))adj[i]|=U(1)<<j;
 color.fill(-1);
 for(int i=0;i<64;i++)if(color[i]<0){std::vector<int> q{i};color[i]=0;for(unsigned h=0;h<q.size();h++){
   int l=q[h];for(U p=adj[l];p;p&=p-1){int j=std::countr_zero(p);if(color[j]<0){color[j]=1-color[l];q.push_back(j);}assert(color[l]!=color[j]);}
 }}
 R orig=base(~U(0));assert(orig.first==32&&orig.second==125568&&bip(~U(0))==32);
 // Index blockers of size j by all submasks of size < j.
 // If an extension adds a j-set to a d-set, they must intersect in
 // at least max(0,d+j-5) points. Posting lists implement this necessary test.
 std::array<std::unordered_set<U>,6> nodes;
 std::array<std::unordered_map<U,std::vector<Mask>>,5> post;
 nodes[0].insert(0);
 for(const auto&[k,v]:bins){
   const auto b=unpack(k);const int j=b.size();nodes[j].insert(k);
   if(j==5)continue;
   for(int t=0;t<(1<<j)-1;t++){Mask sub;for(int i=0;i<j;i++)if((t>>i)&1)sub.push_back(b[i]);post[j][pack(sub)].push_back(b);}
 }
 for(int d=1;d<5;d++){
  for(U k:nodes[d]){
   const auto a=unpack(k);
   for(int m=1;m<=4;m++){
    const int need=std::max(0,d+m-5);
    for(int t=0;t<(1<<d);t++)if(std::popcount((unsigned)t)==need){
     Mask sub;for(int i=0;i<d;i++)if((t>>i)&1)sub.push_back(a[i]);
     auto q=post[m].find(pack(sub));if(q==post[m].end())continue;
     for(const auto& b:q->second){
      int i=0,j=0,n=0;int dest[6];
      while(i<d||j<m){
       if(j==m||(i<d&&a[i]<b[j]))dest[n++]=a[i++];
       else if(i==d||b[j]<a[i])dest[n++]=b[j++];
       else {dest[n++]=a[i++];++j;}
       if(n>5)break;
      }
      if(n>d&&n<=5){U v=0;for(int h=0;h<n;h++)v=(v<<10)|(dest[h]+1);nodes[n].insert(v);}
     }
    }
   }
  }
 }
 std::cout<<"ambient histogram";for(auto n:hist)std::cout<<' '<<n;std::cout<<'\n';
 for(int d=0;d<=5;d++){
   U passed=0,tie=0,count=0;int peak=646-d,largest=0;
   for(U k:nodes[d]){
     const auto t=unpack(k);std::vector<W> ex;
     for(int z=1;z<(1<<d);z++){Mask b;for(int i=0;i<d;i++)if((z>>i)&1)b.push_back(t[i]);auto s=bins.find(pack(b));if(s!=bins.end())ex.insert(ex.end(),s->second.begin(),s->second.end());}
     if((int)ex.size()<d)continue;
     ++passed;largest=std::max(largest,(int)ex.size());
     std::vector<U> block;
     for(W w:ex){U b=0;for(int i=0;i<64;i++)if(conflict(w,zero[i]))b|=U(1)<<i;block.push_back(b);}
     std::vector<unsigned> chosen;
     auto visit=[&](auto&& self,unsigned i,U rem)->R{
       if(i==ex.size()){R r=base(rem);assert(r.first==bip(rem));return r;}
       R a=self(self,i+1,rem);
       for(unsigned j:chosen)if(conflict(ex[j],ex[i]))return a;
       chosen.push_back(i);R b=self(self,i+1,rem&~block[i]);chosen.pop_back();++b.first;
       return better(a,b);
     };
     R r=visit(visit,0,~U(0));const int size=614-d+r.first;peak=std::max(peak,size);
     if(size>=646){
       if(size==646){++tie;count=add(count,r.second);}
       else{std::cout<<"IMPROVEMENT "<<size<<" omissions";for(int i:t)std::cout<<' '<<i;std::cout<<std::endl;}
     }
   }
   std::cout<<"omissions "<<d<<" unions "<<nodes[d].size()<<" passed "<<passed<<" max-extra "<<largest<<" peak "<<peak<<" tying "<<tie<<" count "<<count<<std::endl;
   // If there were a first improvement it would satisfy the union condition at its minimum omission level.
   if(peak>=647)return 2;
 }
 std::cout<<"PASS\n";
}
