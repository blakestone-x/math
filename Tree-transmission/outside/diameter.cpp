// For each tail size k maximize D_k subject to diameter <= n-4.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;

constexpr int limit=111, M=limit/2, bad=-10000000;
using Table = array<array<int,M+1>,M+1>;
Table forest[5][M+1], branch[5][M+1], capped[limit];
void clear_table(Table &t) {for(auto &row:t) row.fill(bad);}

void join(Table& to,const Table& left,int i,const Table& right,int j,int m){
    for(int p=0;p<=min(m,i);++p)
    for(int q=0;q<=min(m,i-p);++q) {
        int x=left[p][q];if(x==bad) continue;
        for(int a=0;a<=min(m-p,j);++a)
        for(int b=0;b<=min(m-q,j-a);++b)
            to[a+p][b+q]=max(to[a+p][b+q],right[a][b]==bad ? bad : x+right[a][b]);
    }
}

void grow(Table& to,const Table& from,int s,int n){
    for(int p=0;p<s;++p)
    for(int q=0;q<s-p;++q) {
        int x=from[p][q];if(x==bad) continue;
        for(int w=-1;w<=1;++w) {
            int a=p+(w>0), b=q+(w<0);
            to[a][b]=max(to[a][b],x+(n-2*s)*(a-b));
        }
    }
}
vector<int> optima(int n){
    int m=n/2;
    for(int s=0;s<=m;++s)
    for(int d=0;d<=4;++d) {
        clear_table(forest[d][s]); clear_table(branch[d][s]);
        if(!s) {if(!d) forest[d][s][0][0]=0; continue;}
        grow(branch[d][s],forest[d][s-1],s,n);
        forest[d][s]=branch[d][s];
        for(int i=1;2*i<=s;++i) {
            int j=s-i;
            join(forest[d][s],forest[max(0,d-j)][i],i,forest[max(0,d-i)][j],j,m);
        }
    }
    vector<int> ans(m+1,bad);
    for(int h=(n-3)/2;h<=m;++h) {
        // One branch of height <= h, all others of height <= n-4-h.
        int cap=n-4-h;
        for(int s=0;s<=n-2;++s) {
            if(s<=m){capped[s]=forest[max(0,s-cap)][s];continue;}
            clear_table(capped[s]);
            for(int i=1;i<=m;++i)
                join(capped[s],branch[max(0,i-cap)][i],i,capped[s-i],s-i,m);
        }
        for(int i=1;i<=m;++i) {
            auto& x=branch[max(0,i-h)][i];
            auto& y=capped[n-1-i];
            for(int k=1;k<=m;++k)
            for(int a=0;a<=min(k,i);++a)
            for(int b=0;b<=min(k-1,i-a);++b)
                ans[k]=max(ans[k],x[a][b]==bad || y[k-a][k-1-b]==bad ? bad : x[a][b]+y[k-a][k-1-b]);
        }
    }
    return ans;
}
int main(int argc,char** argv){
    for(int n=7;n<=(argc==2?min(limit,stoi(argv[1])):limit);++n) {
        auto ans=optima(n);
        cout<<n;
        for(int k=1;k<=n/2;++k) {
            if(ans[k]<0) throw logic_error("missing optimum");
            int path=(n-k)*(k*k/4)+k*((n-k)*(n-k)/4);
            cout<<' '<<path-ans[k];
        }
        cout<<endl;
    }
}
