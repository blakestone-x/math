#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=20,r=4,k=12;
constexpr uint32_t ALL=(1u<<n)-1;
using G=array<uint32_t,n>;
vector<uint32_t> candidates;
void add(G&g,int u,int v){g[u]|=1u<<v;g[v]|=1u<<u;}
bool edge(const G&g,int u,int v){return g[u]&(1u<<v);}
bool cds(const G&g,uint32_t S){
  uint32_t dom=S;
  for(uint32_t t=S;t;t&=t-1)dom|=g[__builtin_ctz(t)];
  if(dom!=ALL)return false;
  uint32_t seen=S&-S, frontier=seen;
  while(frontier){
    uint32_t t=frontier, next=0;
    for(;t;t&=t-1)next|=g[__builtin_ctz(t)];
    next&=S&~seen;
    seen|=next;frontier=next;
  }
  return seen==S;
}
uint32_t find_small(const G&g){
  // Any smaller CDS can be enlarged to size 11 by dominance and connectivity.
  for(auto S:candidates)if(cds(g,S))return S;
  return 0;
}
void printset(uint32_t S){for(int v=0;v<n;v++)if(S&(1u<<v))cout<<" "<<v;}
int main(){
  for(uint32_t S=1;S<=ALL;++S)if(__builtin_popcount(S)==k-1)candidates.push_back(S);
  assert(candidates.size()==167960);
  G base{};
  vector<int>C,I;uint32_t witness=0;
  for(int i=0;i<r;++i){
    int c=5*i,d=c+1,a=c+2,b=c+3,x=c+4;
    C.push_back(c);C.push_back(d);I.push_back(a);I.push_back(b);
    add(base,c,a);add(base,a,x);add(base,x,b);add(base,b,d);
    witness|=(1u<<c)|(1u<<a)|(1u<<x);
  }
  for(int u:C)for(int v:C)if(u<v)add(base,u,v);
  assert(cds(base,witness));assert(!find_small(base));
  cout<<"n "<<n<<" k "<<k<<"\n";
  cout<<"base exact: 167960 candidate subsets of size 11 checked\n";
  G g=base;int added=0;
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(!edge(g,u,v)){
    G h=g;add(h,u,v);if(!find_small(h)){g=h;added++;}
  }
  assert(cds(g,witness));assert(!find_small(g));
  for(int u:C)for(int v:C)if(u<v)assert(edge(g,u,v));
  for(int u:I)for(int v:I)if(u<v)assert(!edge(g,u,v));
  cout<<"added "<<added<<"\n";
  cout<<"clique";for(int v:C)cout<<" "<<v;cout<<"\n";
  cout<<"independent";for(int v:I)cout<<" "<<v;cout<<"\n";
  cout<<"CDS12";printset(witness);cout<<"\n";
  cout<<"edges\n";int ne=0;
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(edge(g,u,v)){cout<<u<<" "<<v<<"\n";ne++;}
  cout<<"missing-edge witnesses (u v: size11 CDS in G+uv)\n";int nm=0;
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(!edge(g,u,v)){
    G h=g;add(h,u,v);auto S=find_small(h);assert(S && cds(h,S));
    cout<<u<<" "<<v<<":";printset(S);cout<<"\n";nm++;
  }
  cout<<"PASS "<<ne<<" edges "<<nm<<" nonedges, all verified\n";
}

