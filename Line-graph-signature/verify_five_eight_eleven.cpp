#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Bits=uint32_t;
using Edge=pair<int,int>;
constexpr int N=24;
int L[3]={5,8,11};
int S[3]={0,5,13};
int id[N];
int maxInternal[3];
array<Bits,N> G{};
vector<Edge> factor, chosen;
vector<Bits> third[3];
array<int,3> inside={};
long long checked=0,fail=0;
int cyc(int u,int add){int i=id[u];return S[i]+(u-S[i]+add+L[i])%L[i];}
void add(int u,int v){G[u]|=1u<<v;G[v]|=1u<<u;}
void drop(int u,int v){G[u]^=1u<<v;G[v]^=1u<<u;}
int dist(int u,int v){const int w=abs(u-v);return min(w,L[id[u]]-w);}
bool shortPath(int u,int v){
 Bits seen=1u<<u,front=seen;
 for(int i=0;i<3;i++){
   Bits next=0;
   for(Bits T=front;T;T&=T-1)next|=G[__builtin_ctz(T)];
   if(next>>v&1u)return true;
   front=next&~seen;seen|=next;
 }
 return false;
}
bool forest(Bits b){
 int par[N];iota(par,par+N,0);
 auto rt=[&](int u){while(par[u]!=u)u=par[u];return u;};
 for(Bits s=b;s;s&=s-1){
   int u=__builtin_ctz(s);
   for(Bits t=(s&~(1u<<u))&G[u];t;t&=t-1){
     int v=__builtin_ctz(t),i=rt(u),j=rt(v);
     if(i==j)return false;
     par[i]=j;
   }
 }
 return true;
}
Bits withAnchor(int u){
 Bits p=1u<<u;
 for(int j=0;j<L[id[u]]/3;j++){p|=1u<<cyc(u,2+3*j);p|=1u<<cyc(u,3+3*j);}
 return p;
}
bool verify(){
 for(auto [u,v]:chosen)if(id[u]!=id[v]){
   const int thirdCycle=3-id[u]-id[v];
   const Bits fixed=withAnchor(u)|withAnchor(v);
   for(Bits p:third[thirdCycle])if(forest(fixed|(p<<S[thirdCycle])))return true;
 }
 return false;
}
void scan(Bits free){
 if(!free){
  checked++;
  if(!verify()){fail++;if(fail<=5){cout<<"FAIL ";for(auto [u,v]:chosen)cout<<u<<"-"<<v<<" ";cout<<"\n";}}
  return;
 }
 const int u=__builtin_ctz(free);free^=1u<<u;
 for(Bits s=free;s;s&=s-1){
   const int v=__builtin_ctz(s);const bool internal=id[u]==id[v];
   if(internal&&(inside[id[u]]>=maxInternal[id[u]]||dist(u,v)<4))continue;
   if(shortPath(u,v))continue;
   if(internal)inside[id[u]]++;
   add(u,v);chosen.emplace_back(u,v);
   scan(free^(1u<<v));
   drop(u,v);chosen.pop_back();if(internal)inside[id[u]]--;
 }
}

bool canonical(Bits m,int n){
 for(int d=0;d<n;d++)for(int refl=0;refl<2;refl++){
  Bits b=0;
  for(int j=0;j<n;j++)if(m>>j&1u)b|=1u<<((d+(refl?-j:j)+n)%n);
  if(b<m)return false;
 }
 return true;
}
vector<Bits> masks(int n,int k){
 vector<Bits> out;
 for(Bits m=0;m<(1u<<n);m++)if(__builtin_popcount(m)==k&&!(m&((m<<1)|(m>>(n-1))))&&canonical(m,n))out.push_back(m);
 return out;
}
int main(int argc,char**argv){
 for(int c=0;c<3;c++)for(int j=0;j<L[c];j++)id[S[c]+j]=c;
 for(int c=0;c<3;c++){
   for(int j=0;j<L[c];j++)add(S[c]+j,cyc(S[c]+j,1));
   vector<Bits>& P=third[c];int pairs=L[c]/3;
   for(int i=0;i<pairs;i++)for(int j=i;j<pairs;j++)for(int a=0;a<L[c];a++){
     int x=a;Bits p=0;
     for(int t=0;t<pairs;t++){p|=1u<<(x%L[c]);p|=1u<<((x+1)%L[c]);x+=3+(t==i)+(t==j);}
     P.push_back(p);
   }
   sort(P.begin(),P.end());P.erase(unique(P.begin(),P.end()),P.end());
 }
 assert(third[0].size()==5&&third[1].size()==12&&third[2].size()==22);
 const vector<pair<Bits,Bits>> families=[](){
  vector<pair<Bits,Bits>> out;
  for(Bits v:masks(11,4))out.emplace_back(9u,v); // two units on the octagon at distance three
  for(Bits v:masks(11,5))out.emplace_back(1u,v);
  return out;
 }();
 const vector<pair<Bits,Bits>> expected={{9,85},{9,149},{9,165},{9,293},{1,341}};
 assert(families==expected);
 const long long fixture[]={1751880,1799040,1828000,1741440,1499160};
 for(size_t z=0;z<families.size();z++){
  if(argc>1&&stoi(argv[1])!=int(z))continue;
  const auto [a,b]=families[z];Bits free=31u|(((255u^a)<<5))|(((2047u^b)<<13));
  assert(__builtin_popcount(free)==18);
  for(int i=0;i<3;i++)maxInternal[i]=(__builtin_popcount(free&(((1u<<L[i])-1)<<S[i]))-4)/2;
  checked=fail=0;
  scan(free);
  assert(checked==fixture[z]&&fail==0);
  cout<<"family="<<z<<" octagon="<<a<<" hendecagon="<<b<<" checked="<<checked<<" unresolved="<<fail<<endl;
 }
}
