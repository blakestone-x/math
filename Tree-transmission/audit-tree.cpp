// Independent audit of the finite tree calculation. C++17.
// Root at a vertex with at least three neighbors, with unrestricted subtree sizes.
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;

constexpr int N=51, M=N/2;
constexpr int impossible=-100000000;
using Layer=array<array<int,M+1>,M+1>;
using DP=array<Layer,N>;
DP F, T, pairForest;

void join(const Layer& left, int i, const Layer& right, int j, int m, Layer& out){
  for(int a=0;a<=min(m,i);++a)
    for(int b=0;b<=min(m,i-a);++b){
      int x=left[a][b];
      if(x==impossible) continue;
      for(int c=0;c<=min(m-a,j);++c)
        for(int d=0;d<=min(m-b,j-c);++d)
          if(right[c][d]!=impossible)
            out[a+c][b+d]=max(out[a+c][b+d],x+right[c][d]);
    }
}
void clear_layer(Layer& x){for(auto& row:x)row.fill(impossible);}
// Spot-check the hitting-time gap on the path and on the indicated fork.
// For each target, work toward it along parent edges. A step from a subtree
// root to its parent costs 2*size-1 in expectation. This follows by first-step
// analysis: the cost is the degree plus the sum of the child-to-root costs.
long long hitting_index(int n, bool fork){
  vector<vector<int>> adj(n);
  for(int i=0;i<n-1;i++){
    const int j=(fork && i==0) ? 2 : i+1;
    adj[i].push_back(j);
    adj[j].push_back(i);
  }
  vector<vector<int>> hit(n,vector<int>(n,0));
  for(int t=0;t<n;t++){
    vector<int> order{t},parent(n,-1),size(n,1);
    for(int i=0;i<n;i++){
      int v=order.at(i);
      for(int w:adj[v]) if(w!=parent[v]){
        parent[w]=v;
        order.push_back(w);
      }
    }
    for(int i=n-1;i>0;i--) size[parent[order[i]]]+=size[order[i]];
    for(int i=1;i<n;i++){
      int v=order[i];
      hit[v][t]=hit[parent[v]][t]+2*size[v]-1;
    }
  }
  long long answer=0;
  for(int t=0;t<n;t++) for(int v=0;v<t;v++) answer+=max(hit[v][t],hit[t][v]);
  return answer;
}
int main(){
 for(int n=4;n<=N;n++){
   if(hitting_index(n,false)-hitting_index(n,true)!=2*n*n-13*n+25)
     throw logic_error("hitting-time gap");
   const int m=n/2;
   clear_layer(F[0]); F[0][0][0]=0;
   for(int s=1;s<n;s++){
      clear_layer(T[s]);
      // F[s-1] are all child forests of the new subtree root.
      for(int a=0;a<=min(m,s);a++)
        for(int b=0;b<=min(m,s-a);b++){
          int score=F[s-1][a][b];
          if(a) score=max(score,F[s-1][a-1][b]);
          if(b) score=max(score,F[s-1][a][b-1]);
          if(score!=impossible) T[s][a][b]=score+(n-2*s)*(a-b);
        }
      // Forest F[s] is either one tree or two nonempty forests.
      clear_layer(pairForest[s]);
      for(int i=1;2*i<=s;i++) join(F[i],i,F[s-i],s-i,m,pairForest[s]);
      for(int a=0;a<=m;a++)for(int b=0;b<=m;b++)
        F[s][a][b]=max(T[s][a][b],pairForest[s][a][b]);
   }
   // At least three children: split off a nonempty forest from two more.
   Layer three;clear_layer(three);
   for(int i=1;i<=n-3;i++) join(F[i],i,pairForest[n-1-i],n-1-i,m,three);
   cout<<"n="<<n<<" deficits";
   for(int k=1;k<=m;k++){
      int pathScore=0;
      for(int i=0;i<k;i++){
        auto h = [&](int p){return p*(p+1)/2+(n-p-1)*(n-p)/2;};
        pathScore+=h(i/2)-h((n-1-i)/2);
      }
      int optimum=max({three[k][k],three[k-1][k],three[k][k-1]});
      if(optimum==impossible) throw logic_error("unattainable");
      cout<<" "<<pathScore-optimum;
   }
   cout<<"\n";
 }
}
