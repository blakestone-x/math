#include <vector>
#include <iostream>
using namespace std;
int main(){const int N=1500,M=15;vector<vector<int>> C(N+1,vector<int>(N+1));for(int n=0;n<=N;n++){C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=(C[n-1][k-1]+C[n-1][k])%M;}
vector<vector<vector<int>>>B(3,vector<vector<int>>(N+1,vector<int>(N+1)));for(auto &b:B)b[0][0]=1;
vector<vector<int>>G(4,vector<int>(N+1));vector<int>E(N+1);E[0]=1;
for(int n=1;n<=N;n++){
G[0][n]=(n*E[n-1])%M;
for(int level=0;level<3;level++){
 auto &b=B[level];auto &g=G[level];b[n][1]=g[n];b[n][n]=1;
 for(int k=2;k<n;k++){long long v=0;for(int j=1;j<=n-k+1;j++)v+=C[n-1][j-1]*g[j]*b[n-j][k-1];b[n][k]=v%M;}
 long long v=0;for(int k=1;k<=n;k++)v+=G[0][k]*b[n][k];G[level+1][n]=v%M;
}
long long v=0;for(int k=1;k<=n;k++)v+=C[n-1][k-1]*G[3][k]*E[n-k];E[n]=v%M;
if(G[0][n]%5==3)cout<<"MOD5FAIL "<<n<<" "<<G[0][n]<<endl;
int tar[6]={0,1,2,0,1,1};if(G[0][n]%3!=tar[n%6])cout<<"MOD3FAIL "<<n<<" "<<G[0][n]<<endl;
if(n<=20||n%100==0)cout<<"TERM "<<n<<" "<<G[0][n]<<endl;
}
}
