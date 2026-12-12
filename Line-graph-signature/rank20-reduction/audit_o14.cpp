#include <array>
#include <bit>
#include <cstdint>
#include <cassert>
#include <fstream>
#include <iostream>
#include <string>
using namespace std;
using B=uint32_t;
int V(B x){return countr_zero(x);}
int main(int argc,char** argv){
 assert(argc==2);string k=argv[1];
 int n=(k=="nosquare"?9:(k=="6"?9:11));
 ifstream seed("seeds-"+k+".txt"),witness("endpoints-"+k+".bin",ios::binary);
 assert(seed&&witness);
 uint64_t cases=0;
 for(int ii=0;ii<n;ii++){
  int id;assert(seed>>id);assert(id>=0&&id<509);
  array<int,21> a,b;array<int,14> deg{};
  for(int j=0;j<21;j++){assert(seed>>a[j]>>b[j]);assert(a[j]>=0&&a[j]<b[j]&&b[j]<14);deg[a[j]]++;deg[b[j]]++;}
  for(int x:deg)assert(x==3);
  for(B m=0;m<(1u<<21);m++){
   if(popcount(m)!=12)continue;
   B endpoints=0;witness.read(reinterpret_cast<char*>(&endpoints),sizeof endpoints);
   assert(witness&&popcount(endpoints)==18&&!(endpoints>>26));
   array<B,26> adj{};
   int uu=14,edges=0;
   const auto edge=[&](int x,int y){
    if((endpoints&(1u<<x))&&(endpoints&(1u<<y))){
     assert(!(adj[x]&(1u<<y)));adj[x]|=1u<<y;adj[y]|=1u<<x;edges++;
    }
   };
   for(int j=0;j<21;j++)if(m&(1u<<j)){edge(a[j],uu);edge(uu,b[j]);uu++;}else edge(a[j],b[j]);
   assert(uu==26);
   B pending=endpoints;int components=0;
   while(pending){
    components++;B frontier=1u<<V(pending);pending^=frontier;
    while(frontier){B nb=adj[V(frontier)]&pending;frontier=(frontier&(frontier-1))|nb;pending^=nb;}
   }
   assert(edges==18-components);
   B unmatched=endpoints;
   while(unmatched){
    int x=-1;
    for(B cand=unmatched;cand;cand&=cand-1){int i=V(cand);B nbrs=adj[i]&unmatched;if(popcount(nbrs)==1){x=i;break;}}
    assert(x>=0);
    int y=V(adj[x]&unmatched);
    unmatched^=(1u<<x)|(1u<<y);
   }
   cases++;
  }
 }
 int extra;assert(!(seed>>extra));char ch;assert(!witness.get(ch));
 assert(cases==uint64_t(n)*293930);
 cout<<"Independent selected-endpoint audit: "<<cases<<" forests each with a perfect matching by leaf pairing.\n";
}
