// C++17. Independent state partition at a centroid. Every proper
// subtree of a centroid has order at most floor(n/2).
#include <algorithm>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;

constexpr int bottom=-10000000;
struct Grid{
    int m;
    vector<int> g;
    explicit Grid(int half):m(half),g((m+1)*(m+1),bottom){}
    int& at(int p,int q){return g[p*(m+1)+q];}
    void raise(int p,int q,int score){
        if(p<=m && q<=m) at(p,q)=max(at(p,q),score);
    }
    void parent(Grid &forest,int coefficient){
        for(int p=0;p<=m;p++) for(int q=0;q<=m;q++){
            int x=forest.at(p,q);
            if(x==bottom) continue;
            for(int w=-1;w<=1;w++) raise(p+(w==1),q+(w==-1),x+(p-q+w)*coefficient);
        }
    }
    void sum(Grid &a,Grid &b){
        for(int i=0;i<=m;i++) for(int j=0;j<=m;j++){
            int x=a.at(i,j);
            if(x==bottom) continue;
            for(int p=0;p<=m-i;p++)for(int q=0;q<=m-j;q++){
                int y=b.at(p,q);
                if(y!=bottom) raise(i+p,j+q,x+y);
            }
        }
    }
};
int main(){
    for(int n=13;n<=63;n++){
        const int m=n/2;
        vector<Grid> c(n,Grid(m)), f=c, other=c, one=c, several=c, any=c;
        any[0].at(0,0)=0;
        for(int s=1;s<n-1;s++){
            if(s<=m){
                int slope=n-2*s;
                // A chain is a leaf or a parent above another chain.
                c[s].parent(s==1?any[0]:c[s-1],slope);
                f[s].parent(f[s-1],slope);
                other[s].parent(other[s-1],slope);
                // Exactly two singleton children initiate a terminal fork.
                (s==3?f[s]:other[s]).parent(several[s-1],slope);
                one[s].parent(any[s-1],slope);
            }
            for(int j=1;j<s && j<=m;j++) several[s].sum(one[j],any[s-j]);
            for(int p=0;p<=m;p++) for(int q=0;q<=m;q++)
                any[s].at(p,q)=max(one[s].at(p,q),several[s].at(p,q));
        }
        Grid good(m),final(m);
        for(int j=1;j<=m;j++){
            int r=n-1-j;
            good.sum(one[j],several[r]);  // degree at least three
            good.sum(other[j],one[r]);     // degree two, at least one other
            good.sum(f[j],f[r]);           // degree two, two terminal forks
        }
        final.parent(good,0);
        cout<<"n="<<n<<" gaps";
        for(int k=1;k<=m;k++){
            int path=(n-k)*(k*k/4)+k*((n-k)*(n-k)/4);
            int gap=path-final.at(k,k);
            if(gap!=min(n-2,k*k/4+((n+k)%2?0:k/2))) throw logic_error("incorrect gap");
            cout<<" "<<gap;
        }
        cout<<"\n";
    }
}
