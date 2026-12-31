// Independent exhaustive comparison: direct 3^m edge labels vs parity-component criterion.
// C++17, standard library only.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
struct DSU {
 vector<int> p;
 DSU(int n):p(n){iota(p.begin(),p.end(),0);}
 int root(int x){return p[x]==x?x:p[x]=root(p[x]);}
 void join(int x,int y){x=root(x);y=root(y);if(x!=y)p[x]=y;}
};
void run(string name,int n,vector<pair<int,int>> e){
 const int m=e.size(),N=1<<n;
 vector<int> deg(n);
 for(auto [u,v]:e){deg[u]++;deg[v]++;}
 for(int z:deg)assert(z==3);
 vector<unsigned char> direct[2],pred[2];
 for(int g=0;g<2;g++){direct[g].assign(N*N,0);pred[g].assign(N*N,0);}
 // Encode boundary by parity mask p (low bit of each group element), q (high).
 for(int g=0;g<2;g++){
  vector<int> b(n);
  function<void(int)> rec=[&](int i){
   if(i==m){
    int p=0,q=0;
    for(int v=0;v<n;v++){p|=(b[v]&1)<<v;q|=((b[v]>>1)&1)<<v;}
    direct[g][p*N+q]=1;return;
   }
   auto [u,v]=e[i];
   for(int z=1;z<4;z++){
    if(g==0){b[u]^=z;b[v]^=z;}else{b[u]=(b[u]+z)%4;b[v]=(b[v]+4-z)%4;}
    rec(i+1);
    if(g==0){b[u]^=z;b[v]^=z;}else{b[u]=(b[u]+4-z)%4;b[v]=(b[v]+z)%4;}
   }
  };rec(0);
 }
 // Criterion: build F components and p mask; enumerate q masks satisfying each component.
 for(int f=0;f<(1<<m);f++){
  DSU d(n);int p=0;
  for(int i=0;i<m;i++)if((f>>i)&1){auto [u,v]=e[i];p^=(1<<u)|(1<<v);d.join(u,v);}
  vector<int> C(n);
  for(int v=0;v<n;v++)C[d.root(v)]|=1<<v;
  vector<int> masks;for(int z:C)if(z)masks.push_back(z);
  int q0=0,q1=0;
  for(int z:masks){
   int size=__builtin_popcount((unsigned)z),np=__builtin_popcount((unsigned)(p&z));
   assert(np%2==0);
   int anchor=z&(-z);
   if(size%2)q0|=anchor;
   if((size+np/2)%2)q1|=anchor;
  }
  // Each component's free q-toggle generators are two-bit flips (one anchor).
  vector<int> free;
  for(int z:masks){int a=z&(-z);for(int t=z^a;t;t&=t-1)free.push_back(a|(t&(-t)));}
  vector<int> shift={0};
  for(int x:free){int sz=shift.size();for(int j=0;j<sz;j++)shift.push_back(shift[j]^x);}
  for(int x:shift){pred[0][p*N+(q0^x)]=1;pred[1][p*N+(q1^x)]=1;}
 }
 for(int g=0;g<2;g++)assert(direct[g]==pred[g]);
 int wide=0;
 for(int p=0;p<N;p++)if(__builtin_popcount((unsigned)p)<=2 && __builtin_popcount((unsigned)p)%2==0){
  int h=p&(-p);
  for(int q=0;q<N;q++){assert(direct[0][p*N+q]==direct[1][p*N+(q^h)]);wide++;}
 }
 cout<<name<<": exact all-boundary agreement; Z2^2 "<<count(direct[0].begin(),direct[0].end(),1)
     <<", Z4 "<<count(direct[1].begin(),direct[1].end(),1)
     <<"; parity-slice comparisons "<<wide<<"\n";
}
int main(){
 run("K4",4,{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}});
 vector<pair<int,int>> e;for(int i=0;i<3;i++)for(int j=3;j<6;j++)e.push_back({i,j});
 run("K3,3",6,e);
 e.clear();for(int i=0;i<3;i++){e.push_back({i,(i+1)%3});e.push_back({i+3,(i+1)%3+3});e.push_back({i,i+3});}
 run("triangular prism",6,e);
 e.clear();for(int i=0;i<5;i++){e.push_back({i,(i+1)%5});e.push_back({i+5,(i+2)%5+5});e.push_back({i,i+5});}
 run("Petersen",10,e);
}
