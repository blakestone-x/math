#include <iostream>
#include <array>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
int main(){
 const int q=79,n=q+1;
 bool square[q]={}; for(int x=1;x<q;x++)square[x*x%q]=true;
 array<array<int,n>,n> H{};
 array<uint64_t,n> lo{},hi{};
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
   int v;
   if(i==0)v=1;
   else if(j==0)v=-1;
   else if(i==j)v=1;
   else v=square[(i-j+q)%q]?1:-1;
   H[i][j]=v;
   if(v<0){if(j<64)lo[i]|=1ULL<<j;else hi[i]|=1ULL<<(j-64);}
 }
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
   int x=0;for(int k=0;k<n;k++)x+=H[i][k]*H[j][k];
   assert(x==(i==j?n:0));
 }
 auto idx=[&](int a,int b,int c,int d){return ((a*n+b)*n+c)*n+d;};
 vector<int8_t> C(n*n*n*n);
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
   int corr=n-2*(__builtin_popcountll(lo[a]^lo[b]^lo[c]^lo[d])+__builtin_popcountll(hi[a]^hi[b]^hi[c]^hi[d]));
   C[idx(a,b,c,d)]=corr;
 }
 int64_t sum=0,count=0,pos=0,neg=0,zero=0;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++){
   int64_t z=int64_t(C[idx(b,c,d,e)])*C[idx(a,c,d,e)]*C[idx(a,b,d,e)]*C[idx(a,b,c,e)]*C[idx(a,b,c,d)];
   sum+=z; count++; if(z>0)pos++;else if(z<0)neg++;else zero++;
 }
 int64_t diag=1;for(int i=0;i<6;i++)diag*=n;
 int64_t numer=diag+120*sum;
 cout<<"Hadamard orthogonality PASS; n="<<n<<" five-subsets="<<count<<" products positive="<<pos<<" negative="<<neg<<" zero="<<zero<<"\n";
 cout<<"sum="<<sum<<" diagonal="<<diag<<" crown numerator="<<numer<<"\n";
 assert(numer<0);
}
