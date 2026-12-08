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
 assert(argc==5);const string key=argv[1];
 int lo=stoi(argv[2]),hi=stoi(argv[3]);uint64_t quota=stoull(argv[4]);
 assert(lo>=0&&lo<hi&&hi<=100000&&hi-lo<=600&&quota<=900000);
 ifstream input("scope-"+key+".txt"),witness("endpoints-"+key+".bin",ios::binary);
 assert(input&&witness);uint64_t done=0;
 for(int id=lo;id<hi;id++){
  int label,seed,count;B available,forced;assert(input>>label>>seed>>count>>available>>forced);assert(label==id&&count>0&&seed>=0&&seed<91763);
  array<B,30> f{};for(auto& z:f)assert(input>>z);
  array<int,30> a,b;array<int,20> deg{};
  for(int i=0;i<30;i++){assert(input>>a[i]>>b[i]);assert(0<=a[i]&&a[i]<b[i]&&b[i]<20);deg[a[i]]++;deg[b[i]]++;}
  for(int k:deg)assert(k==3);
  B prev=0;
  for(int z=0;z<count;z++){
   B m=0,endpoints=0;witness.read(reinterpret_cast<char*>(&m),sizeof m);witness.read(reinterpret_cast<char*>(&endpoints),sizeof endpoints);
   assert(witness&&m>prev&&!(m>>30)&&popcount(m)==9&&!(m&~(available|forced))&&(m&forced)==forced);prev=m;
   for(B q=m;q;q&=q-1)assert(!(f[V(q)]&m));
   assert(popcount(endpoints)==18&&!(endpoints>>29));
   array<B,29> adj{};int next=20,edges=0;
   auto edge=[&](int x,int y){if(((endpoints>>x)&1u)&&((endpoints>>y)&1u)){
    assert(!(adj[x]&(1u<<y)));adj[x]|=1u<<y;adj[y]|=1u<<x;edges++;
   }};
   for(int i=0;i<30;i++)if((m>>i)&1u){edge(a[i],next);edge(next,b[i]);next++;}else edge(a[i],b[i]);
   assert(next==29);
   B remain=endpoints;int components=0;
   while(remain){
    components++;B front=1u<<V(remain);remain^=front;
    while(front){B more=adj[V(front)]&remain;front=(front&(front-1))|more;remain^=more;}
   }
   assert(edges==18-components);
   B unmatched=endpoints;
   while(unmatched){
    int x=-1;
    for(B cand=unmatched;cand;cand&=cand-1){int i=V(cand);if(popcount(adj[i]&unmatched)==1){x=i;break;}}
    assert(x>=0); int y=V(adj[x]&unmatched);unmatched^=(1u<<x)|(1u<<y);
   }
   done++;
  }
 }
 int extra;char ch;assert(!(input>>extra)&&!witness.get(ch)&&done==quota);
 cout<<"Independent ordered-mask/endpoint audit: "<<done<<" forests each with a perfect matching by leaf pairing."<<endl;
}
