#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <sstream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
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
using Profile=array<vector<Item>,128>;

Profile profile(const Graph&G){
 assert(G.n<=22);
 array<B,22>A{};
 array<int,7> nbr{};
 for(auto[u,v]:G.edges){
  assert(u!=v&&!(A[u]&bit(v)));
  A[u]|=bit(v);A[v]|=bit(u);
 }
 for(int i=0;i<ports;i++){
  assert(popcount(A[i])==1);
  nbr[i]=countr_zero(A[i]);
 }
 array<unordered_map<B,int>,128> rows;
 vector<uint8_t> seen(bit(G.n));
 auto finish=[&](B ends){
  if(seen[ends])return;
  seen[ends]=1;
  array<int,22> cc{};
  cc.fill(-1);
  B left=ends;int ncc=0,twiceE=0;
  while(left){
   B todo=bit(take(left));
   while(todo){
    int u=take(todo);cc[u]=ncc;
    twiceE+=popcount(A[u]&ends);
    B reach=left&A[u];left^=reach;todo|=reach;
   }
   ++ncc;
  }
  int cnt=popcount(ends);
  if(twiceE!=2*(cnt-ncc))return;
  B loc=ends&allPorts,free=allPorts^loc;
  B connect=0;
  int k=0;
  for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,k++)
   if((nbr[a]==b&&nbr[b]==a)||(cc[nbr[a]]>=0&&cc[nbr[a]]==cc[nbr[b]]))connect|=bit(k);
  static auto maskPair=[] {
   array<B,128>T{};
   for(B x=0;x<=allPorts;x++){
    int j=0;
    for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,j++)
     if((x&bit(a))&&(x&bit(b)))T[x]|=bit(j);
   }
   return T;
  }();
  for(B ex=free;;ex=(ex-1)&free){
   B key=(loc<<relations)|(connect&maskPair[loc|ex]);
   int& z=rows[ex][key];z=max(z,cnt/2);
   if(!ex)break;
  }
 };
 auto dfs=[&](auto&&self,B free,B ends)->void{
  if(!free){finish(ends);return;}
  int a=take(free);
  self(self,free,ends);
  for(B q=A[a]&free;q;){int b=take(q);self(self,free^bit(b),ends|bit(a)|bit(b));}
 };
 dfs(dfs,bit(G.n)-1,0);
 Profile p;
 for(int ex=0;ex<=int(allPorts);ex++){
  for(auto [flags,size]:rows[ex])p[ex].push_back({flags,size});
  sort(p[ex].begin(),p[ex].end(),[](auto a,auto b){return a.size!=b.size?a.size>b.size:a.flags<b.flags;});
 }
 return p;
}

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
 array<map<B,int>,128> rows;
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
void directGain(const Graph&H,const Graph&T){
 const auto old=directProfile(H);
 const auto replacement=directProfile(T);
 for(int ex=0;ex<=int(allPorts);ex++)for(auto x:replacement[ex]){
  bool pass=false;
  for(auto y:old[ex])
   if(y.size>x.size&&(y.flags&~x.flags)==0){pass=true;break;}
  assert(pass);
 }
}

struct Oracle{
 Profile old;
 array<unordered_map<B,int>,128> best;
 explicit Oracle(const Graph&G):old(profile(G)){}
 int maximum(int ex,B flags){
  auto it=best[ex].find(flags);
  if(it!=best[ex].end())return it->second;
  int answer=-1;
  for(auto i:old[ex])if(!(i.flags&~flags)){answer=i.size;break;}
  best[ex].emplace(flags,answer);
  return answer;
 }
};
struct SmallItem{B flags;int size;int ex;};
vector<SmallItem> ordered(const Profile&p){
 vector<SmallItem> out;
 for(int ex=0;ex<=int(allPorts);ex++)for(auto i:p[ex])out.push_back({i.flags,i.size,ex});
 sort(out.begin(),out.end(),[](auto a,auto b){
  if(a.size!=b.size)return a.size>b.size;
  const int na=popcount(B(a.ex)),nb=popcount(B(b.ex));
  if(na!=nb)return na>nb;
  return a.ex==b.ex?a.flags<b.flags:a.ex<b.ex;
 });
 return out;
}
bool gains(Oracle&H,const vector<SmallItem>& T){
 for(auto [flags,size,ex]:T)if(H.maximum(ex,flags)<=size)return false;
 return true;
}



constexpr int inside=10;
// ports 0..6 at a1,a2,a3,b1,b2,b3,b4; u,v are 7,8.
Graph oldModule(){
 Graph G{16,{{7,8},{7,9},{9,10},{10,11},{11,8},{7,12},{12,13},{13,14},{14,15},{15,8}}};
 for(int i=0;i<7;i++)G.edges.emplace_back(i,9+i);
 return G;
}
Graph markedOld(const Graph& base,B marked){
 Graph g{base.n,{}};
 for(int i=0;i<int(base.edges.size());i++){
  auto [a,b]=base.edges[i];
  if(marked&bit(i)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}

vector<Graph> shapes(){
 vector<Graph> result;
 set<pair<int,array<int,7>>> keys;
 array<int,7> p{0,1,2,3,4,5,6};
 do{
  auto z=p;
  if(z[0]>z[1])swap(z[0],z[1]);
  if(z[5]>z[6])swap(z[5],z[6]);
  auto r=z;
  reverse(r.begin(),r.end());swap(r[0],r[1]);swap(r[5],r[6]);
  if(r<z)z=r;
  if(keys.emplace(0,z).second)
   result.push_back({12,{{7,8},{8,9},{9,10},{10,11},{7,z[0]},{7,z[1]},{8,z[2]},{9,z[3]},{10,z[4]},{11,z[5]},{11,z[6]}}});
  array<int,7> a=p;
  for(int i:{0,2,4})if(a[i]>a[i+1])swap(a[i],a[i+1]);
  if(pair(a[2],a[3])>pair(a[4],a[5])){swap(a[2],a[4]);swap(a[3],a[5]);}
  if(keys.emplace(1,a).second)
   result.push_back({12,{{7,8},{7,9},{7,10},{10,11},{11,a[0]},{11,a[1]},{8,a[2]},{8,a[3]},{9,a[4]},{9,a[5]},{10,a[6]}}});
 }while(next_permutation(p.begin(),p.end()));
 assert(result.size()==945);
 assert(count_if(keys.begin(),keys.end(),[](auto x){return x.first==0;})==630);
 return result;
}
struct Spec{int shape;array<int,11> lengths;};
struct Candidate{Spec s;vector<SmallItem> hits;};
Graph markedTree(const Graph&t,const Spec&s){
 Graph g{t.n,{}};
 for(int i=0;i<int(t.edges.size());i++){
  auto[a,b]=t.edges[i];
  for(int k=0;k<s.lengths[i];k++){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}
vector<Spec> specs(int nshape,int nw,int q){
 vector<Spec> out;
 for(int i=0;i<nshape;i++){
  Spec v{};v.shape=i;
  auto part=[&](auto&&self,int z,int rem)->void{
   if(z==nw-1){v.lengths[z]=rem;out.push_back(v);return;}
   for(int j=0;j<=rem;j++){v.lengths[z]=j;self(self,z+1,rem-j);}
  };
  part(part,0,q);
 }
 return out;
}
vector<B> pentagonConflicts(const Graph& g){
 vector<B> f(g.edges.size(),0);
 array<B,16>A{};
 int ix[16][16]{};
 int i=0;
 for(auto[a,b]:g.edges){A[a]|=bit(b);A[b]|=bit(a);ix[a][b]=ix[b][a]=i++;}
 array<int,5> path{};
 int pentagons=0;
 auto go=[&](auto&&self,int r,int v,int d,B used)->void{
  if(d==5){
   if(!(A[v]&bit(r))||path[1]>v)return;
   ++pentagons;
   array<int,5>I{},S{};
   for(int j=0;j<5;j++){
    int a=path[j],b=path[(j+1)%5],c=path[(j+4)%5];
    I[j]=ix[a][b];
    B p=A[a]&~(bit(b)|bit(c));assert(popcount(p)==1);
    S[j]=ix[a][countr_zero(p)];
   }
   auto conflict=[&](int a,int b){assert(a!=b);f[a]|=bit(b);f[b]|=bit(a);};
   for(int j=0;j<5;j++){
    for(int k=j+1;k<5;k++)conflict(I[j],I[k]);
    for(int k:{0,1,3})conflict(I[j],S[(j+k)%5]);
   }
   return;
  }
  for(B e=A[v]&~(used|(bit(r)-1));e;){
   int u=take(e);path[d]=u;self(self,r,u,d+1,used|bit(u));
  }
 };
 for(int r=0;r<g.n;r++){path[0]=r;go(go,r,r,1,bit(r));}
 int n=0;for(B x:f)n+=popcount(x);
 assert(n%2==0);
 assert(pentagons==1);
 assert(n/2==25);
 cout<<"modules "<<ports<<" ports pentagons "<<pentagons<<" pair-conflicts "<<n/2<<endl;
 return f;
}


array<int,4096> hexRule{};
void rules(const string& path){
 ifstream in(path);assert(in);
 int n=0;
 for(string line;getline(in,line);)if(line.rfind("rule ",0)==0){
  istringstream ss(line.substr(5));int mask=0,drop=0;ss>>mask>>drop;
  assert(ss&&0<mask&&mask<4096&&drop==2&&!hexRule[mask]);
  hexRule[mask]=drop;++n;
 }
 assert(n==171);
}
bool ruledByHex(B p){
 B inner=0;
 const array<int,6> C{5,6,7,8,9,0};
 for(int i=0;i<6;i++)if(p&bit(C[i]))inner|=bit(i);
 B spoke=(p&bit(1)?1:0)|(p&bit(4)?32:0);
 for(B sub=spoke;;sub=(sub-1)&spoke){
  if(hexRule[inner|(sub<<6)])return true;
  if(!sub)break;
 }
 return false;
}


B reverseMask(B m){
 constexpr array<int,10> p{0,4,3,2,1,9,8,7,6,5};
 B v=0;
 for(int i=0;i<10;i++)if(m&bit(i))v|=bit(p[i]);
 return v;
}
Graph reversePorts(Graph T){
 constexpr array<int,7> p{2,1,0,6,5,4,3};
 for(auto& [a,b]:T.edges){
  if(a<7)a=p[a];
  if(b<7)b=p[b];
 }
 return T;
}
bool safeDirect(int a,int b){
 const Graph H=oldModule();
 array<B,16>A{};
 for(int j=0;j<inside;j++){auto[u,v]=H.edges[j];A[u]|=bit(v);A[v]|=bit(u);}
 int x=9+a,y=9+b;
 if(A[x]&bit(y))return true;
 const B P=bit(7)|bit(8)|bit(9)|bit(10)|bit(11);
 B common=A[x]&A[y];
 return common&&((P&(bit(x)|bit(y)))||(P&common));
}
// Verify the specific permitted connected-tree or two-component 2|5 forest.
// Each direct link between exterior ports must have a short-cycle obstruction.
void measureTopology(const Graph&T,int s){
 array<B,22>A{};
 for(auto[a,b]:T.edges){
  assert(0<=a&&a<T.n&&0<=b&&b<T.n&&a!=b&&!(A[a]&bit(b)));
  A[a]|=bit(b);A[b]|=bit(a);
  if(a<7&&b<7)assert(safeDirect(a,b));
 }
 int units=0;
 for(int i=0;i<T.n;i++){
  const int d=popcount(A[i]);
  if(i<7)assert(d==1);else{assert(d==2||d==3);units+=d==2;}
 }
 vector<int> leaves;B left=bit(T.n)-1;
 while(left){
  B todo=bit(take(left)),part=todo;
  while(todo){B hit=A[take(todo)]&left;left^=hit;todo|=hit;part|=hit;}
  leaves.push_back(popcount(part&127u));
 }
 sort(leaves.begin(),leaves.end());
 assert((leaves==vector<int>{7}||leaves==vector<int>{2,5}));
 assert(int(T.edges.size())==T.n-int(leaves.size()));
 assert(units==s+int(leaves.size())-1);
}
int main(int argc,char**argv){
 assert(argc==2);
 rules(argv[1]);
 ports=7;relations=21;allPorts=127;
 const Graph base=oldModule();
 const auto forbid=pentagonConflicts(base);
 auto tree=shapes();
 const map<B,Spec> knownTrees{
  {4,Spec{0,{0,0,0,0,0,0,0,0,0,0,1}}},
  {16,Spec{23,{0,0,0,0,0,0,0,0,0,1,0}}},
  {64,Spec{23,{0,0,0,0,1,0,0,0,0,0,0}}},
  {512,Spec{0,{0,0,0,0,0,0,0,0,0,0,1}}},
  {36,Spec{0,{0,0,0,0,0,0,1,0,0,0,1}}},
  {48,Spec{0,{0,0,0,0,0,1,0,0,0,0,1}}},
  {66,Spec{5,{0,0,0,0,1,0,0,0,0,1,0}}},
  {68,Spec{0,{0,0,1,0,0,0,0,0,0,0,1}}},
  {130,Spec{5,{0,0,0,1,1,0,0,0,0,0,0}}},
  {132,Spec{0,{0,0,0,1,0,0,0,0,0,0,1}}},
  {160,Spec{5,{0,0,0,0,1,0,0,1,0,0,0}}},
  {257,Spec{0,{0,0,0,0,1,0,0,1,0,0,0}}},
  {258,Spec{0,{0,0,0,1,1,0,0,0,0,0,0}}},
  {260,Spec{0,{0,0,0,0,0,0,0,0,0,0,2}}},
  {264,Spec{0,{1,0,0,0,1,0,0,0,0,0,0}}},
  {272,Spec{0,{0,0,0,0,0,1,1,0,0,0,0}}},
  {514,Spec{0,{0,0,0,0,1,0,0,0,0,0,1}}},
  {520,Spec{0,{0,0,0,0,0,1,0,0,0,0,1}}},
  {544,Spec{0,{0,1,0,0,0,0,0,0,0,0,1}}},
  {640,Spec{0,{0,0,0,1,0,0,0,0,0,0,1}}},
  {164,Spec{0,{0,0,0,1,0,0,1,0,0,0,1}}},
  {176,Spec{0,{0,0,0,1,0,1,0,0,0,0,1}}},
  {321,Spec{0,{0,0,1,0,1,0,1,0,0,0,0}}},
  {322,Spec{0,{0,0,1,1,1,0,0,0,0,0,0}}},
  {324,Spec{0,{0,0,1,0,0,0,0,0,0,0,2}}},
  {328,Spec{0,{1,0,1,0,1,0,0,0,0,0,0}}},
  {336,Spec{0,{0,0,1,0,0,1,1,0,0,0,0}}},
  {642,Spec{0,{0,0,0,1,1,0,0,0,0,0,1}}},
  {648,Spec{0,{0,0,0,1,0,1,0,0,0,0,1}}},
  {672,Spec{0,{0,1,0,1,0,0,0,0,0,0,1}}},
  {449,Spec{0,{0,0,1,1,1,0,1,0,0,0,0}}},
  {480,Spec{0,{1,0,1,1,0,1,0,0,0,0,0}}},
  {736,Spec{0,{0,1,1,1,0,0,0,0,0,0,1}}},
  {864,Spec{0,{0,1,1,0,0,0,0,0,0,0,2}}},
  {928,Spec{0,{0,1,0,1,0,0,0,0,0,0,2}}},
  {960,Spec{0,{0,0,1,1,0,0,0,0,0,0,2}}}
 };
 const map<B,Graph> knownForests{
  {0,Graph{11,{{0,1},{7,8},{8,9},{7,2},{7,6},{8,3},{9,4},{9,10},{10,5}}}},
  {1,Graph{12,{{1,2},{7,8},{8,9},{7,10},{10,0},{7,6},{8,5},{9,11},{11,3},{9,4}}}},
  {128,Graph{12,{{0,1},{7,8},{8,9},{7,2},{7,6},{8,10},{10,5},{9,11},{11,3},{9,4}}}},
  {320,Graph{13,{{5,10},{10,6},{7,11},{11,8},{8,9},{7,12},{12,1},{7,2},{8,0},{9,3},{9,4}}}}
 };
 array<int,7> earlier{},pureHigh{},positive{};
 int reflection=0,forestChecks=0;
 vector<B> heavy;
 for(int w=0;w<=6;w++)for(B m=0;m<bit(inside);m++){
  if(popcount(m)!=w)continue;
  bool allowed=true;
  for(B a=m;a;){int i=take(a);if(a&forbid[i]){allowed=false;break;}}
  if(!allowed)continue;
  if(ruledByHex(m)){++earlier[w];continue;}
  int hn=popcount(m&(bit(0)|bit(5)|bit(6)|bit(7)|bit(8)|bit(9)));
  if(hn>=4){++pureHigh[w];heavy.push_back(m);continue;}
  Graph T;B picked=m;
  bool fo=knownForests.contains(m);
  if(fo){T=knownForests.at(m);++forestChecks;}
  else{
   if(!knownTrees.contains(picked)){picked=reverseMask(m);++reflection;}
   assert(knownTrees.contains(picked));
   const auto& spec=knownTrees.at(picked);
   T=markedTree(tree[spec.shape],spec);
   if(picked!=m)T=reversePorts(move(T));
  }
  measureTopology(T,w);
  const auto H=markedOld(base,m);
  Oracle O(H);assert(gains(O,ordered(profile(T))));directGain(H,T);
  ++positive[w];
  cout<<"direct "<<m<<" drop 2 source "<<picked<<" forest "<<fo<<" edges";
  for(auto[a,b]:T.edges)cout<<" "<<a<<"-"<<b;
  cout<<endl;
 }
 assert((earlier==array<int,7>{0,0,7,27,16,0,0}));
 assert((pureHigh==array<int,7>{0,0,0,0,6,5,0}));
 assert((positive==array<int,7>{1,10,22,10,0,0,0}));
 assert((heavy==vector<B>{449,480,736,864,928,960,484,496,962,968,992}));
 assert(reflection==9&&forestChecks==4);
 for(int w=0;w<=6;w++)cout<<"weight "<<w<<" older hex "<<earlier[w]<<" pure hex "<<pureHigh[w]<<" direct "<<positive[w]<<endl;
 cout<<"104 feasible masks; 50 earlier hex; 11 pure hex; 43 independent positive direct audits; 4 forests; 9 reflected; no search"<<endl;
}
