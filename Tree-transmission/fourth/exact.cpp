// C++17. Maximize each tail difference with both sign quotas enforced.
// The root may be any branching vertex. No centroid condition is used.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;

constexpr int last=63, M=last/2, bad=-100000000;
using Grid=array<array<int,M+1>,M+1>;
using Table=array<Grid,last>;
Table allForest, several, split;
void clear_grid(Grid& x){for(auto& row:x) row.fill(bad);}

// Add a parent, with the incoming edge included.
void grow(Grid& out,const Grid& source,int s,int n) {
    int m=n/2;
    for(int a=0;a<=min(m,s-1);++a)
        for(int b=0;b<=min(m,s-1-a);++b) {
            int x=source[a][b];
            if(x==bad) continue;
            for(int w=-1;w<=1;++w) {
                int u=a+(w>0),v=b+(w<0);
                if(u<=m && v<=m)
                    out[u][v]=max(out[u][v],x+(n-2*s)*(u-v));
            }
        }
}

void join(Grid& out,const Grid& left,int s,const Grid& right,int t,int m) {
    for(int a=0;a<=min(m,s);++a)
        for(int b=0;b<=min(m,s-a);++b) {
            int x=left[a][b];
            if(x==bad) continue;
            for(int c=0;c<=min(m-a,t);++c)
                for(int d=0;d<=min(m-b,t-c);++d)
                    if(right[c][d]!=bad)
                        out[a+c][b+d]=max(out[a+c][b+d],x+right[c][d]);
        }
}

// All trees with at least four leaves. Choose a root of degree >=4,
// or a root of degree >=3 with another branching vertex below it.
vector<int> four(int n) {
    int m=n/2;
    for(int s=0;s<n;++s) {
        clear_grid(allForest[s]); clear_grid(several[s]); clear_grid(split[s]);
        if(s==0){allForest[0][0][0]=0; continue;}
        for(int j=1;2*j<=s;++j)
            join(several[s],allForest[j],j,allForest[s-j],s-j,m);
        allForest[s]=several[s];
        grow(allForest[s],allForest[s-1],s,n);
        // A single nonchain branch has a split at its root or lower.
        grow(split[s],several[s-1],s,n);
        grow(split[s],split[s-1],s,n);
    }
    Grid children;
    clear_grid(children);
    for(int i=2;i<=n-3;++i) {
        int j=n-1-i;
        if(i<=j) join(children,several[i],i,several[j],j,m);
        join(children,several[i],i,split[j],j,m);
    }
    vector<int> ans(m+1);
    for(int k=1;k<=m;++k)
        ans[k]=max({children[k][k],children[k][k-1],children[k-1][k]});
    return ans;
}

// Remaining competitors have three arms of lengths at least two.
// Use distances from each vertex along its own arm and the two other arms.
vector<int> tripod(int x,int y,int z) {
    auto tri=[](int j){return j*(j+1)/2;};
    int n=1+x+y+z;
    int center=tri(x)+tri(y)+tri(z);
    vector<int> tx{center};
    for(int a:{x,y,z}) for(int j=1;j<=a;++j)
        tx.push_back(tri(j)+tri(a-j)+(n-1-a)*j+center-tri(a));
    sort(tx.begin(),tx.end());
    vector<int> ans{0};
    for(int k=1;k<=n/2;++k)
        ans.push_back(ans.back()+tx[n-k]-tx[k-1]);
    return ans;
}

int main(){
    for(int n=12;n<=last;++n) {
        int m=n/2;
        auto best=four(n);
        for(int a=2;3*a<=n-1;++a)
            for(int b=a;2*b<=n-1-a;++b) {
                auto t=tripod(a,b,n-1-a-b);
                for(int k=1;k<=m;++k) best[k]=max(best[k],t[k]);
            }
        auto path=tripod(0,0,n-1);
        int total=0;
        cout<<"n="<<n<<" gaps";
        for(int k=1;k<=m;++k) {
            int d=path[k]-best[k];
            if(n>=17 && d<min(2*(k*k/4),2*n-12))
                throw logic_error("double-fork bound");
            if(n>=15 && k<=4 && d<vector<int>{0,0,4,6+n%2,12}[k])
                throw logic_error("route bound");
            cout<<' '<<d;
            total+=(2-(2*k==n))*d;
        }
        int margin=total-(n*n-9*n+22);
        cout<<" margin="<<margin<<'\n';
        if(n>=15 && margin<=0) throw logic_error("fork comparison");
    }
}
