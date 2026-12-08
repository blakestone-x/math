#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& a){int i=countr_zero(a);a&=a-1;return i;}
struct Graph{int n; vector<E> e;};
vector<uint32_t> visited(1<<19);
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
  assert(g.n<19);
  for(auto [a,b]:G.e){
   assert(a!=b&&!(adj[a]&bit(b)));
   adj[a]|=bit(b);adj[b]|=bit(a);
  }
  for(int i=0;i<P;i++){
   portNeighbor[i]=adj[i];
   assert(popcount(portNeighbor[i])==1&&!(portNeighbor[i]&(bit(P)-1)));
  }
  assert(++stamp!=0);
 }
 void finish(B used){
  if(visited[used]==stamp)return;
  visited[used]=stamp;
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


// Optional independent audit: all endpoint subsets, a separate memoized
// perfect-matching recurrence, and a fresh union-find per external state.
Profile<3> directProfile(const Graph& g){
 const B limit=bit(g.n);
 array<B,19> adj{};
 for(auto [a,b]:g.e){adj[a]|=bit(b);adj[b]|=bit(a);}
 vector<int8_t> possible(limit,-1);
 possible[0]=1;
 auto match=[&](auto&& self,B todo)->bool{
  if(possible[todo]>=0)return possible[todo];
  const B original=todo;
  int a=take(todo);
  for(B neigh=todo&adj[a];neigh;){
   int b=take(neigh);
   if(self(self,todo^bit(b))){possible[original]=1;return true;}
  }
  possible[original]=0;return false;
 };
 Profile<3> ans;
 for(B ends=0;ends<limit;ends++){
  int cardinal=popcount(ends);
  if(cardinal%2||!match(match,ends))continue;
  const B loc=ends&7u;
  for(B ex=0;ex<8;ex++)if(!(ex&loc)){
   const B selected=ends|ex;
   array<int,19> parent{};
   iota(parent.begin(),parent.end(),0);
   auto root=[&](int x){while(parent[x]!=x)x=parent[x];return x;};
   bool forest=true;
   for(auto [a,b]:g.e)if((selected&bit(a))&&(selected&bit(b))){
    const int x=root(a),y=root(b);
    if(x==y){forest=false;break;}
    parent[x]=y;
   }
   if(!forest)continue;
   B relation=0;int k=0;
   for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,k++)
    if((selected&bit(i))&&(selected&bit(j))&&root(i)==root(j))relation|=bit(k);
   auto& v=ans.at(ex,(loc<<3)|relation);
   v=max(v,int8_t(cardinal/2));
  }
 }
 return ans;
}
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
  const auto profile=Evaluator<3>(g).run();
  assert(profile.value==directProfile(g).value);
  rows.push_back(sparse(profile));
 }
 return rows;
}
struct Fixture{Graph base; vector<E> internal;};
Graph mark(const Fixture&row,B m){
 Graph g=row.base;
 for(int i=0;i<int(row.internal.size());i++){
  auto [a,b]=row.internal[i];
  if(m&bit(i)){g.e.emplace_back(a,g.n);a=g.n++;}
  g.e.emplace_back(a,b);
 }
 return g;
}

constexpr int n=14;
B g[24]{};
int degs[18]{};

struct Code {
 array<uint64_t,3> z{};
 bool operator==(const Code&) const=default;
 void set(int i) { z[i/64]|=uint64_t(1)<<(i%64); }
};
struct Hash {
 size_t operator()(const Code& c) const {
  uint64_t h=0x4aea92420ebf1b37ULL;
  for(auto z:c.z) {
   h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);
   h=(h^(h>>27))*0x94d049bb133111ebULL;
  }
  return h;
 }
};
int slot[18][18],order[18],pos[18];
unordered_set<Code,Hash> seen;
vector<vector<E>> seeds;
void addBfsRelabellings(int i,int next,B known) {
 if(i==n) {
  Code c;
  for(int a=0;a<n;a++) {
   B nv=g[a]&~(bit(a+1)-1);
   while(nv) c.set(slot[pos[a]][pos[take(nv)]]);
  }
  seen.insert(c);
  return;
 }
 assert(i<next);
 array<int,3> fresh{};
 int k=0;
 for(B z=g[order[i]]&~known;z;) fresh[k++]=take(z);
 B nk=known|g[order[i]];
 do {
  for(int j=0;j<k;j++) pos[fresh[j]]=next+j,order[next+j]=fresh[j];
  addBfsRelabellings(i+1,next+k,nk);
 } while(next_permutation(fresh.begin(),fresh.begin()+k));
}
void record() {
 Code c;
 vector<E> es;
 for(int i=0;i<n;i++){
  B m=g[i]&~(bit(i+1)-1);
  while(m){int j=take(m);es.emplace_back(i,j);c.set(slot[i][j]);}
 }
 assert(es.size()==size_t(3*n/2));
 if(seen.contains(c))return;
 seeds.push_back(es);
 for(int r=0;r<n;r++) {
  order[0]=r;pos[r]=0;
  addBfsRelabellings(0,1,bit(r));
 }
 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}
 B prohibited=bit(u)|g[u];
 
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))) {
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++)link(0,u);
 generate(1,2,4);
}

// Any 2-edge disconnect, including a bridge plus another edge, is forbidden.
bool threeEdgeConnected(const vector<E>& E){
 assert(E.size()==21);
 array<B,14> A{};
 for(auto [a,b]:E){A[a]|=bit(b);A[b]|=bit(a);}
 for(int i=0;i<21;i++){
  auto [a,b]=E[i];A[a]^=bit(b);A[b]^=bit(a);
  for(int j=i+1;j<21;j++){
   auto [c,d]=E[j];A[c]^=bit(d);A[d]^=bit(c);
   B reached=1,todo=1;
   while(todo){int x=take(todo);B more=A[x]&~reached;todo|=more;reached|=more;}
   if(reached!=bit(n)-1)return false;
   A[c]^=bit(d);A[d]^=bit(c);
  }
  A[a]^=bit(b);A[b]^=bit(a);
 }
 return true;
}

int main(int argc,char**argv){
 assert(argc<=2);
 const int stop=argc==2?stoi(argv[1]):10000;
 assert(stop>0);
 generateSeeds();
 cout<<"connected seed graphs "<<seeds.size()<<" BFS codes "<<seen.size()<<endl;
 assert(seeds.size()==509&&seen.size()==167234);
 array<vector<Sparse<3>>,7> stars;
 for(int q=4;q<=6;q++)stars[q]=modeStars(q);
 int three=0,rooted=0,audits=0;
 uint64_t tested[2]{},drop2[2]{},drop1[2]{},failed[2]{};
 for(int sid=0;sid<int(seeds.size());sid++){
  const auto& E=seeds[sid];
  if(!threeEdgeConnected(E))continue;
  if(three==stop)break;
  ++three;
  for(int r=0;r<n;r++){
   Fixture f;f.base.n=n+2;int t=0;
   auto idx=[&](int u){return u+(u<r?3:2);};
   for(auto [a,b]:E){
    if(a==r||b==r)f.base.e.emplace_back(t++,idx(a^b^r));
    else f.internal.emplace_back(idx(a),idx(b));
   }
   assert(t==3&&f.internal.size()==18);
   rooted++;
   for(int edge=-1;edge<18;edge++){
    B m=edge<0?0:bit(edge);const int w=bool(m);
    auto H=mark(f,m);
    const auto P=Evaluator<3>(H).run();
    if(r==0&&three%29==1&&(edge==-1||edge==(three/29)%18)){
     assert(P.value==directProfile(H).value);++audits;
    }
    const auto T=subsetMax(P);
    const int q=4+w;
    auto good=[&](int q){for(const auto&S:stars[q])if(gains(S,T))return true;return false;};
    tested[w]++;
    if(good(q))drop2[w]++;
    else if(good(q+1))drop1[w]++;
    else{
     failed[w]++;
     if(failed[0]+failed[1]<=12){
      cout<<"FAIL seed "<<sid<<" apex "<<r<<" internal edge "<<edge<<" units "<<w;
      for(auto [a,b]:E)cout<<" "<<a<<"-"<<b;
      cout<<endl;
     }
    }
   }
  }
 }
 cout<<"3-edge-connected seed graphs "<<three<<" rooted "<<rooted<<" profile audits "<<audits<<endl;
 for(int w=0;w<2;w++)cout<<"units "<<w<<" profiles "<<tested[w]<<" drop2 "<<drop2[w]<<" drop1 "<<drop1[w]<<" failed "<<failed[w]<<endl;
 if(argc==1){
  assert(three==341&&rooted==4774&&audits==24);
  assert(tested[0]==4774&&tested[1]==85932);
  assert(drop2[0]==tested[0]&&drop2[1]==tested[1]);
  assert(drop1[0]+drop1[1]+failed[0]+failed[1]==0);
 }
 return (failed[0]+failed[1])>0;
}
