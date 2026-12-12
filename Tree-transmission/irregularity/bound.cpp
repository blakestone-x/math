// C++17. Adapted from ../audit-tree.cpp. Choose a branching vertex as root.
// Every branch contributes its incoming edge. No centroid restriction here.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;

constexpr int limit=63, half=limit/2, bad=-100000000;
using Layer=array<array<int,half+1>,half+1>;
using Table=array<Layer,limit>;
Table F, pairForest, bigPair;

void clear_layer(Layer& x){ for(auto &row:x) row.fill(bad); }

void join(const Layer& left, int i, const Layer& right, int j, int m, Layer& out){
  for(int a=0;a<=min(m,i);++a)
    for(int b=0;b<=min(m,i-a);++b){
      int x=left[a][b];
      if(x==bad) continue;
      for(int c=0;c<=min(m-a,j);++c)
        for(int d=0;d<=min(m-b,j-c);++d)
          if(right[c][d]!=bad)
            out[a+c][b+d]=max(out[a+c][b+d],x+right[c][d]);
    }
}

// Direct distances. Each 'true' replaces an end path by two sibling leaves.
vector<int> scores(int n, bool left, bool right){
  vector<vector<int>> adj(n);
  for(int i=0;i<n-1;++i){
    int u=(i==n-2 && right)?n-3:i, v=(i==0 && left)?2:i+1;
    adj[u].push_back(v);
    adj[v].push_back(u);
  }
  vector<int> t;
  for(int i=0;i<n;++i){
    vector<int> q{i},d(n,-1);
    d[i]=0;
    int total=0;
    for(int j=0;j<n;++j){
      int v=q.at(j);
      total+=d[v];
      for(int w:adj[v]) if(d[w]<0){
        d[w]=1+d[v];
        q.push_back(w);
      }
    }
    t.push_back(total);
  }
  sort(t.begin(),t.end());
  vector<int> result{0};
  for(int k=1;k<=n/2;++k) result.push_back(result.back()+t[n-k]-t[k-1]);
  return result;
}

int main(){
  for(int n=13;n<=limit;n++){
    const int m=n/2;
    clear_layer(F[0]); F[0][0][0]=0;
    for(int s=1;s<n;s++){
      clear_layer(F[s]);
      // One branch from an arbitrary smaller forest.
      for(int a=0;a<=min(m,s);a++)
        for(int b=0;b<=min(m,s-a);b++){
          int score=F[s-1][a][b];
          if(a) score=max(score,F[s-1][a-1][b]);
          if(b) score=max(score,F[s-1][a][b-1]);
          if(score!=bad) F[s][a][b]=score+(n-2*s)*(a-b);
        }
      // Split into two forests. First require both to have order at least two.
      clear_layer(bigPair[s]);
      for(int i=2;2*i<=s;i++) join(F[i],i,F[s-i],s-i,m,bigPair[s]);
      pairForest[s]=bigPair[s];
      if(s>=2) join(F[1],1,F[s-1],s-1,m,pairForest[s]);
      for(int a=0;a<=m;a++)for(int b=0;b<=m;b++)
        F[s][a][b]=max(F[s][a][b],pairForest[s][a][b]);
    }
    Layer eligible;clear_layer(eligible);
    for(int i=1;i<=n-5;i++) join(F[i],i,bigPair[n-1-i],n-1-i,m,eligible);
    for(int i=2;2*i<=n-1;i++) join(pairForest[i],i,pairForest[n-1-i],n-1-i,m,eligible);
    const auto path=scores(n,false,false), both=scores(n,true,true);
    cout<<"n="<<n<<" gaps";
    for(int k=1;k<=m;k++){
      int optimum=max({eligible[k][k],eligible[k-1][k],eligible[k][k-1],both[k]});
      int gap=path[k]-optimum;
      int want=min(n-2,k*k/4+((n+k)%2?0:k/2));
      if(gap!=want) throw logic_error("incorrect gap");
      cout<<" "<<gap;
    }
    cout<<"\n";
  }
}
