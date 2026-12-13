// Independent recurrence using branch sizes at a centroid. Input diameter.txt.
#include <array>
#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
constexpr int N=111, M=N/2, inf=100000000;
using Grid=array<array<int,M+1>,M+1>;
Grid arms[M+1][4], woods[N], work;
void wipe(Grid& z){for(auto& row:z)row.fill(-inf);}
void check(bool ok){if(!ok)throw logic_error("audit failure");}

// Work with minimum edge penalties (2s-n) times the sign below the edge.
// Scores start at -inf, which denotes an unreachable count pair.
void add(Grid& z, int x,int y,int value) {
    if(z[x][y]==-inf || value<z[x][y])z[x][y]=value;
}

template<class F> void visit(const Grid& z, int size, F f) {
    for(int p=0;p<=min(M,size);++p)
    for(int q=0;q<=min(M,size-p);++q)
        if(z[p][q]!=-inf)f(p,q,z[p][q]);
}
void combine(Grid& z, int x, const Grid& a, int y, const Grid& b) {
    visit(a,x,[&](int i,int j,int val){
        for(int p=0;p<=min(M-i,y);++p)
        for(int q=0;q<=min(M-j,y-p);++q)
            if(b[p][q]!=-inf)add(z,i+p,j+q,val+b[p][q]);
    });
}

vector<int> audit(int n) {
    int m=n/2, cap=n-4-m, split=(n+cap)/2;
    wipe(woods[0]); woods[0][0][0]=0;
    // First form single branches by isolating a largest child branch.
    for(int s=1;s<=m;++s) {
        for(int d=0;d<=3;++d) {
            wipe(work);
            if(s==1 && !d)work[0][0]=0;
            // If both sides of a child-forest partition have at least d
            // vertices, its height is automatically at most s-1-d.
            // Otherwise impose the height cap where needed.
            for(int a=1;a<s;++a) {
                int b=s-1-a;
                if(b>0 && d>a) {
                    // Omit splits where the remainder also needs a height
                    // condition. Forests of small children are handled explicitly below.
                    continue;
                }
                combine(work,a,arms[a][max(0,d-b)],b,woods[b]);
            }
            // If no child has size at least d, each child has size <=2.
            // Fill in this case by appending singletons and two-vertex paths.
            if(s-1>d && d>=2) {
                Grid low[3];
                wipe(low[0]);low[0][0][0]=0;
                for(int j=1;j<=s-1;++j){
                    wipe(low[j%3]);
                    for(int a=1;a<=min({j,d-1,s-1-d});++a)
                        combine(low[j%3],a,arms[a][0],j-a,low[(j-a)%3]);
                }
                visit(low[(s-1)%3],s-1,[&](int i,int j,int v){add(work,i,j,v);});
            }
            wipe(arms[s][d]);
            visit(work,s-1,[&](int i,int j,int v){
                for(int sign=-1;sign<=1;++sign){
                    int x=i+(sign==1), y=j+(sign==-1);
                    add(arms[s][d],x,y,v+(2*s-n)*(x-y));
                }
            });
        }
        wipe(woods[s]);
        for(int a=1;a<=s;++a)combine(woods[s],a,arms[a][0],s-a,woods[s-a]);
    }
    // Forest in which every branch has size <= cap.
    for(int s=cap+1;s<=split;++s){
        wipe(woods[s]);
        for(int a=1;a<=cap;++a)combine(woods[s],a,arms[a][0],s-a,woods[s-a]);
    }
    vector<int> ans(m+1,inf);
    auto finish=[&](const Grid& a,int size,const Grid& b){
        visit(a,size,[&](int p,int q,int v){
            // All three root signs are allowed.
            for(int sign=-1;sign<=1;++sign)
            for(int k=max({1,p+(sign==1),q+(sign==-1)});k<=m;++k) {
                int w=b[k-p-(sign==1)][k-q-(sign==-1)];
                if(w!=-inf)ans[k]=min(ans[k],v+w);
            }
        });
    };
    for(int i=n-1-split;2*i<=n-1;++i)finish(woods[i],i,woods[n-1-i]);
    for(int x=cap+1;x<=m;++x){
        finish(arms[x][0],x,woods[n-1-x]);
        for(int y=cap+1;y<=x && x+y<n;++y) {
            int r=n-1-x-y, debt=max(0,3-r);
            check(r<=cap);
            for(int d=0;d<=debt;++d) {
                wipe(work);
                combine(work,y,arms[y][d],r,woods[r]);
                finish(arms[x][debt-d],x,work);
            }
        }
    }
    return ans;
}

int main() {
    int count=0;
    for(int n=7;n<=N;++n){
        int order;check(bool(cin>>order)&&order==n);
        vector<int> pen;if(n>=17)pen=audit(n);
        vector<int> p;
        for(int i=0;i<n;++i)p.push_back(i*(i+1)/2+(n-i-1)*(n-i)/2);
        sort(p.begin(),p.end());
        for(int k=1,s=0;k<=n/2;++k){
            int gap;check(bool(cin>>gap));
            s+=p[n-k]-p[k-1];
            if(n>=17){
                if(gap!=s+pen[k])cerr<<n<<" "<<k<<" "<<gap<<" "<<s+pen[k]<<endl;
                check(gap==s+pen[k]);++count;
            }
        }
    }
    cin>>ws;check(cin.eof());
    cout<<count<<" diameter-constrained gaps agree for every order from 17 through 111.\n";
}
