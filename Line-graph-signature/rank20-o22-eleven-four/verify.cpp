#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <sstream>
#include <string>
#include <vector>

using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& a){int i=countr_zero(a);a&=a-1;return i;}
struct Graph{int n; vector<E> e;};
vector<uint32_t> seen(1<<19);
uint32_t stamp=0;

template<int P>
struct Profile {
 static constexpr int F=P+P*(P-1)/2;
 static constexpr int K=1<<F;
 static constexpr int R=1<<P;
 array<int8_t,K*R> value{};
 Profile(){value.fill(-1);}
 int8_t& at(int e,int b){return value[e*K+b];}
};

template<int P>
struct Evaluator {
 Profile<P> out;
 const Graph& G;
 array<B,20> adj{};
 array<B,P> portNeighbor{};
 explicit Evaluator(const Graph&g):G(g){
  assert(g.n<=19);
  for(auto [a,b]:G.e){
   assert(a!=b&&!(adj[a]&bit(b)));
   adj[a]|=bit(b);adj[b]|=bit(a);
  }
  for(int i=0;i<P;i++){
   portNeighbor[i]=adj[i];
   assert(popcount(portNeighbor[i])==1&&!(portNeighbor[i]&(bit(P)-1)));
  }
  ++stamp;assert(stamp!=0);
 }
 void finish(B used){
  if(seen[used]==stamp)return;
  seen[used]=stamp;
  int v=popcount(used),edges=0,cc=0;
  // Unattached ports are isolated when externally selected.  Distinct
  // negative IDs keep their singleton components separate.
  int which[P];for(int i=0;i<P;i++)which[i]=-1-i;
  B left=used;
  while(left){
   B todo=bit(take(left)),comp=todo;
   while(todo){
    int u=take(todo);
    edges+=popcount(adj[u]&used);
    B hit=adj[u]&left;
    todo|=hit;comp|=hit;left^=hit;
   }
   for(int i=0;i<P;i++)if(comp&portNeighbor[i])which[i]=cc;
   cc++;
  }
  if(edges!=2*(v-cc))return;
  constexpr B all=bit(P)-1;
  B loc=used&all,feasible=all^loc;
  // Potential connectivity of every pair of selected boundary vertices.
  unsigned relation=0,k=0;
  for(int i=0;i<P;i++)for(int j=i+1;j<P;j++,k++)
   if(which[i]>=0&&which[i]==which[j])relation|=bit(k);
  for(B ex=feasible;;ex=(ex-1)&feasible){
   B sel=ex|loc;
   unsigned conn=0,k=0;
   for(int i=0;i<P;i++)for(int j=i+1;j<P;j++,k++)
    if((sel&bit(i))&&(sel&bit(j))&&(relation&bit(k)))conn|=bit(k);
   unsigned key=(loc<<(P*(P-1)/2))|conn;
   auto& z=out.at(ex,key);z=max(z,int8_t(v/2));
   if(!ex)break;
  }
 }
 void dfs(B free,B used){
  if(!free){finish(used);return;}
  int u=take(free);
  dfs(free,used);
  for(B z=free&adj[u];z;){int v=take(z);dfs(free^bit(v),used|bit(u)|bit(v));}
 }
 Profile<P> run(){dfs(bit(G.n)-1,0);return out;}
};

template<int P>
using Sparse=vector<pair<int,int>>;

template<int P>
Sparse<P> sparse(Profile<P> t){
 Sparse<P> out;
 for(int i=0;i<int(t.value.size());i++)if(t.value[i]>=0)out.emplace_back(i,t.value[i]);
 return out;
}

template<int P>
Profile<P> subsetMax(Profile<P> A){
 for(int row=0;row<Profile<P>::R;row++)
  for(int bitIndex=0;bitIndex<Profile<P>::F;bitIndex++)
   for(unsigned mask=0;mask<Profile<P>::K;mask++)if(mask&bit(bitIndex))
    A.at(row,mask)=max(A.at(row,mask),A.at(row,mask^bit(bitIndex)));
 return A;
}

template<int P>
bool gains(const Sparse<P>&S,const Profile<P>&T){
 for(auto [a,v]:S)if(T.value[a]<v+1)return false;
 return true;
}

vector<Sparse<3>> modeStars(int q){
 vector<Sparse<3>> rows;
 for(int a=0;a<=q;a++)for(int b=0;b<=q-a;b++){
  int w[3]={a,b,q-a-b};Graph g{4,{}};
  for(int j=0;j<3;j++){
   int u=j;
   for(int i=0;i<w[j];i++){g.e.emplace_back(u,g.n);u=g.n++;}
   g.e.emplace_back(u,3);
  }
  rows.push_back(sparse(Evaluator<3>(g).run()));
 }
 return rows;
}
struct Fixture{Graph base; vector<E> internal;};
template<int P>
Graph mark(const Fixture&row,B m){
 Graph g=row.base;
 for(int i=0;i<int(row.internal.size());i++){
  auto [a,b]=row.internal[i];
  if(m&bit(i)){g.e.emplace_back(a,g.n);a=g.n++;}
  g.e.emplace_back(a,b);
 }
 return g;
}
vector<vector<E>> getSeeds(const string& file,int n){
 vector<vector<E>> out;
 ifstream in(file);assert(in);
 for(string l;getline(in,l);){
  if(l.rfind("seed ",0)!=0)continue;
  size_t p=l.find(" : ");assert(p!=string::npos);
  istringstream s(l.substr(p+3));vector<E> e;
  for(string v;s>>v;){size_t q=v.find('-');assert(q!=string::npos);e.emplace_back(stoi(v.substr(0,q)),stoi(v.substr(q+1)));}
  assert(e.size()==size_t(3*n/2));
  out.push_back(move(e));
 }
 return out;
}
template<class F>
void masks(int edges,int cap,F f){
 unsigned limit=bit(edges);
 for(int w=0;w<=cap&&w<=edges;w++){
  if(!w){f(B(0),0);continue;}
  for(B b=bit(w)-1;b<limit;){
   f(b,w);
   B lo=b&-b,ri=b+lo;
   b=ri|(((ri^b)>>2)/lo);
  }
 }
}


Profile<3> independent(const Graph& G){
 Profile<3> out;
 array<B,19> adjacency{};
 for(auto[a,b]:G.e){assert(a>=0&&b>=0&&a<G.n&&b<G.n&&a!=b);adjacency[a]|=bit(b);adjacency[b]|=bit(a);}
 ++stamp;assert(stamp>0);
 auto leaves=[&](B used){
  if(seen[used]==stamp)return;
  seen[used]=stamp;B loc=used&7;
  for(B X=0;X<8;X++){
   if(X&loc)continue;
   B z=used|X;
   array<int,19> parent; iota(parent.begin(),parent.end(),0);
   auto rep=[&](int a){while(a!=parent[a])a=parent[a];return a;};
   bool forest=true;
   for(auto[a,b]:G.e)if((z&bit(a))&&(z&bit(b))){
    int u=rep(a),v=rep(b);
    if(u==v){forest=false;break;}
    parent[u]=v;
   }
   if(!forest)continue;
   int C=0,k=0;
   for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,k++)
    if((z&bit(i))&&(z&bit(j))&&rep(i)==rep(j))C|=bit(k);
   auto& val=out.at(X,(loc<<3)|C);val=max(val,int8_t(popcount(used)/2));
  }
 };
 auto walk=[&](auto&& self,B a,B used)->void{
  if(!a){leaves(used);return;}
  int h=31-countl_zero(a);a^=bit(h);
  for(B v=a&adjacency[h];v;){int y=take(v);self(self,a^bit(y),used|bit(h)|bit(y));}
  self(self,a,used);
 };
 walk(walk,bit(G.n)-1,0);return out;
}
int main(int argc,char**argv){
 assert(argc==2);
 vector<Sparse<3>> stars;
 for(int a=0;a<=7;a++)for(int b=0;b<=7-a;b++){
  Graph G{4,{}};
  int sizes[3]={a,b,7-a-b};
  for(int j=0;j<3;j++){
   int last=j;
   for(int h=0;h<sizes[j];h++){G.e.emplace_back(last,G.n);last=G.n++;}
   G.e.emplace_back(last,3);
  }
  auto T=Evaluator<3>(G).run();
  assert(T.value==independent(G).value);
  stars.push_back(sparse(T));
 }
 assert(stars.size()==36);
 int sid,r,n,id=-1,roots=0,active=0,cases=0,all=0,some=0,failed=0;uint64_t modes=0;
 ifstream in(argv[1]);assert(in);
 while(in>>sid>>r>>n){
  assert(sid>=0&&sid<365&&r>=0&&r<12&&sid*12+r>id&&n>=0&&n<=83);
  id=sid*12+r;roots++;active+=n>0;
  Fixture F;F.base.n=14;array<int,11> degree{};
  B portInside=0;
  for(int i=0;i<3;i++){int p;assert(in>>p&&p>=0&&p<11&&!(portInside&bit(p)));portInside|=bit(p);F.base.e.emplace_back(i,p+3);degree[p]++;}
  for(int j=0;j<15;j++){int a,b;assert(in>>a>>b&&a>=0&&a<b&&b<11);F.internal.emplace_back(a+3,b+3);degree[a]++;degree[b]++;}
  assert(is_sorted(F.internal.begin(),F.internal.end())&&adjacent_find(F.internal.begin(),F.internal.end())==F.internal.end());
  for(int d:degree)assert(d==3);
  set<B> visited;
  for(int j=0;j<n;j++){
   B m;assert(in>>m&&m<bit(15)&&popcount(m)==4&&visited.insert(m).second);
   Graph G=mark<3>(F,m);assert(G.n==18&&G.e.size()==22);
   auto A=Evaluator<3>(G).run();assert(A.value==independent(G).value);
   auto C=subsetMax(A);int test=0;
   for(auto& row:stars)test+=gains(row,C);
   modes+=test;cases++;all+=test==36;some+=test>0;
   if(!test){cout<<"FAIL "<<sid<<" "<<r<<" "<<m<<endl;failed++;}
  }
 }
 assert(in.eof()&&roots==268&&active==124&&cases==1912);
 cout<<"roots "<<roots<<" active "<<active<<" exact4 "<<cases<<" full-DSU "<<cases<<" 36-modes "<<all<<" at-least-one "<<some<<" failed "<<failed<<" passed-modes "<<modes<<endl;
}
