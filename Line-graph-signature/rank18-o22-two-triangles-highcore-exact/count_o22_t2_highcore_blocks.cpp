#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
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
constexpr int N=22,M=33,K=6,SEEDS=42122,PILOT=32;
constexpr B vertices=bit(N)-1,links=bit(M)-1;
constexpr int fixedWeightMasks=54264;
constexpr uint64_t dpCap=12'000'000,transferMaskCap=71'465'688;
const auto start=chrono::steady_clock::now();
uint64_t calls=0,transferMasks=0;
array<array<int,K+1>,M+1> choose{};
array<B,M> conflict{};
array<bool,4096> hexRule{},hexOldExtend{};
unordered_map<B,uint64_t> memo;
using Graph=array<B,N>;
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(30)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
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

constexpr uint64_t rawAuditCap=2ULL*fixedWeightMasks;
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
Tot literalMaskAudit(B available,const vector<Ring>& S,const vector<Ring>& P,const vector<Ring>& H){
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
  if(valid){
   ++R.square;
   for(B b:pentaInside)if(popcount(mark&b)>1){valid=false;break;}
   if(valid)for(B b:pentaPairs)if((mark&b)==b){valid=false;break;}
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
 assert(argc==3);
 const int block=stoi(argv[1]);
 assert(0<=block&&block<PILOT);
 const int lower=SEEDS*block/PILOT,upper=SEEDS*(block+1)/PILOT;
 assert(1316<=upper-lower&&upper-lower<=1317);
 cout<<"range "<<block<<" "<<lower<<" "<<upper<<" mode count"<<endl;
 init();
 ifstream primary(argv[2]);assert(primary);
 int stored=0,passed=0,independentSeeds=0,afterPentaActive=0,afterHexActive=0;
 Tot global;
 for(string line;getline(primary,line);){
  if(line.rfind("type ",0)!=0)continue;
  const int id=stoi(line.substr(5));
  assert(id==stored++&&id<SEEDS);
  if(id<lower||id>=upper)continue;
  assert(id==lower+passed);
  const auto colon=line.find(':');assert(colon!=string::npos);
  istringstream fields(line.substr(0,colon));
  string w;int idx=-1,core=-1;B T=0,available=0;
  fields>>w>>idx;assert(w=="type"&&idx==id);
  fields>>w>>core;assert(w=="core"&&0<=core&&core<455);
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
  const auto S=rings(G,edge,4),P=rings(G,edge,5),H=rings(G,edge,6);
  assert(S.empty());
  B allowed=available;
  conflict.fill(0);
  for(const auto& s:S){
   assert(s.clean&&s.chordless);
   for(int e:s.in)allowed&=~bit(e);
   for(int i:{0,1})addConflict(s.out[i],s.out[i+2]);
  }

  Tot R;R.square=fixedWeightMasks;
  for(const auto& p:P){
   assert(p.clean&&p.chordless);
   for(int i=0;i<5;i++){
    for(int j=i+1;j<5;j++)addConflict(p.in[i],p.in[j]);
    for(int off:{0,1,3})addConflict(p.in[i],p.out[(i+off)%5]);
   }
  }
  memo.clear();const auto penta=count(allowed,6);
  const auto visit=[&](auto&&self,B q,B mark,int need)->void{
   if(!need){
    ++R.penta;
    if(++transferMasks>transferMaskCap){cerr<<"transfer mask cap; incomplete"<<endl;exit(2);}
    if(transferMasks%65536==1)deadline();
    const int by=hexDischarge(mark,H);
    if(by==1)++R.oldHex;else if(by==2)++R.pureHex;else ++R.admitted;
    return;
   }
   while(popcount(q)>=need){int i=take(q);self(self,q&~conflict[i],mark|bit(i),need-1);}
  };
  visit(visit,allowed,0,6);
  assert(R.penta==penta&&R.penta==R.admitted+R.oldHex+R.pureHex);
  if(id==lower||(block%8==0&&id+1==upper)){
   auto sl=literalRings(K,4),pl=literalRings(K,5),hl=literalRings(K,6);
   compareRings(S,sl);compareRings(P,pl);compareRings(H,hl);
   reconcile(R,literalMaskAudit(available,sl,pl,hl));++independentSeeds;
  }
  cout<<"type "<<id<<" square "<<R.square<<" penta "<<R.penta<<" old-hex "<<R.oldHex
      <<" pure-hex "<<R.pureHex<<" admitted "<<R.admitted<<endl;
  ++passed;addTotals(global,R);afterPentaActive+=R.penta!=0;afterHexActive+=R.admitted!=0;
 }
 assert(stored==SEEDS&&passed==upper-lower&&global.penta==transferMasks);
 assert(independentSeeds==1+(block%8==0));
 assert(literalAudits==uint64_t(independentSeeds)*fixedWeightMasks);
 cout<<"complete "<<block<<" "<<lower<<" "<<upper<<" types "<<passed<<" raw "<<uint64_t(passed)*fixedWeightMasks
     <<" square "<<global.square<<" penta "<<global.penta<<" old-hex "<<global.oldHex
     <<" pure-hex "<<global.pureHex<<" admitted "<<global.admitted<<" count calls "<<calls
     <<" literal types "<<independentSeeds<<" literal raw "<<literalAudits
     <<" active penta "<<afterPentaActive<<" active hex "<<afterHexActive<<endl;
}
