// Enumerate affine tangent types with the same anchored masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
using namespace std;
using U=uint64_t;
U need[49][24],full[49],bycolor[7],step1[24][49],step2[24][49];
int xy(int x,int y){return (x+7)%7*7+(y+7)%7;}
struct Data {
 U adj[49];
};

bool clique(Data &G,U A,int k){
 if(__builtin_popcountll(A)<k)return false;
 if(k==1)return true;

 U W=A;
 for(int i=1;i<k;i++){
  for(U V=W;V;){
   int a=__builtin_ctzll(V);
   W^=1ull<<a;
   V=(V&(V-1))&~G.adj[a];
  }
  if(__builtin_popcountll(W)<k-i)return false;
 }
 while(W){
  int a=__builtin_ctzll(W);
  W&=W-1;
  if(clique(G,A&G.adj[a],k-1))return true;
  A^=1ull<<a;
 }
 return false;
}
unordered_map<int,int>memo;
bool ok(int x,int r){
 assert(4<=r&&r<=9);
 if(__builtin_popcount((unsigned)x)<=r)return false;
 if(memo.count(x)&&memo.at(x)<=r)return false;
 Data G{};
 for(int j=0;j<24;j++)if(x>>j&1)for(int i=0;i<49;i++)G.adj[i]|=step1[j][i]|step2[j][i];
 if((G.adj[0]>>7 & 1) && clique(G,G.adj[0]&G.adj[7],2*r))return true;
 memo[x]=r; return false;
}
int main(){
#ifdef NDEBUG
 return 2;
#endif
 for(int i=1;i<49;i++){
  int x=i/7,y=i%7;
  if(xy(-x,-y)<i)continue;
  int j=0;for(int z=1;z<i;z++)if(xy(-z/7,-z%7)>z)++j;
  int c=(x*x+y*y)%7,z=1;
  for(int a=0;a<7;a++)z=z*c%49;
  for(int t=1;t<49;t++){
   int a=t/7,b=t%7;
   int q=(z+14*y*(x*a+y*b))%49;
   need[t][j]=1ull<<q;full[t]|=need[t][j];bycolor[c]|=need[t][j];
  }
  for(int k=0;k<49;k++){
   step1[j][k]=1ull<<xy(k/7+x,k%7+y);step2[j][k]=1ull<<xy(k/7-x,k%7-y);
  }
 }
 int r,total=0,covered[19]={};U mask;
 while(cin>>r){
  cin>>mask; assert(cin&&r>=4&&r<=18);
  for(int t=1;t<49;t++){
   if((mask&full[t])==full[t]){
    ++covered[r];
    assert(r>=14&&__builtin_popcountll(full[t])==15);
    const int z=__builtin_popcountll(full[t]&bycolor[1]);
    assert(z==2||z==3);
    for(int c=1;c<=6;c++)
     assert(__builtin_popcountll(full[t]&bycolor[c])==((c==1||c==2||c==4)?z:5-z));
    continue;
   }
   if(r>=10)continue;  // a missing step allows at most 21 sites
   int bits=0;
   for(int j=0;j<24;j++)if(need[t][j]&mask)bits|=1<<j;
   assert(!ok(bits,r));
  }
  ++total;
 }
 assert(cin.eof());
 cout<<"affine masks "<<total<<" partial step survivors 0\n";
 for(int i=14;i<=18;i++)cout<<"full steps threshold "<<i<<" survivors "<<covered[i]<<"\n";
}
