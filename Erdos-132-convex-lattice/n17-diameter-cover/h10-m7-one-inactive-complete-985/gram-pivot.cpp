// Exact evaluation-rank certificate for planar Gram minors.
// Input: N number_of_patterns; then N(N-1)/2 ranks in lex edge order per pattern.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int P=1009;
int inv(int a){int r=1; for(int e=P-2;e;e>>=1,a=(a*a)%P)if(e&1)r=r*a%P;return r;}
int main(int argc,char** argv){
 int anchor=argc>=2?stoi(argv[1]):0;
 if(argc>=3)P=stoi(argv[2]);
 assert(P>=5&&P<=10007);
 int n,b; cin>>n>>b; assert(n>=4&&n<=16&&anchor>=0&&anchor<n);
 vector<array<int,3>> tri;
 for(int i=0;i<n-1;i++)for(int j=i+1;j<n-1;j++)for(int k=j+1;k<n-1;k++)tri.push_back({i,j,k});
 for(int q=0;q<b;q++){
  vector<vector<int>> r(n,vector<int>(n));set<int> ks;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){bool got=bool(cin>>r[i][j]);assert(got&&r[i][j]>=1&&r[i][j]<=8);ks.insert(r[i][j]);r[j][i]=r[i][j];}
  vector<int> w(ks.begin(),ks.end()), inds;
  for(int i=0;i<n;i++)if(i!=anchor)inds.push_back(i);
  vector<vector<int>> dom;
  for(int i:w)for(int j:w)if(i<=j)for(int k:w)if(j<=k){
   vector<int>a(9);a[i]++;a[j]++;a[k]++;dom.push_back(a);
  }
  int d=dom.size();
  vector<vector<vector<int>>> g(n-1,vector<vector<int>>(n-1,vector<int>(d)));
  for(int i=0;i<n-1;i++)for(int j=0;j<n-1;j++)for(int s=0;s<d;s++)g[i][j][s]=dom[s][r[anchor][inds[i]]]+dom[s][r[anchor][inds[j]]]-dom[s][r[inds[i]][inds[j]]];
  vector<vector<int>> basis(d); vector<pair<int,int>> cert; int rank=0,used=0;
  // For a planar realization G has rank <=2; all selected mixed 3x3 minors vanish.
  for(size_t i=0;i<tri.size()&&rank<d;i++)for(size_t j=i;j<tri.size()&&rank<d;j++){
   auto [l,m,n0]=tri[i];auto [x,y,z]=tri[j];
   vector<int> h(d);
   for(int s=0;s<d;s++){
    int a=g[l][x][s],b0=g[l][y][s],c=g[l][z][s],e=g[m][x][s],f=g[m][y][s],t=g[m][z][s],u=g[n0][x][s],v=g[n0][y][s],w0=g[n0][z][s];
    int det=(a*(f*w0-t*v)-b0*(e*w0-t*u)+c*(e*v-f*u))%P;
    h[s]=det<0?det+P:det;
   }
   int i0=int(i),j0=int(j);
   used++;
   for(int i=0;i<d;i++){
    int a=h[i];if(!a)continue;
    if(basis[i].empty()){
     int x=inv(a);assert(a*x%P==1);
     for(int j=i;j<d;j++)h[j]=x*h[j]%P;
     basis[i].swap(h); rank++; cert.emplace_back(i0,j0); break;
    }
    for(int j=i;j<d;j++){
     int x=(h[j]-a*basis[i][j])%P;h[j]=x<0?x+P:x;
    }
   }
  }
  cout<<q<<" "<<rank<<" "<<d<<" "<<used;
  if(argc>3)for(auto [i,j]:cert)cout<<" "<<i<<" "<<j;
  cout<<"\n";
 }
}
