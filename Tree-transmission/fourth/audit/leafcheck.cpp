// Independent exact check of all nonunit gaps via centroid forests, C++17.
// stdin: exact.txt from the fourth-place package.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

constexpr int bad=-10000000;
using CountScores=array<int,5>;             // at least L leaves, 1<=L<=4
using Table=array<array<CountScores,32>,32>;
Table A[63], B[32];                        // forest and single branch
void reset(Table& t) {for(auto &r:t)for(auto &cell:r)cell.fill(bad);}
int add(int a,int b){return (a==bad || b==bad)?bad:a+b;}
void check(bool q) { if(!q) throw logic_error("mismatch"); }

vector<int> leaf_bound(int n) {
    int m=n/2;
    for(int s=1;s<n;++s){
        reset(A[s]);
        if(s<=m){
            reset(B[s]);
            for(int p=0;p<s;++p)for(int q=0;p+q<s;++q)
            for(int l=1;l<=4;++l) {
                int v=(s==1)?(l==1?0:bad):A[s-1][p][q][l];
                if(v==bad)continue;
                for(int a=-1;a<=1;++a){
                    int pos=p+(a==1), neg=q+(a==-1);
                    int& to=B[s][pos][neg][l];
                    to=max(to,v+(n-2*s)*(pos-neg));
                }
            }
            A[s]=B[s];
        }
        // Add a new single branch to a nonempty forest.
        for(int b=1;b<=min(m,s-1);++b) {
            int f=s-b;
            for(int p=0;p<=b;++p)for(int q=0;p+q<=b;++q)
            for(int u=0;u<=min(f,m-p);++u)
            for(int v=0;v<=min(f-u,m-q);++v){
                auto& left=B[b][p][q]; auto& right=A[f][u][v];
                auto& z=A[s][p+u][q+v];
                z[1]=max(z[1],add(left[1],right[1]));
                z[2]=max(z[2],add(left[1],right[1]));
                z[3]=max({z[3],add(left[1],right[2]),add(left[2],right[1])});
                z[4]=max({z[4],add(left[1],right[3]),add(left[2],right[2]),add(left[3],right[1])});
            }
        }
    }
    vector<int> t(m+1);
    for(int k=1;k<=m;++k) t[k]=max({A[n-1][k][k][4],
              A[n-1][k-1][k][4],A[n-1][k][k-1][4]});
    return t;
}

// Center-relative transmissions by edge increments, avoiding closed forms.
vector<int> spider(int n,vector<int> arms){
    vector<int> d{0};
    for(int a:arms){
        int h=0;
        for(int i=a;i;--i) d.push_back(h+=n-2*i);
    }
    check((int)d.size()==n);
    sort(d.begin(),d.end());
    vector<int> t{0};
    for(int i=0;i<n/2;++i)t.push_back(t.back()+d[n-1-i]-d[i]);
    return t;
}

int main(){
    int checked=0;
    for(int n=12;n<=63;++n){
        auto path=spider(n,{n-1}), best=leaf_bound(n);
        for(int a=2;a<n;++a)
        for(int b=a;b<=n-1-a-b;++b){
            auto tri=spider(n,{a,b,n-1-a-b});
            for(int k=1;k<=n/2;++k)best[k]=max(best[k],tri[k]);
        }
        int gap=0;
        string label,header;
        check(bool(cin>>label>>header) && label=="n="+to_string(n) && header=="gaps");
        for(int k=1;k<=n/2;++k){
            int d=path[k]-best[k], expected;
            check(bool(cin>>expected) && d==expected);
            if(n>=17)check(d>=min(2*(k*k/4),2*n-12));
            if(n>=15 && k<=4)check(d>=array<int,5>{0,0,4,6+n%2,12}[k]);
            gap+=(2-(2*k==n))*d;
            ++checked;
        }
        int margin=gap-(n*n-9*n+22);
        check(bool(cin>>label) && label=="margin="+to_string(margin));
        if(n>=15) check(margin>0);
    }
    cin>>ws;check(cin.eof());
    cout<<checked<<" outside-family gaps agree for all n=12..63.\n";
}
