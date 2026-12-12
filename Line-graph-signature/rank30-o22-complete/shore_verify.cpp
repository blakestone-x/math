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
using namespace std;
using U=uint32_t;
constexpr int n=22,M=33;
constexpr U bit(int v){return U(1)<<v;}
constexpr U full=bit(n)-1;
int take(U& x){auto y=countr_zero(x);x&=x-1;return y;}
struct G{array<pair<int,int>,M> es;array<U,n> N={};};
vector<G> load(string name){
 ifstream in(name);assert(in);vector<G> gs;
 for(string line;getline(in,line);)if(line.starts_with("seed ")){
  istringstream f(line);string t;int id,g,c;G a;
  assert(f>>t>>id>>t>>g>>t>>c>>t&&id==int(gs.size())&&g==6&&c==4&&t==":");
  for(auto &[x,y]:a.es){
   assert(f>>t);auto sep=t.find('-');assert(sep!=string::npos);
   x=stoi(t.substr(0,sep));y=stoi(t.substr(sep+1));
   assert(x>=0&&x<y&&y<n&&!(a.N[x]&bit(y)));a.N[x]|=bit(y);a.N[y]|=bit(x);
  }
  assert(!(f>>t)&&is_sorted(a.es.begin(),a.es.end()));
  for(auto q:a.N)assert(popcount(q)==3);
  gs.push_back(a);
 }
 assert(gs.size()==385);return gs;
}
U reach(const G&g,U s){
 U r=s&-s,t=r;
 while(t){int i=take(t);U z=g.N[i]&s&~r;r|=z;t|=z;}
 return r;
}
struct Row{int root=-1,owner=-1;uint64_t chosen=0;};
bool projectedForest(const G&g,U A,int root,int p,U S){
 array<int,23> dad; iota(dad.begin(),dad.end(),0);
 auto find=[&](int x){while(dad[x]!=x)x=dad[x];return x;};
 auto join=[&](int a,int b){a=find(a);b=find(b);if(a==b)return false;dad[a]=b;return true;};
 if(p>=0)S|=bit(p);
 for(auto[a,b]:g.es){
  if((S&bit(a))&&(S&bit(b))&&!join(a,b))return false;
 }
 for(U q=S;q;){
  int w=take(q);int k=popcount(g.N[w]&(p>=0?A:A&~bit(root)));
  for(int j=0;j<k;j++)if(!join(w,n))return false;
 }
 return true;
}
Row build(const G&g,U A,int v){
 vector<int> e;
 for(int i=0;i<M;i++){auto [a,b]=g.es[i];if(!(A&(bit(a)|bit(b))))e.push_back(i);}
 Row res;
 auto dfs=[&](auto&&self,int j,int need,U chosen,uint64_t em,int r,int p)->bool {
  if(!need){
   if(!projectedForest(g,A,r,p,chosen))return false;
   res={r,p,em};return true;
  }
  for(;j+need<=int(e.size());j++){
   auto[a,b]=g.es[e[j]];U pair=bit(a)|bit(b);
   if(!(chosen&pair)&&self(self,j+1,need-1,chosen|pair,em|(uint64_t(1)<<e[j]),r,p))return true;
  }
  return false;
 };
 for(int p=0;p<n;p++)if(!(A&bit(p))&&popcount(g.N[p]&A)==1){
  if(dfs(dfs,0,14-v,bit(p),0,countr_zero(g.N[p]&A),p))return res;
 }
 for(U r=A;r;){
  int a=take(r);
  if(dfs(dfs,0,15-v,0,0,a,-1))return res;
 }
 return res;
}
// Audit the actual endpoint-induced graph with all inside links marked, no
// outside marks, and a literal BFS spanning tree on the chosen side.
bool verify(const G&g,U A,int v,Row row){
 const auto [root,p,Mx]=row;
 if(root<0||!(A&bit(root))||p>=n)return false;
 if(p>=0&&((A&bit(p))||((g.N[p]&A)^bit(root))))return false;
 if(popcount(Mx)!=(p>=0?14-v:15-v))return false;
 array<uint64_t,n+M> N{};
 uint64_t selected=0;
 auto add=[&](int a,int b){N[a]|=uint64_t(1)<<b;N[b]|=uint64_t(1)<<a;};
 for(int i=0;i<M;i++){
  auto [a,b]=g.es[i];
  U e=bit(a)|bit(b);
  if((e&A)==e){add(a,n+i);add(n+i,b);}
  else add(a,b);
 }
 U T=bit(root), todo=T;
 while(todo){
  int a=take(todo);
  for(U q=g.N[a]&A&~T;q;){
   int b=take(q);T|=bit(b);todo|=bit(b);
   int j=lower_bound(g.es.begin(),g.es.end(),minmax(a,b),[](auto e,auto f){return e<pair<int,int>{f.first,f.second};})-g.es.begin();
   assert(j<M&&g.es[j]==make_pair(min(a,b),max(a,b)));
   selected|=(uint64_t(1)<<b)|(uint64_t(1)<<(n+j));
  }
 }
 if(T!=A)return false;
 if(p>=0)selected|=bit(root)|bit(p);
 for(int i=0;i<M;i++)if(Mx>>i&1){
  auto[a,b]=g.es[i];U pair=bit(a)|bit(b);
  if(A&pair||selected&pair)return false;
  selected|=pair;
 }
 if(popcount(selected)!=28)return false;
 int sum=0,c=0;
 for(uint64_t q=selected;q;q&=q-1)sum+=popcount(N[countr_zero(q)]&selected);
 for(uint64_t rem=selected;rem;){
  c++;uint64_t task=rem&-rem;rem^=task;
  while(task){int x=countr_zero(task);task&=task-1;auto t=N[x]&rem;task|=t;rem^=t;}
 }
 return sum==2*(28-c);
}
int main(int argc,char**argv){
 assert(argc==2);auto gs=load(argv[1]);int counts[13]={},both[13]={},failed=0;
 vector<uint8_t> delta(size_t(full)+1);
 for(int id=0;id<int(gs.size());id++){
  const auto&g=gs[id];bool used[13]={};
  for(U A=1;A<full;A++){
   int x=countr_zero(A);delta[A]=delta[A&(A-1)]+3-2*popcount(g.N[x]&A);
   if(delta[A]!=5&&delta[A]!=6)continue;
   int v=popcount(A);
   if((v!=11&&v!=12)||delta[A]!=v-6||reach(g,A)!=A)continue;
   // Differential boundary check on every admitted row.
   int d=0;for(auto[a,b]:g.es)d+=bool(A&bit(a))!=bool(A&bit(b));
   assert(d==delta[A]&&reach(g,full^A)==(full^A));
   counts[v]++;used[v]=true;
   auto row=build(g,A,v);
   if(row.root<0){cerr<<"unproved "<<id<<" "<<A<<" "<<v<<endl;failed++;continue;}
   assert(verify(g,A,v,row));
   cout<<id<<" "<<A<<" "<<v<<" "<<row.root<<" "<<row.owner<<" "<<row.chosen<<"\n";
  }
  for(int v:{11,12})both[v]+=used[v];
 }
 cout<<"count "<<counts[11]<<" "<<counts[12]<<" used-seeds "<<both[11]<<" "<<both[12]<<" failures "<<failed<<"\n";
 return failed?1:0;
}
