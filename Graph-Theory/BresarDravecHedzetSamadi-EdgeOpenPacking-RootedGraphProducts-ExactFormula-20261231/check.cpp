#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Graph {
  int n; vector<unsigned> a;
  Graph(int n):n(n),a(n,0){}
  void edge(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
  unsigned all()const{return (1u<<n)-1;}
};
bool forest(const Graph &g,unsigned S,int& e,int& comps,int& singles){
  unsigned high=0; e=singles=0;
  for(int i=0;i<g.n;i++) if(S>>i&1){
    int d=__builtin_popcount(g.a[i]&S);e+=d;if(d>=2)high|=1u<<i;if(d==0)singles++;
  }
  for(int i=0;i<g.n;i++) if((high>>i&1)&&(g.a[i]&high))return false;
  e/=2;comps=__builtin_popcount(S)-e;return true;
}
int rho(const Graph &g,unsigned allowed){
  int best=0;
  for(unsigned S=allowed;;S=(S-1)&allowed){
    int e,k,s;
    if(forest(g,S,e,k,s)) best=max(best,e);
    if(!S)break;
  }
  return best;
}
int calc(const Graph &g,const Graph &h,int r){
  unsigned H=h.all();int A=rho(h,H^(1u<<r)),B=rho(h,H&~(h.a[r]|1u<<r)),C=rho(h,H),D=B;
  for(unsigned S=h.a[r];;S=(S-1)&h.a[r]){
    bool ind=true;unsigned closed=(1u<<r)|h.a[r]|S;
    for(int i=0;i<h.n;i++)if(S>>i&1){if(h.a[i]&S)ind=false;closed|=h.a[i];}
    if(ind)D=max(D,__builtin_popcount(S)+rho(h,H&~closed));
    if(!S)break;
  }
  int c=C-A,d=D-A,delta=0;
  assert(c>=0&&d<=c);
  if(A==B)assert(d>=0&&(c<=1||d==c));
  for(unsigned S=g.all();;S=(S-1)&g.all()){
    int e,k,s;
    if(forest(g,S,e,k,s)){
      int val=0;
      if(A>B||c==1&&d==0){if(e==0)val=c*s;}
      else if(c==0)val=e;
      else if(c==1)val=__builtin_popcount(S);
      else{
        bool matching=true;
        for(int i=0;i<g.n;i++)if((S>>i&1)&&__builtin_popcount(g.a[i]&S)>1)matching=false;
        if(matching)val=c*s+(c+1)*e;
      }
      delta=max(delta,val);
    }
    if(!S)break;
  }
  return g.n*A+delta;
}
Graph gen(int n,unsigned mask){Graph g(n);int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(mask>>k&1)g.edge(i,j);return g;}
Graph prod(const Graph&g,const Graph&h,int r){Graph p(g.n*h.n);for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.a[i]>>j&1)p.edge(i*h.n+r,j*h.n+r);for(int i=0;i<g.n;i++)for(int u=0;u<h.n;u++)for(int v=u+1;v<h.n;v++)if(h.a[u]>>v&1)p.edge(i*h.n+u,i*h.n+v);return p;}
int main(){
  long long cases=0;
  for(int n=0;n<=4;n++)for(int m=1;m<=4;m++)if(n*m<=12)
    for(unsigned i=0;i<(1u<<(n*(n-1)/2));i++)for(unsigned j=0;j<(1u<<(m*(m-1)/2));j++)for(int r=0;r<m;r++){
      Graph g=gen(n,i),h=gen(m,j),p=prod(g,h,r);assert(calc(g,h,r)==rho(p,p.all()));cases++;
    }
  cout<<"PASS "<<cases<<" rooted products; all labelled factor graphs on 0..4 and 1..4 vertices with product order <=12, every root.\n";
}
