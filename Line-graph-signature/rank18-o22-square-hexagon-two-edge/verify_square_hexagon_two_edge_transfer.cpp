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

Graph oldModule(bool repeat){
 Graph G{ports+7,{}};
 int u=ports,v=u+1,a=v+1,b=a+1,c=b+1,d=c+1,e=d+1;
 G.edges={{u,a},{a,v},{u,b},{b,v},{u,c},{c,d},{d,e},{e,v}};
 if(!repeat)G.edges.insert(G.edges.end(),{{0,a},{1,b},{2,c},{3,d},{4,e}});
 else{int w=G.n++;G.edges.insert(G.edges.end(),{{c,w},{e,w},{0,a},{1,b},{2,w},{3,d}});}
 return G;
}
Graph fixedTree(bool repeat,B mark){
 int n=popcount(mark);
 if(repeat){
  const Graph T{6,{{4,5},{4,0},{4,1},{5,2},{5,3}}};
  return subdiv(T,{0,0,0,0,n+1});
 }
 Graph T{8,{{5,6},{6,7},{5,0},{5,1},{6,2},{7,3},{7,4}}};
 vector<int> z(7);
 switch(mark){
  case 0:T={8,{{5,6},{6,7},{5,0},{5,1},{6,3},{7,2},{7,4}}};break;
  case 16:case 128:z[6]=1;break;
  case 32:z[1]=1;break;
  case 48:case 80:case 192:z[6]=2;break;
  case 64:z[4]=1;break;
  case 96:case 160:z[2]=z[3]=1;break;
  case 112:case 224:z[4]=1;z[6]=2;break;
  default:assert(false);
 }
 assert(accumulate(z.begin(),z.end(),0)==n);
 return subdiv(T,z);
}
int main(){
 constexpr array<int,2> expectedMasks{12,3};
 constexpr array<int,2> expectedOldStates{14020,766};
 constexpr array<int,2> expectedNewStates{5225,341};
 int total=0;
 for(int rep:{0,1}){
  ports=rep?4:5;relations=ports*(ports-1)/2;allPorts=bit(ports)-1;
  const auto base=oldModule(rep);
  int fixtures=0,oldStates=0,newStates=0,minGain=99;
  for(B mark=0;mark<256;mark++){
   if((mark&15)||(mark&144)==144||(rep&&(mark&96)))continue;
   vector<int> z(base.edges.size());
   for(size_t i=0;i<z.size();i++)z[i]=(mark>>i)&1;
   auto H=subdiv(base,z),T=fixedTree(rep,mark);
   auto sh=classify(H),st=classify(T);
   assert(sh.beta==2+rep&&st.beta==0&&sh.components==1&&st.components==1);
   assert(H.n-T.n-sh.beta==2);
   auto A=directProfile(H),F=directProfile(T);
   for(int X=0;X<=int(allPorts);X++){
    oldStates+=A[X].size();
    for(auto item:F[X]){
     int best=-1;
     for(auto v:A[X])if((v.flags&~item.flags)==0&&v.size>best)best=v.size;
     assert(best>=item.size+1);
     const int gain=best-item.size;if(gain<minGain)minGain=gain;
     ++newStates;
    }
   }
   ++fixtures;
  }
  assert(fixtures==expectedMasks[rep]&&oldStates==expectedOldStates[rep]&&newStates==expectedNewStates[rep]&&minGain==1);
  total+=fixtures;
  cout<<"repeated "<<rep<<" masks "<<fixtures<<" old states "<<oldStates
      <<" dominance audits "<<newStates<<" min gain "<<minGain<<" rank drop 2\n";
 }
 assert(total==15);
}
