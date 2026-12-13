// Strict limiting cover for the four models outside S.
// Coordinates and both budgets are on the scale 300,000.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using V=array<int,8>;
struct Rule{V v;int m;};
constexpr int D=300000, T=105000;
void check(bool ok){if(!ok)throw runtime_error("strict cover failed");}
struct Model{
    V A[8];
    vector<Rule> pool[160];
    long long nodes=0;
    // Exact translates with |z_i|<=20. The search can omit shifts.
    void shifts(V v,int m,int i,int p,int n){
        if(i<0){pool[0].push_back({v,m});return;}
        int t=A[i][i];
        for(int k=max(-20,-(v[i]+m*t+n)/t-2);k<=20&&k*t+v[i]<=p;++k){
            int x=v[i]+k*t,y=x+m*t;
            if(y< -n)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            shifts(w,m,i-1,p-max(0,x),n-max(0,-y));
        }
    }
    void cover(V a,V b,int depth){
        check(depth<159);
        ++nodes;
        auto& keep=pool[depth+1];keep.clear();
        for(const auto& [v,m]:pool[depth]){
            int p=0,n=0,P=0,N=0;
            for(int j=0;j<8;++j){
                int x=m*a[j]+v[j],y=m*b[j]+v[j];
                p+=max(0,x);P+=max(0,y);n+=max(0,-y);N+=max(0,-x);
            }
            if(P+m*T<D&&N<D)return;
            if(n>=D||p+m*T>=D)continue;
            if(P+m*T<D){
                int t=N-D+1;
                for(int j=0;j<8;++j)if(-v[j]-m*a[j]>t)
                    b[j]=min(b[j],a[j]+(t+m-1)/m);
            }else if(N<D){
                int t=P+m*T-D+1;
                for(int j=0;j<8;++j)if(v[j]+m*b[j]>t)
                    a[j]=max(a[j],b[j]-(t+m-1)/m);
            }
            keep.push_back({v,m});
        }
        int i=0;
        for(int j=1;j<8;j++)if(b[j]-a[j]>b[i]-a[i])i=j;
        if(b[i]-a[i]<=1){
            // A later cut may have made an earlier shift sufficient.
            for(const auto& [v,m]:keep){
                int P=m*T,N=0;
                for(int j=0;j<8;++j){
                    P+=max(0,m*b[j]+v[j]);N+=max(0,-m*a[j]-v[j]);
                }
                if(P<D&&N<D)return;
            }
            check(false);
        }
        check(!keep.empty());
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i];
        cover(a,u,depth+1);cover(l,b,depth+1);
    }
    void run(int j){
        V hi{};
        for(int i=0;i<8;++i){
            for(int k=0;k<8;++k){
                int x;
                check(bool(cin>>x)&&-3000<=x&&x<=3000&&(k<=i||!x));
                A[i][k]=100*x;
            }
            hi[i]=A[i][i];
            check(hi[i]>0);
        }
        for(int m=1;m<=2;++m)shifts({},m,7,D-m*T,D);
        cover({},hi,0);
        cout<<j<<" "<<pool[0].size()<<" "<<nodes<<endl;
    }
};
int main(){
    int j;
    while(cin>>j)Model{}.run(j);
    check(cin.eof());
}
