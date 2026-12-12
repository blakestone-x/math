#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B&s){int i=countr_zero(s);s&=s-1;return i;}
int ports,relations;
B allPorts;
struct Graph{int n;vector<E> edges;};
struct Item{B flags;int size;};
using Profile=array<vector<Item>,64>;

// Independent positive audit: loop over endpoint subsets; test a perfect
// matching by a separate memoized recurrence; check each extended induced graph
// from scratch by union-find, including the externally matched ports.
Profile directProfile(const Graph&G){
 array<B,22>A{};
 for(auto[a,b]:G.edges){A[a]|=bit(b);A[b]|=bit(a);}
 vector<int8_t> possible(bit(G.n),-1);possible[0]=1;
 auto pm=[&](auto&&self,B rem)->bool{
  if(possible[rem]>=0)return possible[rem];
  B before=rem;
  int a=take(rem);
  for(B q=rem&A[a];q;){
   int b=take(q);
   if(self(self,rem^bit(b))){possible[before]=1;return true;}
  }
  possible[before]=0;return false;
 };
 array<map<B,int>,64> rows;
 for(B ends=0;ends<bit(G.n);ends++){
  int sz=popcount(ends);
  if(sz%2||!pm(pm,ends))continue;
  B loc=ends&allPorts;
  for(B ex=0;ex<=allPorts;ex++)if(!(loc&ex)){
   B selected=ends|ex;
   array<int,22> p{};
   iota(p.begin(),p.end(),0);
   auto find=[&](int v){while(p[v]!=v)v=p[v];return v;};
   bool forest=true;
   for(auto[u,v]:G.edges)if((selected&bit(u))&&(selected&bit(v))){
    int x=find(u),y=find(v);
    if(x==y){forest=false;break;}
    p[x]=y;
   }
   if(!forest)continue;
   B relation=0;
   int k=0;
   for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,k++)
    if((selected&bit(a))&&(selected&bit(b))&&find(a)==find(b))relation|=bit(k);
   auto& z=rows[ex][(loc<<relations)|relation];
   z=max(z,sz/2);
  }
 }
 Profile answer;
 for(int ex=0;ex<=int(allPorts);ex++)for(auto[f,k]:rows[ex])answer[ex].push_back({f,k});
 return answer;
}

Graph subdiv(const Graph& K,const vector<int>& z){
 Graph H{K.n,{}};
 for(size_t i=0;i<K.edges.size();++i){
  auto [a,b]=K.edges[i];
  for(int j=0;j<z[i];j++){H.edges.emplace_back(a,H.n);a=H.n++;}
  H.edges.emplace_back(a,b);
 }
 return H;
}

struct Shape {int components,beta;vector<int> portCounts;};
Shape classify(const Graph& G){
 assert(G.n<=22);
 array<B,22>A{};
 for(auto[u,v]:G.edges){
  assert(0<=u&&0<=v&&u<G.n&&v<G.n&&u!=v&&!(A[u]&bit(v)));
  A[u]|=bit(v);A[v]|=bit(u);
 }
 for(int i=0;i<G.n;i++){
  const int d=popcount(A[i]);
  assert(i<ports?d==1:d==2||d==3);
 }
 Shape S{0,0,{}};
 B unseen=bit(G.n)-1;
 while(unseen){
  B todo=bit(take(unseen));
  int count=0;
  while(todo){
   const int i=take(todo);
   count+=i<ports;
   B add=A[i]&unseen;unseen^=add;todo|=add;
  }
  assert(count>=2);
  S.portCounts.push_back(count);
  ++S.components;
 }
 S.beta=int(G.edges.size())-G.n+S.components;
 return S;
}


const Graph base{14,{{6,7},{6,8},{8,9},{9,7},{6,10},{10,11},{11,12},{12,13},{13,7},
                     {0,8},{1,9},{2,10},{3,11},{4,12},{5,13}}};
const array<Graph,32> connected{{
 {0,{}},
 {11,{{6,7},{7,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,10},{10,5}}},
 {11,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,5},{8,4},{9,2},{9,3}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,5}}},
 {11,{{6,7},{6,10},{10,8},{6,9},{7,0},{7,1},{8,2},{8,5},{9,3},{9,4}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,5}}},
 {12,{{6,7},{6,8},{6,9},{7,0},{7,10},{10,1},{8,2},{8,3},{9,4},{9,11},{11,5}}},
 {13,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,11},{11,3},{9,4},{9,12},{12,5}}},
 {11,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,5}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,10},{10,11},{11,5}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,11},{11,2},{8,3},{9,4},{9,5}}},
 {13,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {12,{{6,7},{7,8},{8,10},{10,9},{6,0},{6,11},{11,1},{7,2},{8,3},{9,4},{9,5}}},
 {13,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {13,{{6,7},{7,8},{8,10},{10,9},{6,0},{6,11},{11,1},{7,12},{12,2},{8,3},{9,4},{9,5}}},
 {14,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,11},{11,3},{9,4},{9,12},{12,13},{13,5}}},
 {11,{{6,7},{7,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,10},{10,5}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,5}}},
 {12,{{6,7},{7,10},{10,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,11},{11,5}}},
 {13,{{6,7},{7,10},{10,8},{8,9},{6,0},{6,11},{11,1},{7,2},{8,3},{9,4},{9,12},{12,5}}},
 {12,{{6,7},{7,8},{8,10},{10,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,11},{11,5}}},
 {13,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {13,{{6,7},{7,10},{10,8},{8,11},{11,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,12},{12,5}}},
 {14,{{6,7},{7,10},{10,8},{8,9},{6,0},{6,11},{11,1},{7,2},{8,3},{9,4},{9,12},{12,13},{13,5}}},
 {12,{{6,7},{7,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,10},{10,11},{11,5}}},
 {13,{{6,7},{7,8},{8,9},{6,0},{6,10},{10,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {13,{{6,7},{7,10},{10,8},{8,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {14,{{6,7},{7,10},{10,8},{8,9},{6,0},{6,11},{11,1},{7,2},{8,3},{9,4},{9,12},{12,13},{13,5}}},
 {13,{{6,7},{7,8},{8,10},{10,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,11},{11,12},{12,5}}},
 {14,{{6,7},{7,8},{8,10},{10,9},{6,0},{6,11},{11,1},{7,2},{8,3},{9,4},{9,12},{12,13},{13,5}}},
 {14,{{6,7},{7,10},{10,8},{8,11},{11,9},{6,0},{6,1},{7,2},{8,3},{9,4},{9,12},{12,13},{13,5}}},
 {15,{{6,7},{7,10},{10,8},{8,11},{11,9},{6,0},{6,12},{12,1},{7,2},{8,3},{9,4},{9,13},{13,14},{14,5}}}
}};

const array<Graph,2> split{{
 {9,{{6,0},{6,8},{8,1},{6,2},{7,3},{7,4},{7,5}}},
 {9,{{6,8},{8,0},{6,1},{7,2},{7,3},{7,4},{6,5}}}
}};
B terminalSet(const Graph& G,int start){
 B part=bit(start);
 bool change=true;
 while(change){
  const B before=part;
  for(auto[u,v]:G.edges)if(part&(bit(u)|bit(v)))part|=bit(u)|bit(v);
  change=before!=part;
 }
 return part&allPorts;
}
int main(){
 ports=6;relations=15;allPorts=63;
 int connectedAudits=0,splitAudits=0,marked=0,oldStates=0;
 for(B m=0;m<32;m++){
  vector<int> z(base.edges.size());
  for(int i=0;i<5;i++)z[i+4]=(m>>i)&1;
  const auto H=subdiv(base,z);
  const auto h=classify(H);
  assert(h.beta==2&&h.components==1);
  const auto A=directProfile(H);
  for(int X=0;X<=int(allPorts);X++)oldStates+=A[X].size();
  const int variants=m?1:2;
  for(int j=0;j<variants;j++){
   const auto& T=m?connected.at(m):split.at(j);
   const auto t=classify(T);
   assert(t.beta==0&&t.components==(m?1:2));
   assert(H.n-T.n-(h.beta+t.components-h.components)==2);
   if(!m){
    assert((t.portCounts==vector<int>{3,3}));
    assert(terminalSet(T,0)==(j?35u:7u));
   }
   for(auto[u,v]:T.edges)assert(u>=ports||v>=ports);
   const auto F=directProfile(T);
   int newStates=0,minGain=99;
   for(int X=0;X<=int(allPorts);X++)for(auto item:F[X]){
    int best=-1;
    for(auto v:A[X])if((v.flags&~item.flags)==0&&v.size>best)best=v.size;
    assert(best>=item.size+1);
    const int gain=best-item.size;
    if(gain<minGain)minGain=gain;
    ++newStates;
   }
   assert(minGain==1);
   if(m){connectedAudits+=newStates;++marked;}
   else {
    assert(newStates==560);
    splitAudits+=newStates;
    cout<<"bare partition "<<terminalSet(T,0)<<" audits "<<newStates<<" minimum gain "<<minGain<<'\n';
   }
  }
 }
 assert(marked==31&&oldStates==166794&&connectedAudits==63226&&splitAudits==1120);
 cout<<"Theta(1,3,5) masks 32 connected 31 bare alternatives 2 old states "<<oldStates
     <<" connected audits "<<connectedAudits<<" split audits "<<splitAudits<<" all drop 2\n";
}
