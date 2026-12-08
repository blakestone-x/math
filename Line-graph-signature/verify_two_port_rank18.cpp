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
using Profile=array<array<int,8>,4>;
struct Graph {int n=2;vector<Edge> e;};
struct Dsu {
 int p[22]; Dsu(int n){iota(p,p+n,0);}
 int find(int x){while(p[x]!=x)x=p[x];return x;}
 bool join(int u,int v){u=find(u);v=find(v);if(u==v)return false;p[v]=u;return true;}
};
struct Evaluator{
 vector<unsigned> adj; vector<unsigned char> seen;
 const Graph&g;
 Profile P;
 explicit Evaluator(const Graph&in):adj(in.n),seen(1u<<in.n),g(in){
   for(auto&row:P)row.fill(-100);
   for(auto [u,v]:g.e){adj[u]|=1u<<v;adj[v]|=1u<<u;}
 }
 void dfs(unsigned free,unsigned used){
   if(free){
     const int u=__builtin_ctz(free);free^=1u<<u;
     dfs(free,used);
     for(unsigned b=(free&adj[u]);b;b&=b-1){
       const unsigned bit=b&-b;
       dfs(free^bit,used|(1u<<u)|bit);
     }
     return;
   }
   if(seen[used])return;
   seen[used]=1;
   const int size=__builtin_popcount(used)/2, p=used&3;
   for(int ext=0;ext<4;ext++)if(!(ext&p)){
     const unsigned s=used|unsigned(ext);
     Dsu uf(g.n);bool good=true;
     for(auto [u,v]:g.e)if((s>>u&1u)&&(s>>v&1u)&&!uf.join(u,v)){good=false;break;}
     if(!good)continue;
     const bool connected=(s&3u)==3u&&uf.find(0)==uf.find(1);
     int& z=P[ext][2*p+connected];
     z=max(z,size);
   }
 }
 Profile evaluate(){dfs((1u<<g.n)-1,0);return P;}
};
int transfer(const Profile& old,const Profile& newer){
 int delta=100;
 for(int ext=0;ext<4;ext++)for(int a=0;a<8;a++)if(old[ext][a]>=0){
    int best=-100;
    for(int b=0;b<8;b++)
      if(((b>>1)&~(a>>1))==0&&(!(b&1)||(a&1)))
        best=max(best,newer[ext][b]);
    delta=min(delta,best-old[ext][a]);
 }
 return delta;
}
Graph path(int count){
 Graph G;int u=0;
 for(int t=0;t<count;t++){G.e.emplace_back(u,G.n);u=G.n++;}
 G.e.emplace_back(u,1);
 return G;
}
Graph insert(const vector<Edge>& seed,int n,int at,unsigned subdivide){
 Graph G;G.n=n+2;auto [a,b]=seed[at];
 G.e.emplace_back(0,a+2);G.e.emplace_back(1,b+2);
 int i=0;
 for(int j=0;j<int(seed.size());j++)if(j!=at){
   auto [u,v]=seed[j];u+=2;v+=2;
   if(subdivide>>i&1u){G.e.emplace_back(u,G.n);u=G.n++;}
   G.e.emplace_back(u,v);i++;
 }
 return G;
}
int main(int argc,char**argv){
 assert(argc==4);const int n=stoi(argv[1]),cap=stoi(argv[2]);assert(n==4||n==6||n==8||n==10);
 vector<Profile> old;
 for(int k=0;k<=12;k++)old.push_back(Evaluator(path(k)).evaluate());
 ifstream file(argv[3]);assert(file);
 string l;
 long long total=0,via14=0,via15=0,fail=0,rooted=0,seeds=0;
 while(getline(file,l)){
   if(l.rfind("seed ",0)!=0)continue;
   const size_t q=l.find(" : ");assert(q!=string::npos);
   istringstream s(l.substr(q+3));vector<Edge>E;string xy;
   while(s>>xy){size_t k=xy.find('-');assert(k!=string::npos);E.emplace_back(stoi(xy.substr(0,k)),stoi(xy.substr(k+1)));}
   assert(E.size()==size_t(3*n/2));seeds++;
   for(int link=0;link<int(E.size());link++){
     set<Edge> S;for(int j=0;j<int(E.size());j++)if(j!=link)S.insert(E[j]);
     if(S.size()+1!=E.size())continue;
     rooted++;
     for(unsigned mask=0;mask<(1u<<(E.size()-1));mask++){
       const int units=__builtin_popcount(mask);
       if(units>cap)continue;
       const int k=n/2+units-2;
       const Profile P=Evaluator(insert(E,n,link,mask)).evaluate();
       total++;
       if(k>=1&&transfer(old[k],P)>=1)via14++;
       else if(transfer(old[k+1],P)>=1)via15++;
       else {fail++;if(fail<=10){cout<<"FAIL seed "<<seeds-1<<" link "<<link<<" mask "<<mask<<" q="<<k; if(k>=1)cout<<" d14="<<transfer(old[k],P);cout<<" d15="<<transfer(old[k+1],P)<<endl;}}
     }
   }
 }
 cout<<"n="<<n<<" cap="<<cap<<" seeds="<<seeds<<" rooted="<<rooted<<" profiles="<<total<<" drop2="<<via14<<" drop1="<<via15<<" failed="<<fail<<endl;
 struct Fixture { int n, cap; long long seeds, rooted, total, r14, r15; };
 const Fixture fixtures[]={
   {4,7,2,6,192,186,6},
   {6,7,5,20,5100,5100,0},
   {8,3,16,68,15776,15776,0},
   {10,2,66,306,32436,32436,0},
   {6,8,5,20,5120,5120,0},
   {8,7,16,68,123488,123488,0},
   {10,3,66,306,143820,143820,0}
 };
 for(const auto& f:fixtures)if(n==f.n&&cap==f.cap){
   assert(seeds==f.seeds&&rooted==f.rooted&&total==f.total);
   assert(via14==f.r14&&via15==f.r15&&fail==0);
 }
 return fail!=0;
}
