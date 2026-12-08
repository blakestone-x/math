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

Graph modePath(int q){
 assert(q>=1);
 Graph g{2,{}};
 int a=0;
 for(int i=0;i<q;i++){g.e.emplace_back(a,g.n);a=g.n++;}
 g.e.emplace_back(a,1);
 return g;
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

int main(int argc,char**argv){
 assert(argc==4);
 int n=stoi(argv[1]),cap=stoi(argv[2]);
 assert((n==4||n==6||n==8||n==10||n==12)&&cap>=0&&cap<=8&&n+2+cap<=19);
 auto seeds=getSeeds(argv[3],n);
 array<Sparse<2>,16> paths;
 for(int q=1;q<=n/2+cap+1;q++)paths[q]=sparse(Evaluator<2>(modePath(q)).run());
 uint64_t tested=0,drop2=0,drop1=0,failed=0,rooted=0,simple=0;
 for(int sid=0;sid<int(seeds.size());sid++){
  const auto& E=seeds[sid];
  const bool isSimple=set<pair<int,int>>(E.begin(),E.end()).size()==E.size();
  simple+=isSimple;
  for(int r=0;r<int(E.size());r++){
   Fixture f;
   set<pair<int,int>> uniq;f.base.n=n+2;
   f.base.e={{0,E[r].first+2},{1,E[r].second+2}};
   for(int k=0;k<int(E.size());k++)if(k!=r){
    uniq.insert(E[k]);f.internal.emplace_back(E[k].first+2,E[k].second+2);
   }
   if(uniq.size()!=f.internal.size())continue;
   rooted++;
   masks(f.internal.size(),cap,[&](B m,int w){
    auto H=mark<2>(f,m);
    const auto T=subsetMax(Evaluator<2>(H).run());
    int q=n/2+w-2;
    bool a=q>=1&&gains(paths[q],T),b=!a&&gains(paths[q+1],T);
    tested++;
    if(a)drop2++;else if(b)drop1++;
    else{
     failed++;
     if(failed<=12)cout<<"FAIL seed "<<sid<<" root "<<r<<" mask "<<m<<" units "<<w<<endl;
    }
   });
  }
 }
 if(n==4&&cap==7)assert(seeds.size()==2&&simple==1&&rooted==6&&tested==192&&drop2==186&&drop1==6&&failed==0);
 if(n==12&&cap==2)assert(seeds.size()==365&&simple==81&&rooted==1668&&tested==256872&&drop2==256872&&drop1==0&&failed==0);
 cout<<"ports 2 completion "<<n<<" cap "<<cap<<" seeds "<<seeds.size()<<" simple "<<simple<<" rooted "<<rooted
     <<" profiles "<<tested<<" drop2 "<<drop2<<" drop1 "<<drop1<<" failed "<<failed<<endl;
 return failed!=0;
}
