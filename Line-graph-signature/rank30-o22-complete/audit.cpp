// Independent receipt/coverage audit: fixed-cardinality shores, split-edge counts,
// literal subdivided endpoints and degree peeling. No witness search or marking loop.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t; using W=uint64_t;
using Edge=pair<int,int>;
constexpr int N=22,M=33,H=11;
constexpr U B(int v){return U(1)<<v;}
constexpr W C(int v){return W(1)<<v;}
struct Seed{vector<Edge> e;array<U,N> a{};};
struct Row{int size,root,port;W ext;};
int main(int argc,char** argv){
 assert(argc==3);
 ifstream seeds(argv[1]),receipt(argv[2]); assert(seeds&&receipt);
 vector<Seed> gs; string s; getline(seeds,s);
 assert(s=="girth>=6 seeds 385 BFS codes 3850464");
 while(getline(seeds,s)){
   if(!s.starts_with("seed ")){
     assert(s=="girth 6 cut bins 0 0 0 385" && getline(seeds,s) && s=="eligible 385 masks-per-seed 1107568 eligible-masks 426413680" && !getline(seeds,s));
     break;
   }
   string lab,e,sep; int a,b,c; istringstream in(s); Seed g;
   assert(in>>lab>>a>>lab>>b>>lab>>c>>sep && a==int(gs.size()) && b==6 && c==4 && sep==":");
   while(in>>e){
     auto p=e.find('-'); int x=stoi(e.substr(0,p)),y=stoi(e.substr(p+1));
     assert(x>=0&&x<y&&y<N&&!(g.a[x]&B(y)));
     g.e.emplace_back(x,y);g.a[x]|=B(y);g.a[y]|=B(x);
   }
   assert(g.e.size()==M && is_sorted(g.e.begin(),g.e.end()));
   for(auto q:g.a)assert(popcount(q)==3);
   gs.push_back(g);
 }
 assert(gs.size()==385);
 map<pair<int,U>,Row> certs;
 while(getline(receipt,s)&&!s.starts_with("count ")){
   istringstream in(s);int id,k,root,p;U mask;W e;
   assert(in>>id>>mask>>k>>root>>p>>e);
   assert(0<=id&&id<int(gs.size())&&(k==11||k==12)&&popcount(mask)==k);
   assert(certs.emplace(make_pair(id,mask),Row{k,root,p,e}).second);
 }
 assert(s=="count 8 353 used-seeds 4 154 failures 0"&&certs.size()==361&&!getline(receipt,s));
 auto conn=[](const Seed&g,U a){
   U left=a;queue<int> q;
   int i=countr_zero(left);q.push(i);left^=B(i);
   while(!q.empty()){
     int u=q.front();q.pop();
     for(U t=g.a[u]&left;t;t&=t-1){int v=countr_zero(t);q.push(v);left^=B(v);}
   }
   return !left;
 };
 int counts[13]{},uses[13]{};
 for(int id=0;id<int(gs.size());id++){
   const auto& g=gs[id]; array<int,1<<H> lo{},hi{};bool used[13]{};
   for(U x=0;x<B(H);x++){
     int lc=0,hc=0;
     for(auto [u,v]:g.e){
       if(v<H)lc+=int(bool(x&B(u))&&bool(x&B(v)));
       if(u>=H)hc+=int(bool(x&B(u-H))&&bool(x&B(v-H)));
     }
     lo[x]=lc;hi[x]=hc;
   }
   for(int k:{11,12})for(U a=B(k)-1;a<B(N);){
     U aa=a&(B(H)-1),bb=a>>H;
     int inside=lo[aa]+hi[bb];
     for(U t=aa;t;t&=t-1)inside+=popcount((g.a[countr_zero(t)]>>H)&bb);
     if(inside==k+3&&conn(g,a)){
       auto it=certs.find({id,a});assert(it!=certs.end());
       const auto [rk,root,p,ext]=it->second;
       assert(rk==k && root>=0 && root<N && (a&B(root)) && p>=0 && p<N && !(a&B(p))
           && (g.a[p]&a)==B(root) && popcount(ext)==14-k && (ext>>M)==0);
       certs.erase(it);counts[k]++;used[k]=true;
       // Build literal proxy with *all* internal links subdivided. Verify a
       // separate DFS tree matched toward its root, exterior exact edge list.
       array<W,N+M> adj{}; array<array<int,N>,N> ix{};
       auto add=[&](int u,int v){adj[u]|=C(v);adj[v]|=C(u);};
       for(int j=0;j<M;j++){
         auto [u,v]=g.e[j];ix[u][v]=ix[v][u]=j;
         if((a&B(u))&&(a&B(v))){add(u,N+j);add(N+j,v);}else add(u,v);
       }
       W selected=0;int chosen=0;
       auto match=[&](int u,int v){W z=C(u)|C(v);assert((adj[u]&C(v))&&!(selected&z));selected|=z;chosen++;};
       vector<int> st{root};U seen=B(root);
       while(!st.empty()){
         int u=st.back();st.pop_back();
         for(U t=g.a[u]&a&~seen;t;t&=t-1){
           int v=countr_zero(t);seen|=B(v);st.push_back(v);match(v,N+ix[u][v]);
         }
       }
       assert(seen==a);
       match(root,p);
       for(W t=ext;t;t&=t-1){auto [u,v]=g.e[countr_zero(t)];assert(!(a&(B(u)|B(v))));match(u,v);}
       assert(chosen==14&&popcount(selected)==28);
       W todo=selected;
       while(todo){
         W peel=0;
         for(W t=todo;t;t&=t-1){int u=countr_zero(t);if(popcount(adj[u]&todo)<=1)peel|=C(u);}
         assert(peel);todo&=~peel;
       }
     }
     // Gosper successor: all and only k-bit masks.
     U low=a&-a,b=a+low;
     a=b+(((b^a)>>2)/low);
   }
   for(int k:{11,12})uses[k]+=used[k];
 }
 assert(certs.empty()&&counts[11]==8&&counts[12]==353&&uses[11]==4&&uses[12]==154);
 cout<<"independent covered 8 353 used-seeds 4 154 literal DFS tree/leaf peeling passed 361\n";
}
