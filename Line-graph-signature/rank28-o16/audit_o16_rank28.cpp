#ifdef NDEBUG
#error "assertions required"
#endif
#include <array>
#include <bit>
#include <cstdint>
#include <cassert>
#include <fstream>
#include <iostream>
using namespace std;
using B=uint64_t;
int V(B x){return countr_zero(x);}
int main(int argc,char**argv){
 assert(argc==2);const int want=stoi(argv[1]);assert(want==1);
 ifstream seed("bridgeless-seeds.txt"),witness("endpoints.bin",ios::binary);
 assert(seed&&witness);
 uint64_t cases=0;
 for(int ii=0;ii<want;ii++){
  array<int,24> a,b;array<int,16> deg{};
  for(int j=0;j<24;j++){assert(seed>>a[j]>>b[j]);assert(a[j]>=0&&a[j]<b[j]&&b[j]<16);deg[a[j]]++;deg[b[j]]++;}
  for(int x:deg)assert(x==3);
  for(B m=(B(1)<<19)-1;m<(B(1)<<24);){
   B endpoints=0;witness.read(reinterpret_cast<char*>(&endpoints),sizeof endpoints);
   assert(witness&&popcount(endpoints)==26&&!(endpoints>>35));
   array<B,35> adj{};
   int uu=16,edges=0;
   const auto edge=[&](int x,int y){
    if((endpoints&(B(1)<<x))&&(endpoints&(B(1)<<y))){
     assert(!(adj[x]&(B(1)<<y)));adj[x]|=B(1)<<y;adj[y]|=B(1)<<x;edges++;
    }
   };
   for(int j=0;j<24;j++)if(m&(B(1)<<j)){edge(a[j],uu);edge(uu,b[j]);uu++;}else edge(a[j],b[j]);
   assert(uu==35);
   B pending=endpoints;int components=0;
   while(pending){
    components++;B frontier=B(1)<<V(pending);pending^=frontier;
    while(frontier){B nb=adj[V(frontier)]&pending;frontier=(frontier&(frontier-1))|nb;pending^=nb;}
   }
   assert(edges==26-components);
   B unmatched=endpoints;
   while(unmatched){
    int x=-1;
    for(B cand=unmatched;cand;cand&=cand-1){int i=V(cand);B nbrs=adj[i]&unmatched;if(popcount(nbrs)==1){x=i;break;}}
    assert(x>=0);
    int y=V(adj[x]&unmatched);
    unmatched^=(B(1)<<x)|(B(1)<<y);
   }
   cases++;
   B low=m&-m,carry=m+low;m=carry|(((carry^m)>>2)/low);
  }
 }
 int extra;assert(!(seed>>extra));char ch;assert(!witness.get(ch));
 assert(cases==uint64_t(want)*42504);
 cout<<"Independent selected-endpoint audit: "<<cases<<" forests each with a perfect matching by leaf pairing.\n";
}
