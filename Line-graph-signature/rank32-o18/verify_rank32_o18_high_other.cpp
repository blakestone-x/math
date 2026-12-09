#ifdef NDEBUG
#error "assertions required"
#endif
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <sstream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

int n,marks;
constexpr int goal=15;
struct Link {int a,b; B nodes;};
struct Forest {B used=0; array<B,goal> part{};int k=0;};
B adj[40];
vector<Link> links;
bool extend(const Forest& before,Forest& after,const Link& e) {
 if(before.used&e.nodes)return false;
 const B a=adj[e.a]&before.used,b=adj[e.b]&before.used;
 after.used=before.used|e.nodes;
 after.k=0;
 B merged=e.nodes;
 for(int k=0;k<before.k;k++) {
  B p=before.part[k],v=p&a,w=p&b;
  if(v&&w)return false;
  B z=v|w;
  if(z&(z-1))return false;
  if(z)merged|=p;
  else after.part[after.k++]=p;
 }
 after.part[after.k++]=merged;
 return true;
}
ofstream stream("endpoints.bin",ios::binary);
void audit(B left) {
 stream.write(reinterpret_cast<const char*>(&left),sizeof(left));
 assert(stream);
 int twiceEdges=0,components=0;
 assert(popcount(left)==2*goal);
 for(B m=left;m;)twiceEdges+=popcount(adj[take(m)]&left);
 while(left){
   ++components; B todo=bit(take(left));
   while(todo){B reach=adj[take(todo)]&left;todo|=reach;left^=reach;}
 }
 assert(twiceEdges==2*(2*goal-components));
}
uint64_t nodes=0;
B active=0;
const auto started=chrono::steady_clock::now();
void guard(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(37)){
  cerr<<"time bound; not a counterexample, mask "<<active<<"\n";exit(2);
 }
}
bool exact(int i,int k,const Forest& f) {
 if(++nodes>2000000){cerr<<"exact node cap; not a counterexample, mask "<<active<<"\n";exit(2);}
 if((nodes&8191)==0)guard();
 if(!k){audit(f.used);return true;}
 if(i+k>int(links.size()))return false;
 for(int j=i;j+k<=int(links.size());j++){
  Forest a;
  if(extend(f,a,links[j])&&exact(j+1,k-1,a))return true;
 }
 return false;
}
uint32_t rnd(uint32_t& s) {s^=s<<13;s^=s>>17;s^=s<<5;return s;}
uint64_t greedy=0,depth=0,fail=0;
bool cert(const vector<E>& K,B mask) {
 fill(adj,adj+n+marks,0);
 links.clear();
 auto add=[&](int a,int b) {adj[a]|=bit(b);adj[b]|=bit(a);links.push_back({a,b,bit(a)|bit(b)});};
 int t=n;
 for(int i=0;i<int(K.size());i++){
  auto [a,b]=K[i];
  if(mask&bit(i)){add(a,t);add(t++,b);}
  else add(a,b);
 }
 assert(t==n+marks&&t==40&&links.size()==49);
 int perm[50];
 iota(perm,perm+links.size(),0);
 stable_sort(perm,perm+links.size(),[](int a,int b){
  int da=popcount(adj[links[a].a])+popcount(adj[links[a].b]);
  int db=popcount(adj[links[b].a])+popcount(adj[links[b].b]);
  return da<db;
 });
 uint32_t r=0xf81af2b7;
 for(int attempt=0;attempt<10;attempt++) {
  Forest before;
  int k=0;
  for(int j=0;j<int(links.size());j++) {
   Forest after;
   if(!extend(before,after,links[perm[j]]))continue;
   before=after;
   if(++k==goal){
    audit(before.used);
    ++greedy;return true;
   }
  }
  for(int i=int(links.size())-1;i>0;i--)swap(perm[i],perm[rnd(r)%(i+1)]);
 }
 if(exact(0,goal,Forest{})){++depth;return true;}
 ++fail;return false;
}
B nextmask(B b) {
 B f=b&-b,r=b+f;
 return (((r^b)>>2)/f)|r;
}
bool bridgeless(const vector<E>& K){
 for(size_t excluded=0;excluded<K.size();++excluded){
   B reached=1,old=0;
   while(old!=reached){
     old=reached;
     for(size_t i=0;i<K.size();++i)if(i!=excluded){
       auto [a,b]=K[i]; B pair=bit(a)|bit(b);
       if(pair&reached)reached|=pair;
     }
   }
   if(popcount(reached)!=n)return false;
 }
 return true;
}

int main(int argc,char** argv){
 assert(argc==5);int expectedID=stoi(argv[4]);assert(451<=expectedID&&expectedID<=454);int first=stoi(argv[2]),stop=stoi(argv[3]);assert(0<=first&&first<stop&&stop<=1&&stop-first<=2);
 n=18;marks=22;
 ifstream input(argv[1]);assert(input);int index=0;string line;
 uint64_t total=0;
 ofstream seedlog("bridgeless-seeds.txt");
 while(getline(input,line)){
  istringstream row(line);string key;int id,girth;
  assert(row>>key>>id>>girth&&key=="SEED"&&id==expectedID&&girth==6);
  vector<E>K;
  for(int j=0;j<27;j++){
   string s;assert(row>>s);int z=s.find('-');assert(z>=1);
   int a=stoi(s.substr(0,z)),b=stoi(s.substr(z+1));assert(0<=a&&a<b&&b<n);
   K.emplace_back(a,b);
  }
  assert(!(row>>key)&&bridgeless(K));
  int u=index++;if(u<first||u>=stop)continue;
  for(auto [a,b]:K)seedlog<<a<<" "<<b<<" ";
  seedlog<<"\n";
  auto save=total;
  for(B m=bit(marks)-1;m<bit(K.size());m=nextmask(m)){
   active=m;if((total&127)==0)guard();
   assert(++total<=80730);
   if(!cert(K,m)){cout<<"FAIL "<<id<<" "<<m<<endl;return 1;}
  }
  assert(total-save==80730);
 }
 assert(index==1&&total==uint64_t(stop-first)*80730&&greedy+depth==total&&fail==0);
 cout<<"n="<<n<<" shard="<<first<<".."<<stop<<" bridgeless_seeds="<<stop-first<<" masks="<<total<<" greedy="<<greedy<<" audited_exact="<<depth<<" fail="<<fail<<" exact_nodes="<<nodes<<endl;
}
