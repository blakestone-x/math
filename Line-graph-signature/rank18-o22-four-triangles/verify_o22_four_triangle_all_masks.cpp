#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <numeric>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=22,marks=6,m=3*n/2;



// Input has exactly 22,568 expanded types, 9 eligible links per type.
constexpr int TYPES=22568;
constexpr uint64_t maxMasks=uint64_t(TYPES)*84,exactBudget=2'000'000;
const auto startTime=chrono::steady_clock::now();
int seedId=-1;
bool firstUnion=false;
uint64_t unionAudits=0;
uint64_t greedySuccess=0,greedyTries=0,fallback=0,exactSuccess=0,exactNodes=0,greedySteps=0,audited=0;
uint64_t digest=0xcbf29ce484222325ULL;
void fold(uint64_t val){for(int i=0;i<8;i++){digest^=val&255;digest*=0x100000001b3ULL;val>>=8;}}
struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,8> part{};int k=0; };
vector<Link> L;
B adj[n+marks];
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

using W=uint64_t;
bool exact(int start,int need,const Forest& F,W previous,W& answer){
 if(exactNodes==exactBudget){cerr<<"exact-search node budget reached"<<endl;exit(2);}
 ++exactNodes;
 if(!need){answer=previous;return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(j+1,need-1,G,previous|bit(j),answer))return true;
 }
 return false;
}
void audit(const vector<E>& K,B mark,W chosen){
 assert(popcount(chosen)==8);
 array<B,n+marks> reconstructed{};
 auto join=[&](int a,int b){reconstructed[a]|=bit(b);reconstructed[b]|=bit(a);};
 for(int j=0;j<m;j++){
  auto [a,b]=K[j];
  if(mark&bit(j)){
   const int u=n+popcount(mark&(bit(j)-1));
   join(a,u);join(u,b);
  }else join(a,b);
 }
 B used=0;
 for(B a=chosen;a;){
  const auto l=L.at(take(a));
  assert(l.a!=l.b&&l.nodes==(bit(l.a)|bit(l.b)));
  assert(reconstructed[l.a]&bit(l.b));
  assert(!(used&l.nodes));used|=l.nodes;
 }
 assert(popcount(used)==16);
 int twiceEdges=0,components=0;
 for(B p=used;p;)twiceEdges+=popcount(reconstructed[take(p)]&used);
 B unseen=used;
 while(unseen){
  ++components;
  B to=bit(take(unseen));
  while(to){B reach=reconstructed[take(to)]&unseen;to|=reach;unseen^=reach;}
 }
 assert(twiceEdges==2*(16-components));

 if(firstUnion||audited%4093==0){
  vector<E> literal;
  int unit=n;
  for(int j=0;j<m;j++){
   auto [u,v]=K[j];
   if(mark&bit(j)){literal.emplace_back(u,unit);literal.emplace_back(v,unit++);}
   else literal.emplace_back(u,v);
  }
  assert(unit==n+marks&&int(literal.size())==m+marks);
  array<int,n+marks> parent{};
  iota(parent.begin(),parent.end(),0);
  const auto find=[&](int v){while(parent[v]!=v)v=parent[v];return v;};
  for(auto[u,v]:literal)if((used&bit(u))&&(used&bit(v))){
   const int x=find(u),y=find(v);assert(x!=y);parent[x]=y;
  }
  ++unionAudits;firstUnion=false;
 }
 fold(mark);fold(chosen);
 ++audited;
}
uint32_t rnd(uint32_t& s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
bool witness(const vector<E>& K,B mark){
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=n;
 for(int i=0;i<m;i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==n+marks&&L.size()==m+marks);
 int perm[40];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t salt=0xf81af2b7u^uint32_t(mark)^uint32_t(mark>>32)*0x9e3779b9u;
 if(!salt)salt=1;
 for(int r=0;r<16;r++){
  ++greedyTries;
  W chosen=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   ++greedySteps;
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;chosen|=bit(z);
   if(++h==8){
    ++greedySuccess;audit(K,mark,chosen);return true;
   }
  }
  for(int i=int(L.size())-1;i>0;i--)swap(perm[i],perm[rnd(salt)%(i+1)]);
  if(r%4<=1)directFirst();
 }
 ++fallback;
 W chosen=0;
 if(!exact(0,8,Forest{},0,chosen))return false;
 ++exactSuccess;audit(K,mark,chosen);return true;
}


int main(int argc,char**argv){
 assert(argc==2);
 ifstream in(argv[1]);assert(in);
 uint64_t visited=0,sampleComb=0;
 int id=0;
 for(string line;getline(in,line);){
  if(line.rfind("type ",0)!=0)continue;
  istringstream row(line);
  string w;int sid=-1,core=-1;B C=0,allowed=0;
  row>>w>>sid;assert(w=="type"&&sid==id&&id<TYPES);
  row>>w>>core;assert(w=="core"&&0<=core&&core<509);
  row>>w>>C;assert(w=="centers"&&C<bit(14)&&popcount(C)==4);
  row>>w>>allowed;assert(w=="eligible"&&allowed<bit(m)&&popcount(allowed)==9);
  row>>w;assert(row&&w==":");
  vector<E>K;
  array<B,n> g{};
  for(string e;row>>e;){
   const auto q=e.find('-');assert(q!=string::npos);
   int u=stoi(e.substr(0,q)),v=stoi(e.substr(q+1));
   assert(0<=u&&u<v&&v<n&&!(g[u]&bit(v)));
   K.emplace_back(u,v);g[u]|=bit(v);g[v]|=bit(u);
  }
  assert(K.size()==m&&is_sorted(K.begin(),K.end()));
  for(B a:g)assert(popcount(a)==3);
  B vertices=0,centers=0;int triangles=0;
  for(int a=0;a<n;a++)for(B z=g[a]&~(bit(a+1)-1);z;){
   int b=take(z);
   for(B q=g[a]&g[b]&~(bit(b+1)-1);q;){
    int c=take(q); B x=bit(a)|bit(b)|bit(c);
    assert(!(vertices&x));vertices|=x;centers|=bit(a);++triangles;
   }
  }
  assert(triangles==4&&popcount(vertices)==12&&centers==C);
  B allowed2=0;
  for(int i=0;i<m;i++){
   const auto [u,v]=K[i];
   const B e=bit(u)|bit(v);
   if(!(vertices&e))allowed2|=bit(i);
  }
  assert(allowed2==allowed);
  array<int,9> positions{};int j=0;
  for(B a=allowed;a;)positions[j++]=take(a);
  assert(j==9);
  const auto before=audited;
  const bool sample=id%257==0;
  vector<B> sampleMarks;
  fold(id);firstUnion=true;seedId=id;
  for(B p=0;p<bit(9);p++)if(popcount(p)==marks){
   B mark=0;
   for(B q=p;q;){int k=take(q);mark|=bit(positions[k]);}
   assert(!(mark&~allowed)&&popcount(mark)==marks&&visited<maxMasks);
   if((visited++&65535)==0&&chrono::steady_clock::now()-startTime>=chrono::seconds(20)){
    cerr<<"wall cap; incomplete"<<endl;return 2;
   }
   if(sample)sampleMarks.push_back(mark);
   if(!witness(K,mark)){
    cerr<<"NO8 type "<<seedId<<" core "<<core<<" centers "<<C<<" mask "<<mark<<endl;
    return 1;
   }
  }
  assert(audited-before==84);
  if(sample){
   vector<B> independent;
   for(int i=0;i<9;i++)for(int j2=i+1;j2<9;j2++)for(int k=j2+1;k<9;k++)
    independent.push_back(allowed^(bit(positions[i])|bit(positions[j2])|bit(positions[k])));
   sort(independent.begin(),independent.end());
   assert(independent==sampleMarks);++sampleComb;
  }
  ++id;
 }
 assert(id==TYPES&&visited==maxMasks&&audited==maxMasks);
 assert(fallback==exactSuccess&&greedySuccess+exactSuccess==maxMasks&&sampleComb==88);
 assert(unionAudits==23026&&greedyTries==1900590&&greedySteps==45823951);
 assert(fallback==0&&exactNodes==0&&digest==0x915a591a4eb2c34aULL);
 cout<<"expansion types "<<id<<" raw six-mark masks "<<visited<<" audited eight-edge witnesses "<<audited
     <<" independent DSU checks "<<unionAudits<<" independent complement-mask audits "<<sampleComb<<'\n';
 cout<<"greedy trials "<<greedyTries<<" greedy steps "<<greedySteps<<" fallback "<<fallback<<" exact nodes "<<exactNodes
     <<" witness digest "<<hex<<digest<<dec<<'\n';
}
