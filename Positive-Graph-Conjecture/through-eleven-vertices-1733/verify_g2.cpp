#include <iostream>
#include <vector>
#include <utility>
#include <cassert>
#include <cstdint>
using namespace std;
int main(){
 const int q=17;
 bool sq[q]={};for(int x=1;x<q;x++)sq[x*x%q]=true;
 int W[q][q];for(int i=0;i<q;i++)for(int j=0;j<q;j++)W[i][j]=(i==j?0:sq[(i-j+q)%q]?1:-1);
 for(int i=0;i<q;i++)for(int j=0;j<q;j++)assert(W[i][j]==W[j][i]);
 vector<pair<int,int>> A;
 for(int i=0;i<q;i++)for(int j=i;j<q;j++)A.emplace_back(i,j);
 int n=A.size();vector<int64_t>L(n*n),P(n*n,0),Q(n*n);
 for(int i=0;i<n;i++){P[i*n+i]=1;auto [a,b]=A[i];for(int j=0;j<n;j++){auto[c,d]=A[j]; L[i*n+j]=int64_t(c==d?1:2)*W[a][c]*W[a][d]*W[b][c]*W[b][d];}}
 for(int step=0;step<5;step++){
  fill(Q.begin(),Q.end(),0);
  for(int i=0;i<n;i++)for(int k=0;k<n;k++)if(P[i*n+k])for(int j=0;j<n;j++)Q[i*n+j]+=P[i*n+k]*L[k*n+j];
  P.swap(Q);
 }
 int64_t tr=0;for(int i=0;i<n;i++)tr+=P[i*n+i];
 cout<<"pair states="<<n<<" trace="<<tr<<"\n";assert(tr==-95372720);
}
