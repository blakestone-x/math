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
 assert(k=="small"||k=="g6"||k=="square");int n=(k=="small"?48:k=="g6"?1:558);
 ifstream seed("scope-"+k+".txt"),witness("endpoints-"+k+".bin",ios::binary);
 assert(seed&&witness);
 uint64_t cases=0;
 for(int ii=0;ii<n;ii++){
  int id,want;assert(seed>>id>>want);assert(id>=0&&id<792);B banned=0;if(k=="square")assert(seed>>banned);array<B,24> f{};for(auto& z:f)assert(seed>>z);
  array<int,24> a,b;array<int,16> deg{};
  for(int j=0;j<24;j++){assert(seed>>a[j]>>b[j]);assert(a[j]>=0&&a[j]<b[j]&&b[j]<16);deg[a[j]]++;deg[b[j]]++;}
  for(int x:deg)assert(x==3);
  if(want==0)continue;
  uint64_t before=cases;
  for(B m=0;m<(1u<<24);m++){
   if(popcount(m)!=11||(m&banned))continue;
   bool ok=true;for(B z=m;z;z&=z-1)if(f[V(z)]&m){ok=false;break;}
   if(!ok)continue;
   B endpoints=0;witness.read(reinterpret_cast<char*>(&endpoints),sizeof endpoints);
   assert(witness&&popcount(endpoints)==18&&!(endpoints>>27));
   array<B,27> adj{};
   int uu=16,edges=0;
   const auto edge=[&](int x,int y){
    if((endpoints&(1u<<x))&&(endpoints&(1u<<y))){
     assert(!(adj[x]&(1u<<y)));adj[x]|=1u<<y;adj[y]|=1u<<x;edges++;
    }
   };
   for(int j=0;j<24;j++)if(m&(1u<<j)){edge(a[j],uu);edge(uu,b[j]);uu++;}else edge(a[j],b[j]);
   assert(uu==27);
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
  assert(cases-before==uint64_t(want));
 }
 int extra;assert(!(seed>>extra));char ch;assert(!witness.get(ch));
 assert(cases==(k=="small"?4978:k=="g6"?2496144:165279));
 cout<<"Independent selected-endpoint audit: "<<cases<<" forests each with a perfect matching by leaf pairing.\n";
}
