// An independent decision algorithm for any simple graph, no cograph assumptions.
// roots[S] lists roots of trees on S whose descendant cuts (excluding S)
// all have size at most k, measured in the original graph.
#include <bits/stdc++.h>
using namespace std;
const int MAXN=16, M=1<<MAXN;
int g[MAXN], roots[M], cutsize[M], nbr[M], n, full;
bool feasible(int k){
    for(int S=1;S<=full;S++){
        if((S&(S-1))==0){roots[S]=S; continue;}
        int ans=0;
        // Exactly one orientation of each split has the high bit in U.
        for(int U=(S-1)&S; U>(S^U); U=(U-1)&S){
            int W=S^U;
            if(cutsize[U]<=k) ans|=roots[W]&nbr[roots[U]];
            if(cutsize[W]<=k) ans|=roots[U]&nbr[roots[W]];
            if(ans==S) break;
        }
        roots[S]=ans;
    }
    return roots[full]!=0;
}
int main(){
    ios::sync_with_stdio(false);
    int k;
    long long total=0;
    while(cin>>n>>k){
        assert(n>=1 && n<=MAXN);
        full=(1<<n)-1;
        for(int i=0;i<n;i++){cin>>g[i]; assert(cin && !(g[i]&(1<<i)));}
        for(int S=1;S<=full;S++){
            int x=__builtin_ctz(S), W=S&(S-1);
            nbr[S]=nbr[W]|g[x];
            cutsize[S]=cutsize[W]+__builtin_popcount(g[x])-2*__builtin_popcount(g[x]&W);
        }
        if(!feasible(k)||(k>0 && feasible(k-1))){
            cerr<<"FAIL n="<<n<<" K="<<k<<" graph ";
            for(int i=0;i<n;i++) cerr<<g[i]<<" ";
            cerr<<endl;return 1;
        }
        total++;
    }
    cout<<"exact DP checks passed for "<<total<<" graphs"<<endl;
}
