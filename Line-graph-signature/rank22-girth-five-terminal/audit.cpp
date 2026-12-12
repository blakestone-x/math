#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <utility>
#include <vector>
using U=uint64_t;
using namespace std;
constexpr U b(int i){return U(1)<<i;}
pair<int,int> parseEdge(string s,int bound){
 auto k=s.find('-');assert(k!=string::npos&&k&&k+1<s.size());
 int j=stoi(s.substr(0,k)),l=stoi(s.substr(k+1));
 assert(0<=j&&j<bound&&0<=l&&l<bound&&j!=l);
 if(j>l)swap(j,l);
 return {j,l};
}
size_t binomial(int n,int k){
 assert(0<=k&&k<=n);size_t s=1;
 for(int i=1;i<=k;i++)s=s*(n+1-i)/i;
 return s;
}
int main(int argc,char**argv){
 assert(argc==6);
 const int order=stoi(argv[3]), id=stoi(argv[4]), prefix=stoi(argv[5]);
 assert((order==20&&id==0)||(order==22&&0<=id&&id<4));
 assert(0<=prefix&&prefix<8);
 const int m=3*order/2, w=21-order/2, N=order+w;
 const int F=m-3,K=w-popcount(unsigned(prefix));
 const int L=F/2,H=F-L;
 const unsigned lm=(1u<<L)-1,hm=(1u<<H)-1;
 const U var=b(F)-1,all=b(m)-1;
 vector<pair<int,int>> edges;
 string key;
 ifstream scope(argv[1]);assert(scope);
 for(string line;getline(scope,line);){
  istringstream row(line);int s;assert(row>>key>>s&&key=="seed");
  if(s!=id)continue;
  assert(edges.empty()&&row>>key&&key==":");
  for(string e;row>>e;)edges.push_back(parseEdge(e,order));
 }
 assert(int(edges.size())==m&&is_sorted(edges.begin(),edges.end())&&adjacent_find(edges.begin(),edges.end())==edges.end());
 ifstream f(argv[2]);assert(f);
 int O,S,P;assert(f>>key>>O>>S>>P&&key=="seed"&&O==order&&S==id&&P==prefix);
 for(auto e:edges){assert(f>>key&&parseEdge(key,order)==e);}
 array<vector<unsigned>,12> low;
 vector<unsigned> rank(lm+1);
 for(unsigned l=0;l<=lm;l++){
  int wt=popcount(l);
  if(wt<=K){rank[l]=low[wt].size();low[wt].push_back(l);}
 }
 vector<unsigned> base(hm+1);
 unsigned total=0;
 for(unsigned h=0;h<=hm;h++){
  base[h]=total;
  int k=K-popcount(h);if(k>=0)total+=low[k].size();
 }
 assert(total==binomial(F,K));
 vector<unsigned char> seen(total,0);
 unsigned visited=0,rows=0;
 U volume=0;
 while(f>>key){
  U mask,p,n,reported;
  assert(key=="cube"&&(f>>mask>>p>>n>>reported));
  assert(mask<=all&&int(mask>>F)==prefix&&popcount(mask)==w);
  assert(!(p&n)&&!(p&~mask)&&!(n&mask)&&n<=all&&reported>0);
  const U q=mask&var;
  assert(!seen[base[q>>L]+rank[q&lm]]);
  array<int,33> mid;
  mid.fill(-1);
  int next=order;
  for(int j=0;j<m;j++)if(mask&b(j))mid[j]=next++;
  assert(next==N);
  array<pair<int,int>,10> matches;
  U used=0;
  for(auto& e:matches){
   assert(f>>key);e=parseEdge(key,N);
   auto [a,z]=e;
   assert(!(used&(b(a)|b(z))));
   used|=b(a)|b(z);
  }
  assert(popcount(used)==20);
  array<U,32> adj{};
  auto add=[&](int a,int z){
   if((used&b(a))&&(used&b(z))){assert(!(adj[a]&b(z)));adj[a]|=b(z);adj[z]|=b(a);}
  };
  for(int j=0;j<m;j++){
   auto [a,z]=edges[j];
   if(mid[j]>=0&&(used&b(mid[j]))){assert(p&b(j));add(a,mid[j]);add(mid[j],z);}
   if(!(p&b(j)))add(a,z);
  }
  for(auto e:matches){
   auto [a,z]=e;assert(adj[a]&b(z));
   if(z<order){
    auto it=lower_bound(edges.begin(),edges.end(),e);
    assert(it!=edges.end()&&*it==e&&(n&b(it-edges.begin())));
   } else assert(a<order);
  }
  int components=0,degreeSum=0;
  for(int i=0;i<N;i++)degreeSum+=popcount(adj[i]);
  for(U unvisited=used;unvisited;){
   components++;
   U todo=unvisited&-unvisited;unvisited^=todo;
   while(todo){
    int t=countr_zero(todo);todo&=todo-1;
    U next=adj[t]&unvisited;todo|=next;unvisited^=next;
   }
  }
  assert(degreeSum==2*(20-components));
  // Independently enumerate all exact-weight cube members with the declared
  // prefix, without generator colex ranking, pages or word subtraction.
  const unsigned pl=p&lm,ph=(p&var)>>L;
  const unsigned freeL=lm&~(pl|(n&lm)),freeH=hm&~(ph|((n&var)>>L));
  array<vector<unsigned>,12> compatible;
  for(unsigned x=freeL;;x=(x-1)&freeL){
   unsigned l=x|pl;int wt=popcount(l);
   if(wt<=K)compatible[wt].push_back(rank[l]);
   if(!x)break;
  }
  unsigned added=0;
  for(unsigned x=freeH;;x=(x-1)&freeH){
   unsigned h=x|ph;int k=K-popcount(h);
   if(k>=0){
    unsigned start=base[h];volume+=compatible[k].size();
    for(unsigned j:compatible[k]){auto& mark=seen[start+j];added+=!mark;mark=1;}
   }
   if(!x)break;
  }
  assert(added==reported&&seen[base[q>>L]+rank[q&lm]]);
  visited+=added;++rows;
 }
 assert(f.eof()&&visited==total&&ranges::all_of(seen,[](unsigned char v){return v==1;}));
 cout<<"audit "<<order<<" "<<id<<" "<<prefix<<" covered="<<visited<<" cubes="<<rows<<" memberships="<<volume<<"\n";
}
