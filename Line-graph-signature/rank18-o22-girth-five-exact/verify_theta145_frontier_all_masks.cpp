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


// Exhaust every six-link decoration on four fixed, independently generated seeds.
// The greedy builder and independently reconstructed induced-forest audit below
// are inherited from the earlier verified chunk checker; no transfers filter masks.
constexpr uint64_t expectPerSeed=1107568, maxMasks=4*expectPerSeed, exactBudget=2000000;
const auto startClock=chrono::steady_clock::now();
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
 uint64_t checked=0;int id=0;
 for(string line;getline(in,line);){
  if(line.rfind("seed ",0)!=0)continue;
  istringstream row(line);
  string word;int sid=-1,p=-1;int expect=-1;
  row>>word>>sid;assert(row&&word=="seed"&&sid==id&&id<4);
  row>>word>>p;assert(row&&word=="pentagons"&&p==1);
  row>>word>>expect;assert(row&&word=="masks"&&expect==642390);
  row>>word;assert(row&&word==":");
  vector<E>K;array<B,n>A{};
  for(string edge;row>>edge;){
   size_t q=edge.find('-');assert(q!=string::npos);
   int a=stoi(edge.substr(0,q)),b=stoi(edge.substr(q+1));
   assert(0<=a&&a<b&&b<n&&!(A[a]&bit(b)));
   A[a]|=bit(b);A[b]|=bit(a);
   K.emplace_back(a,b);
  }
  assert(K.size()==m&&is_sorted(K.begin(),K.end()));
  for(B a:A)assert(popcount(a)==3);
  fold(sid);
  const uint64_t a0=audited,f0=fallback,t0=greedyTries,s0=greedySteps,e0=exactNodes;
  uint64_t count=0;
  B mark=bit(marks)-1;
  while(mark<bit(m)){
   assert(popcount(mark)==marks&&checked<maxMasks);
   if((checked&65535)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(30)){
    cerr<<"wall cap reached; incomplete"<<endl;return 2;
   }
   ++count;++checked;
   if(!witness(K,mark)){cerr<<"NO8 seed "<<sid<<" mask "<<mark<<endl;return 1;}
   const B low=mark&(-mark),ripple=mark+low;
   mark=ripple|(((mark^ripple)>>2)/low); // next integer with the same popcount
  }
  assert(count==expectPerSeed&&audited-a0==count&&fallback==f0&&exactNodes==e0);
  constexpr array<uint64_t,4> tries{1110252,1110047,1109227,1110325};
  constexpr array<uint64_t,4> steps{27271787,27392371,26930832,27287802};
  constexpr array<uint64_t,4> hashes{0x71f261f3f9fb2449ULL,0xa27317096abe226dULL,
                                   0x459b38e62a1b195ULL,0x284ab10f61f3e8ddULL};
  assert(greedyTries-t0==tries.at(sid)&&greedySteps-s0==steps.at(sid)&&digest==hashes.at(sid));
  cout<<"seed "<<sid<<" checked "<<count<<" audited "<<audited-a0
      <<" fallback "<<fallback-f0<<" exact nodes "<<exactNodes-e0<<" trials "<<greedyTries-t0
      <<" steps "<<greedySteps-s0<<" digest "<<hex<<digest<<dec<<endl;
  ++id;
 }
 assert(id==4&&checked==maxMasks&&audited==maxMasks&&greedySuccess+exactSuccess==maxMasks&&fallback==exactSuccess);
 assert(fallback==0&&exactSuccess==0&&exactNodes==0&&greedyTries==4439851&&greedySteps==108882792);
 assert(digest==0x284ab10f61f3e8ddULL);
 cout<<"all six-mark subsets "<<checked<<" audited eight-edge acyclic matchings "<<audited
     <<" fallback "<<fallback<<" exact "<<exactSuccess<<" exact nodes "<<exactNodes
     <<" greedy trials "<<greedyTries<<" steps "<<greedySteps<<" digest "<<hex<<digest<<dec<<endl;
}
