#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <map>
#include <tuple>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr int N=22,M=33,K=6,SEEDS=57448,PILOT=24;
constexpr B vertices=bit(N)-1,links=bit(M)-1;
constexpr int fixedWeightMasks=54264;
constexpr uint64_t dpCap=4'000'000,transferMaskCap=50'000;
const auto start=chrono::steady_clock::now();
uint64_t calls=0,transferMasks=0;
array<array<int,K+1>,M+1> choose{};
array<B,M> conflict{};
array<bool,4096> hexRule{},hexOldExtend{};
unordered_map<B,uint64_t> memo;
using Graph=array<B,N>;
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(15)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
void addConflict(int a,int b){
 assert(0<=a&&a<M&&0<=b&&b<M&&a!=b);
 conflict[a]|=bit(b);conflict[b]|=bit(a);
}
uint64_t count(B q,int k){
 if(!k)return 1;
 if(popcount(q)<k)return 0;
 if(++calls>dpCap){cerr<<"exact counting cap; incomplete"<<endl;exit(2);}
 if(calls%8192==1)deadline();
 const B key=(q<<3)|k;
 if(auto i=memo.find(key);i!=memo.end())return i->second;
 int piv=-1,largest=0;
 for(B z=q;z;){
  int v=take(z),d=popcount(conflict[v]&q);
  if(d>largest){piv=v;largest=d;}
 }
 if(!largest)return choose[popcount(q)][k];
 q^=bit(piv);
 const uint64_t skip=count(q,k),keep=count(q&~conflict[piv],k-1);
 const uint64_t a=skip+keep;
 memo.emplace(key,a);
 return a;
}
void init(){
 choose[0][0]=1;
 for(int i=1;i<=M;i++){
  choose[i][0]=1;
  for(int j=1;j<=K;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 assert(choose[21][K]==fixedWeightMasks);
 for(int q:{3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577}){
  for(int a=0;a<6;a++)for(int d:{-1,1}){
   int L=0;
   for(int i=0;i<6;i++){
    int v=(a+d*i+6)%6;
    int e=d==1?v:(v+5)%6;
    if(q&1<<i)L|=1<<e;
    if(q&1<<(i+6))L|=1<<(v+6);
   }
   hexRule[L]=true;
  }
 }
 assert(std::count(hexRule.begin(),hexRule.end(),true)==171);
 for(int i=0;i<4096;i++){
  const int inside=i&63,spoke=i>>6;
  if(popcount(B(inside))>=4)continue;
  for(int ss=spoke;;ss=(ss-1)&spoke){
   if(hexRule[inside|(ss<<6)]){hexOldExtend[i]=true;break;}
   if(!ss)break;
  }
 }
}
vector<Ring> rings(const Graph& A,const array<array<int,N>,N>& I,int L){
 vector<Ring> out;
 array<int,N> P{};
 auto go=[&](auto&&self,int root,int u,int d,B seen)->void{
  if(d==L){
   if(!(A[u]&bit(root))||P[1]>=u)return;
   Ring r;
   r.chordless=true;
   B outside=0;
   for(int i=0;i<L;i++){
    int a=P[i],b=P[(i+1)%L],c=P[(i+L-1)%L];
    r.in.push_back(I[a][b]);
    B s=A[a]&~(bit(b)|bit(c));
    assert(popcount(s)==1);
    int v=countr_zero(s);
    if(s&seen)r.chordless=false;
    if(!(outside&s))outside|=s;
    r.out.push_back(I[a][v]);
   }
   if(r.chordless&&popcount(outside)==L){
    B left=vertices^seen,reach=bit(countr_zero(left)),q=reach;
    while(q){B n=A[take(q)]&left&~reach;reach|=n;q|=n;}
    r.clean=reach==left;
   }
   out.push_back(r);return;
  }
  for(B z=A[u]&~(seen|(bit(root)-1));z;){
   const int v=take(z);P[d]=v;self(self,root,v,d+1,seen|bit(v));
  }
 };
 for(int root=0;root<N;root++){P[0]=root;go(go,root,root,1,bit(root));}
 return out;
}

constexpr int n=N,m=M,marks=K;
constexpr uint64_t exactBudget=2'000'000,witnessMaskCap=50'000,rawAuditCap=8ULL*fixedWeightMasks;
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

 // Independent selected-graph audit on the first witness at each seed
 // and at dispersed fixed indices: rebuild a literal edge list, then
 // reject any repeated union in the induced graph on chosen endpoints.
 if(firstUnion||audited%4093==0){
  vector<E> literal;
  int unit=n;
  for(int j=0;j<m;j++){
   const auto [u,v]=K[j];
   if(mark&bit(j)){literal.emplace_back(u,unit);literal.emplace_back(v,unit++);}
   else literal.emplace_back(u,v);
  }
  assert(unit==n+marks&&int(literal.size())==m+marks);
  array<int,n+marks> parent{};
  iota(parent.begin(),parent.end(),0);
  auto find=[&](int v){while(parent[v]!=v)v=parent[v];return v;};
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


int hexDischarge(B marks,const vector<Ring>& H){
 bool pure=false;
 for(const auto& h:H)if(h.clean){
  int q=0;
  for(int i=0;i<6;i++){
   if(marks&bit(h.in[i]))q|=1<<i;
   if(marks&bit(h.out[i]))q|=1<<(i+6);
  }
  if(hexOldExtend[q])return 1;
  if(popcount(B(q&63))>=4)pure=true;
 }
 return pure?2:0;
}
struct Tot {uint64_t square=0,penta=0,admitted=0,oldHex=0,pureHex=0;};
void addTotals(Tot& a,const Tot& b){
 a.square+=b.square;a.penta+=b.penta;a.admitted+=b.admitted;
 a.oldHex+=b.oldHex;a.pureHex+=b.pureHex;
}

// Independent motif oracle: delete the least numbered edge of each
// cycle, then enumerate only length-(l-1) paths between its endpoints
// using edges of larger index. Restore the deleted closing edge.
vector<Ring> literalRings(const vector<E>& edges,int length){
 array<vector<pair<int,int>>,N> neighbors;
 for(int i=0;i<M;i++){
  auto [u,v]=edges[i];
  neighbors[u].push_back({v,i});
  neighbors[v].push_back({u,i});
 }
 vector<Ring> result;
 for(int first=0;first<M;first++){
  const auto [u,v]=edges[first];
  vector<int> path{u},pathEdges;
  auto go=[&](auto&&self,int cur,int remain)->void{
   if(!remain){
    if(cur!=v)return;
    Ring out;out.in=pathEdges;out.in.push_back(first);out.chordless=true;
    array<bool,N> external{};
    bool distinct=true;
    for(int p=0;p<length;p++){
     const int x=path[p],a=path[(p+1)%length],b=path[(p+length-1)%length];
     for(auto[y,id]:neighbors[x])if(y!=a&&y!=b){
      out.out.push_back(id);
      if(find(path.begin(),path.end(),y)!=path.end())out.chordless=false;
      if(external[y])distinct=false;
      external[y]=true;
     }
    }
    assert(out.in.size()==size_t(length)&&out.out.size()==size_t(length));
    if(out.chordless&&distinct){
     array<bool,N> seen{};
     for(int x:path)seen[x]=true;
     int root=0;while(seen[root])++root;
     vector<int> queue{root};seen[root]=true;
     for(size_t i=0;i<queue.size();i++)for(auto[y,j]:neighbors[queue[i]])if(!seen[y]){
      seen[y]=true;queue.push_back(y);
     }
     out.clean=int(queue.size())==N-length;
    }
    result.push_back(out);return;
   }
   if(cur==v)return;
   for(auto[next,id]:neighbors[cur])if(id>first&&find(path.begin(),path.end(),next)==path.end()){
    path.push_back(next);pathEdges.push_back(id);
    self(self,next,remain-1);path.pop_back();pathEdges.pop_back();
   }
  };
  go(go,u,length-1);
 }
 return result;
}
void compareRings(const vector<Ring>& a,const vector<Ring>& b){
 auto signatures=[](const vector<Ring>& V){
  vector<tuple<B,B,bool,bool>> r;
  for(const auto& c:V){
   B inside=0,outside=0;for(int x:c.in)inside|=bit(x);for(int x:c.out)outside|=bit(x);
   r.emplace_back(inside,outside,c.chordless,c.clean);
  }
  sort(r.begin(),r.end());
  return r;
 };
 assert(signatures(a)==signatures(b));
}
B edgeset(const vector<int>& E0){B b=0;for(int e:E0)b|=bit(e);return b;}
uint64_t literalAudits=0;
bool conflictAccepts(B mark,B allowed,const array<B,M>& graph){
 if(mark&~allowed)return false;
 for(B x=mark;x;)if(graph[take(x)]&mark)return false;
 return true;
}
Tot literalMaskAudit(B available,B allowed,const array<B,M>& squareConflict,
                     const vector<Ring>& S,const vector<Ring>& P,const vector<Ring>& H){

 vector<B> squareInside,squarePairs,pentaInside,pentaPairs;
 for(const auto& q:S){
  assert(q.clean);
  squareInside.push_back(edgeset(q.in));
  squarePairs.push_back(bit(q.out[0])|bit(q.out[2]));
  squarePairs.push_back(bit(q.out[1])|bit(q.out[3]));
 }
 for(const auto& q:P)if(q.clean){
  pentaInside.push_back(edgeset(q.in));
  for(int i=0;i<5;i++)for(int j:{0,1,3})pentaPairs.push_back(bit(q.in[i])|bit(q.out[(i+j)%5]));
 }
 vector<int> rules;
 for(int q=0;q<4096;q++)if(hexRule[q])rules.push_back(q);
 assert(rules.size()==171);
 Tot R;

 vector<int> positions;for(B t=available;t;)positions.push_back(take(t));
 assert(positions.size()==21);
 B bits=63;
 while(bits<bit(21)){
  B mark=0;for(B a=bits;a;)mark|=bit(positions[take(a)]);

  if(++literalAudits>rawAuditCap){cerr<<"literal audit cap; incomplete"<<endl;exit(2);}
  if(literalAudits%65536==1)deadline();
  bool valid=true;
  for(B b:squareInside)if(mark&b){valid=false;break;}
  if(valid)for(B b:squarePairs)if((mark&b)==b){valid=false;break;}
  assert(valid==conflictAccepts(mark,allowed,squareConflict));
  if(valid){
   ++R.square;
   for(B b:pentaInside)if(popcount(mark&b)>1){valid=false;break;}
   if(valid)for(B b:pentaPairs)if((mark&b)==b){valid=false;break;}
   assert(valid==conflictAccepts(mark,allowed,conflict));
   if(valid){
    ++R.penta;
    bool old=false,pure=false;
    for(const auto& h:H)if(h.clean){
     int q=0;
     for(int i=0;i<6;i++){
      if(mark&bit(h.in[i]))q|=1<<i;
      if(mark&bit(h.out[i]))q|=1<<(i+6);
     }
     if(popcount(B(q&63))>=4)pure=true;
     // Direct subset membership instead of the accelerated 4096-entry table.
     for(int rule:rules)if((q&63)==(rule&63)&&(q&rule)==rule){old=true;break;}
     if(old)break;
    }
    const int b=old?1:(pure?2:0);
    assert(b==hexDischarge(mark,H));
    if(old)++R.oldHex;else if(pure)++R.pureHex;else ++R.admitted;
   }
  }
  const B low=bits&(-bits),ripple=bits+low;
  bits=ripple|(((bits^ripple)>>2)/low);
 }
 return R;
}


void reconcile(const Tot&a,const Tot&b){
 assert(a.square==b.square&&a.penta==b.penta&&a.oldHex==b.oldHex&&a.pureHex==b.pureHex&&a.admitted==b.admitted);
}
int main(int argc,char**argv){
 assert(argc>=3&&argc<=4);
 const string mode=argv[1];
 const bool countOnly=mode=="--count";
 assert((countOnly&&argc==3)||(mode=="--pilot-witness"&&argc==4));
 init();
 ifstream primary(argv[2]);assert(primary);
 vector<Tot> expected;
 if(!countOnly){
  ifstream manifest(argv[3]);assert(manifest);
  for(string line;getline(manifest,line);)if(line.rfind("pilot type ",0)==0){
   istringstream row(line);string w;int id=-1;Tot t;
   row>>w;assert(w=="pilot");row>>w>>id;assert(w=="type"&&id==int(expected.size())*SEEDS/PILOT);
   row>>w>>t.square;assert(w=="square");
   row>>w>>t.penta;assert(w=="penta");
   row>>w>>t.oldHex;assert(w=="old-hex");
   row>>w>>t.pureHex;assert(w=="pure-hex");
   row>>w>>t.admitted;assert(w=="admitted"&&row);
   expected.push_back(t);
  }
  assert(expected.size()==PILOT);
 }
 map<int,pair<uint64_t,uint64_t>> coreDP;
 for(string line;getline(primary,line);)if(line.rfind("symbolic pilot ",0)==0){
  string w;int id=-1,oid=-1,q=-1;uint64_t sq=0,pe=0;
  istringstream row(line);
  row>>w;assert(w=="symbolic");row>>w>>id;assert(w=="pilot");row>>w>>oid;assert(w=="ordinal");
  row>>w>>q;assert(w=="squares"&&q==3);row>>w>>sq;assert(w=="square");
  row>>w>>pe;assert(w=="penta"&&pe<=sq);
  assert(id==int(coreDP.size())*SEEDS/PILOT&&coreDP.emplace(id,pair{sq,pe}).second);
 }
 assert(coreDP.size()==PILOT);
 primary.clear();primary.seekg(0);assert(primary);
 int stored=0,passed=0,independent=0,active=0,activeP=0,activeSq=0;
 uint64_t globalSquare=0,globalPenta=0,maxSquare=0,maxPenta=0,squares=0,pentas=0,cleanP=0,cleanH=0;
 Tot sample;
 for(string line;getline(primary,line);){
  if(line.rfind("type ",0)!=0)continue;
  const int id=stoi(line.substr(5));
  assert(stored<PILOT&&id==stored*SEEDS/PILOT);
  ++stored;
  seedId=id;firstUnion=true;
  const auto colon=line.find(':');assert(colon!=string::npos);
  istringstream fields(line.substr(0,colon));
  string w;int idx=-1,core=-1;B T=0,available=0;
  fields>>w>>idx;assert(w=="type"&&idx==id);
  fields>>w>>core;assert(w=="core"&&0<=core&&core<5646);
  fields>>w>>T;assert(w=="centers"&&T<bit(18)&&popcount(T)==2);
  fields>>w>>available;assert(w=="eligible"&&available<bit(M)&&popcount(available)==21&&fields);
  istringstream row(line.substr(colon+1));
  Graph G{};
  array<array<int,N>,N> edge{};
  vector<E>K;
  for(string s;row>>s;){
   const auto q=s.find('-');assert(q!=string::npos);
   int u=stoi(s.substr(0,q)),v=stoi(s.substr(q+1));
   assert(0<=u&&u<v&&v<N&&!(G[u]&bit(v)));
   G[u]|=bit(v);G[v]|=bit(u);edge[u][v]=edge[v][u]=K.size();
   K.emplace_back(u,v);
  }
  assert(K.size()==M&&is_sorted(K.begin(),K.end()));
  for(B a:G)assert(popcount(a)==3);
  B sterile=0,C=0;int triangles=0;
  for(int a=0;a<N;a++)for(B z=G[a]&~(bit(a+1)-1);z;){
   int b=take(z);
   for(B q=G[a]&G[b]&~(bit(b+1)-1);q;){
    int c=take(q);B s=bit(a)|bit(b)|bit(c);
    assert(!(sterile&s));sterile|=s;C|=bit(a);++triangles;
   }
  }
  assert(triangles==2&&C==T);
  B allowed0=0;
  for(int i=0;i<M;i++){const auto [u,v]=K[i];if(!(sterile&(bit(u)|bit(v))))allowed0|=bit(i);}
  assert(allowed0==available);
  const auto S=rings(G,edge,4),P=rings(G,edge,5);
  B allowed=available;
  conflict.fill(0);
  squares+=S.size();pentas+=P.size();
  for(const auto& s:S){
   assert(s.clean&&s.chordless);
   for(int e:s.in)allowed&=~bit(e);
   for(int i:{0,1})addConflict(s.out[i],s.out[i+2]);
  }
  const auto squareConflict=conflict;
  Tot R;
  memo.clear();R.square=count(allowed,marks);
  for(const auto& p:P)if(p.clean){
   assert(p.chordless);++cleanP;
   for(int i=0;i<5;i++){
    for(int j=i+1;j<5;j++)addConflict(p.in[i],p.in[j]);
    for(int off:{0,1,3})addConflict(p.in[i],p.out[(i+off)%5]);
   }
  }
  memo.clear();const auto penta=count(allowed,marks);
  assert((coreDP.at(id)==pair{R.square,penta}));
  globalSquare+=R.square;globalPenta+=penta;maxSquare=max(maxSquare,R.square);maxPenta=max(maxPenta,penta);
  activeSq+=R.square!=0;activeP+=penta!=0;
  assert(S.size()==3);
  const auto H=rings(G,edge,6);
  for(const auto& h:H)cleanH+=h.clean;
  const uint64_t before=audited;
  if(!countOnly)fold(id);
  const auto visit=[&](auto&&self,B q,B mark,int need)->void{
   if(!need){
    ++R.penta;
    if(++transferMasks>transferMaskCap){cerr<<"transfer mask cap; incomplete"<<endl;exit(2);}
    if(transferMasks%65536==1)deadline();
    const int by=hexDischarge(mark,H);
    if(by==1){++R.oldHex;return;}
    if(by==2){++R.pureHex;return;}
    ++R.admitted;
    if(!countOnly){
     if(audited>=witnessMaskCap){cerr<<"direct-witness cap; incomplete"<<endl;exit(2);}
     if(!witness(K,mark)){cerr<<"NO8 type "<<seedId<<" mask "<<mark<<endl;exit(1);}
    }
    return;
   }
   while(popcount(q)>=need){int i=take(q);self(self,q&~conflict[i],mark|bit(i),need-1);}
  };
  visit(visit,allowed,0,marks);
  assert(R.penta==penta&&R.penta==R.admitted+R.oldHex+R.pureHex);
  if(countOnly&&passed%3==0){
   auto sl=literalRings(K,4),pl=literalRings(K,5),hl=literalRings(K,6);
   compareRings(S,sl);compareRings(P,pl);compareRings(H,hl);
   reconcile(R,literalMaskAudit(available,allowed,squareConflict,sl,pl,hl));++independent;
  }
  if(!countOnly){reconcile(R,expected.at(passed));assert(audited-before==R.admitted);}
  cout<<"pilot type "<<id<<" square "<<R.square<<" penta "<<R.penta<<" old-hex "<<R.oldHex
      <<" pure-hex "<<R.pureHex<<" admitted "<<R.admitted;
  if(!countOnly)cout<<" digest "<<hex<<digest<<dec;
  cout<<'\n';
  ++passed;active+=R.admitted!=0;addTotals(sample,R);
 }
 assert(stored==PILOT&&passed==PILOT&&sample.penta==transferMasks);
 assert(sample.square==2704&&sample.penta==1643&&sample.oldHex==975&&sample.pureHex==196&&sample.admitted==472);
 assert(active==15&&cleanH==17&&squares==72&&pentas==43&&cleanP==12);
 assert(globalSquare==2704&&activeSq==24&&globalPenta==1643&&activeP==21&&maxSquare==462&&maxPenta==462&&calls==261);
 if(countOnly){
  assert(audited==0&&independent==8&&literalAudits==8ULL*fixedWeightMasks);
  cout<<"pilot symbolic types "<<stored<<" squares "<<squares<<" pentagons "<<pentas<<" clean pentagons "<<cleanP
      <<" raw "<<uint64_t(stored)*fixedWeightMasks<<" square "<<globalSquare<<" square active "<<activeSq
      <<" penta "<<globalPenta<<" penta active "<<activeP
      <<" max square "<<maxSquare<<" max penta "<<maxPenta<<" DP calls "<<calls<<'\n';
 }else{
  assert(audited==sample.admitted&&audited==greedySuccess+exactSuccess&&fallback==exactSuccess);
  assert(unionAudits==15&&greedyTries==472&&greedySteps==13426&&fallback==0&&exactNodes==0);
  assert(digest==0xebe7f48504c25ddaULL);
 }
 cout<<"fixed pilot types "<<passed<<" raw "<<uint64_t(passed)*fixedWeightMasks
     <<" square "<<sample.square<<" penta "<<sample.penta<<" old-hex "<<sample.oldHex
     <<" pure-hex "<<sample.pureHex<<" admitted "<<sample.admitted<<" active "<<active<<" clean hex "<<cleanH
     <<" literal types "<<independent<<" literal raw "<<literalAudits<<'\n';
 if(!countOnly)cout<<"witnessed "<<audited<<" DSU "<<unionAudits<<" greedy trials "<<greedyTries
     <<" greedy steps "<<greedySteps<<" fallback "<<fallback<<" exact nodes "<<exactNodes
     <<" witness digest "<<hex<<digest<<dec<<'\n';
}
