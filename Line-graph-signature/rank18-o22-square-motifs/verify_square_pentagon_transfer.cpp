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
using Profile=array<vector<Item>,32>;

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
 array<map<B,int>,32> rows;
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

struct Mod {Graph G;B uncertain;vector<pair<int,int>> conflict;};
Mod theta223(){
 return {{10,{{4,6},{6,5},{4,7},{7,5},{4,8},{8,9},{9,5},
               {0,6},{1,7},{2,8},{3,9}}},0b1110000,{}};
}
Mod theta134(int a,int b){
 // ports a1,a2,b1,b2,b3; shared u=5,v=6; internal paths use 7..11.
 Graph G{12,{{5,6},{5,7},{7,8},{8,6},{5,9},{9,10},{10,11},{11,6}}};
 auto pairs=[](int u,int v){return pair(min(u,v),max(u,v));};
 const int newPorts=(a==-1?5:4);
 vector<int> ms;
 if(a!=-1){G.edges.emplace_back(7+a,12);G.edges.emplace_back(7+b,12);G.n++;}
 int port=0;
 for(int i=0;i<5;i++){
  if(i==a){G.edges.emplace_back(port++,12);continue;}
  if(i==b)continue;
  G.edges.emplace_back(port++,7+i);
 }
 assert(port==newPorts);
 if(a!=-1){
  auto rename=[&](int v)->int{return v>=5?v-(5-ports):v;};
  for(auto&[u,v]:G.edges){u=rename(u);v=rename(v);}
  G.n-=5-ports;
 }
 vector<pair<int,int>> conflict;
 B avail=0;
 if(pairs(a,b)==pair(2,4)){
  // Absorbing b1/b3 repeated neighbor produces an extra square b1,b2,b3,w.
  avail=bit(4)|bit(7);
  conflict.push_back({4,7});
 }else{
  avail=a==-1?0xf0:0x3f0;
 }
 return {G,avail,conflict};
}

Graph replacement(int sc,B mark){
 int n=popcount(mark);
 if(sc!=1){
  const Graph base{6,{{4,5},{4,0},{4,1},{5,2},{5,3}}};
  vector<int> z(5);
  z[sc==0&&mark==32?2:4]=n+(sc>=2);
  return subdiv(base,z);
 }
 if(!mark)return {7,{{0,6},{6,1},{5,2},{5,3},{5,4}}};
 vector<int> z(7);
 Graph base{8,{{5,6},{6,7},{5,0},{5,1},{6,2},{7,3},{7,4}}};
 switch(mark){
  case 16:case 128:z[6]=1;break;
  case 32:base={8,{{5,6},{6,7},{5,0},{5,1},{6,4},{7,2},{7,3}}};z[4]=1;break;
  case 48:case 144:z[3]=z[6]=1;break;
  case 64:z[4]=1;break;
  case 80:case 96:case 192:z[6]=2;break;
  case 112:case 176:case 208:z[3]=1;z[6]=2;break;
  case 160:z[1]=z[6]=1;break;
  case 224:z[2]=1;z[6]=2;break;
  case 240:z[1]=z[4]=1;z[6]=2;break;
  default:assert(false);
 }
 assert(accumulate(z.begin(),z.end(),0)==n);
 return subdiv(base,z);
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
int main(){
 const pair<int,int> repeater[]={{-1,-1},{-1,-1},{0,3},{0,4},{1,2},{1,3},{2,4}};
 constexpr array<int,7> expectedMasks{8,16,64,64,64,64,3};
 constexpr array<int,7> expectedOld{2077,18862,24404,22295,22295,24404,792};
 constexpr array<int,7> expectedNew{864,7530,7828,7828,7828,7828,341};
 int masks=0,splitForest=0,allStates=0;
 for(int sc=0;sc<7;sc++){
  const auto [a,b]=repeater[sc];
  ports=sc==1?5:4;relations=ports*(ports-1)/2;allPorts=bit(ports)-1;
  auto old=sc==0?theta223():theta134(a,b);
  int fixtures=0,states=0,oldStates=0,minimumGain=100;
  for(B mark=0;mark<bit(10);mark++){
   if(mark&~old.uncertain)continue;
   bool good=true;
   for(auto [u,v]:old.conflict)if((mark&bit(u))&&(mark&bit(v)))good=false;
   if(!good)continue;
   vector<int> z(old.G.edges.size());
   for(size_t i=0;i<z.size();i++)z[i]=(mark>>i)&1;
   const Graph G=subdiv(old.G,z),T=replacement(sc,mark);
   const Shape h=classify(G),t=classify(T);
   assert(h.components==1&&h.beta==(sc<=1?2:3)&&t.beta==0);
   const bool split=sc==1&&mark==0;
   if(split){
    assert((t.portCounts==vector<int>{2,3}));
    for(auto [u,v]:T.edges)assert(u>=ports||v>=ports);
    ++splitForest;
   }else assert(t.components==1);
   const int drop=G.n-T.n-(h.beta+t.components-h.components);
   assert(drop==2);
   const auto hp=directProfile(G),tp=directProfile(T);
   for(int X=0;X<=int(allPorts);X++){
    oldStates+=hp[X].size();
    for(auto item:tp[X]){
     int best=-1;
     for(auto s:hp[X])if((s.flags&~item.flags)==0&&s.size>best)best=s.size;
     assert(best>=item.size+1);
     const int gain=best-item.size;
     if(gain<minimumGain)minimumGain=gain;
     ++states;
    }
   }
   ++fixtures;
  }
  assert(fixtures==expectedMasks[sc]&&oldStates==expectedOld[sc]&&states==expectedNew[sc]&&minimumGain==1);
  cout<<"case "<<sc<<" masks "<<fixtures<<" old states "<<oldStates
      <<" dominance audits "<<states<<" minimum gain "<<minimumGain<<'\n';
  masks+=fixtures;allStates+=states;
 }
 assert(masks==283&&splitForest==1&&allStates==40047);
 cout<<"all masks "<<masks<<" connected "<<masks-splitForest<<" split "<<splitForest
     <<" dominance audits "<<allStates<<" all drop 2\n";
}
