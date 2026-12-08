#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
using Profile=array<vector<pair<int,int>>,8>;
struct Graph {int n=3;vector<Edge> e;};
struct Dsu {
 int p[22];Dsu(int n){iota(p,p+n,0);}
 int rt(int u){while(p[u]!=u)u=p[u];return u;}
 bool join(int u,int v){u=rt(u);v=rt(v);if(u==v)return false;p[v]=u;return true;}
};
struct Evaluator {
 const Graph&G;vector<unsigned> adj;vector<unsigned char> seen;array<array<int,64>,8> rows;
 explicit Evaluator(const Graph& g):G(g),adj(g.n),seen(1u<<g.n){
  for(auto &r:rows)r.fill(-100);
  for(auto [u,v]:G.e){adj[u]|=1u<<v;adj[v]|=1u<<u;}
 }
 void dfs(unsigned free,unsigned used){
  if(free){
    const int u=__builtin_ctz(free);free^=1u<<u;
    dfs(free,used);
    for(unsigned a=free&adj[u];a;a&=a-1){const unsigned b=a&-a;dfs(free^b,used|(1u<<u)|b);}
    return;
  }
  if(seen[used])return;
  seen[used]=1;int s=__builtin_popcount(used)/2;
  for(int ext=0;ext<8;ext++)if(!(ext&used)){
    unsigned sel=used|ext;Dsu d(G.n);bool ok=true;
    for(auto [u,v]:G.e)if((sel>>u&1u)&&(sel>>v&1u)&&!d.join(u,v)){ok=false;break;}
    if(!ok)continue;
    unsigned key=(used&7u)<<3;int t=0;
    for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
      if((sel>>i&1u)&&(sel>>j&1u)&&d.rt(i)==d.rt(j))key|=1u<<t;
      t++;
    }
    rows[ext][key]=max(rows[ext][key],s);
  }
 }
 Profile run(){
  dfs((1u<<G.n)-1,0);Profile t;
  for(int i=0;i<8;i++)for(int k=0;k<64;k++)if(rows[i][k]>=0)t[i].emplace_back(k,rows[i][k]);
  return t;
 }
};
bool gain(const Profile&A,const Profile&B){
 for(int e=0;e<8;e++)for(auto[a,x]:A[e]){
  bool ok=false;for(auto[b,y]:B[e])if((b&~a)==0&&y>=x+1){ok=true;break;}
  if(!ok)return false;
 }
 return true;
}
vector<Profile> stars(int q){
 vector<Profile> ans;
 for(int a=0;a<=q;a++)for(int b=0;b<=q-a;b++){
  const int c=q-a-b;const int w[3]={a,b,c};
  Graph g;g.n=4;
  for(int j=0;j<3;j++){
   int u=j;for(int i=0;i<w[j];i++){g.e.emplace_back(u,g.n);u=g.n++;}
   g.e.emplace_back(u,3);
  }
  ans.emplace_back(Evaluator(g).run());
 }
 return ans;
}
int main(int argc,char**argv){
 assert(argc==4);const int n=stoi(argv[1]),cap=stoi(argv[2]);assert(n>=4&&n<=10&&n%2==0);
 array<vector<Profile>,12> St;
 ifstream file(argv[3]);assert(file);
 string l;long long seedCount=0,total=0,f14=0,f15=0,fail=0;
 while(getline(file,l)){
   if(l.rfind("seed ",0)!=0)continue;
   size_t pos=l.find(" : ");assert(pos!=string::npos);
   istringstream in(l.substr(pos+3));vector<Edge>P;set<Edge> unique;string s;
   while(in>>s){auto d=s.find('-');Edge e={stoi(s.substr(0,d)),stoi(s.substr(d+1))};P.push_back(e);unique.insert(e);}
   assert(P.size()==size_t(3*n/2));if(P.size()!=unique.size())continue;seedCount++;
   for(int omit=0;omit<n;omit++){
    vector<Edge>E;int toPort=0;Graph prefix;prefix.n=n+2;
    auto idx=[&](int x){return x+(x<omit?3:2);};
    for(auto [u,v]:P)
     if(u==omit||v==omit)prefix.e.emplace_back(toPort++,idx(u^v^omit));
     else E.emplace_back(idx(u),idx(v));
    assert(toPort==3);
    for(unsigned mask=0;mask<(1u<<E.size());mask++){
      int s=__builtin_popcount(mask);if(s>cap)continue;
      Graph g=prefix;
      for(int j=0;j<int(E.size());j++){
        auto [u,v]=E[j];if(mask>>j&1u){g.e.emplace_back(u,g.n);u=g.n++;}
        g.e.emplace_back(u,v);
      }
      const Profile Pm=Evaluator(g).run();total++;
      int q=(n-2)/2+s-2;bool ok=false;
      for(int rank=14;rank<=15;rank++,q++)if(q>=0){
        if(St[q].empty())St[q]=stars(q);
        for(const Profile&T:St[q])if(gain(T,Pm)){ok=true;break;}
        if(ok){if(rank==14)f14++;else f15++;break;}
      }
      if(!ok){fail++;if(fail<=10)cout<<"FAIL completed order="<<n<<" seed="<<seedCount-1<<" apex="<<omit<<" mask="<<mask<<" units="<<s<<"\n";}
    }
   }
 }
 cout<<"completed="<<n<<" cap="<<cap<<" simple seeds="<<seedCount<<" profiles="<<total<<" drop2="<<f14<<" drop1="<<f15<<" failed="<<fail<<endl;
 struct Fixture {int n,cap;long long seeds,total,r14,fail;};
 const Fixture fixture[]={{4,3,1,32,28,4},{6,6,2,768,768,0},{8,7,5,20080,20080,0},{10,3,18,53820,53820,0},{8,9,5,20480,20480,0},{10,4,18,142920,142920,0}};
 for(const auto& f:fixture)if(n==f.n&&cap==f.cap){
   assert(seedCount==f.seeds&&total==f.total&&f14==f.r14&&f15==0&&fail==f.fail);
 }

}
