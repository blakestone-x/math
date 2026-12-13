// Simultaneous one-copy check. Based on ../ninth/finite/verify.cpp.
// Any surviving real point in the final unit-scale boxes is a failure.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using V=array<int,8>;
using Matrix=array<V,8>; // columns
constexpr int G=43200;
void check(bool ok){if(!ok)throw runtime_error("simultaneous cover failed");}
int read(int a,int b){int x;check(bool(cin>>x)&&a<=x&&x<=b);return x;}
int down(int x,int h){long long a=1LL*x*G;return int(a/h-(a%h<0));}
int up(int x,int h){return -down(-x,h);}
V product(const Matrix& B,const V& z){
    V v{};
    for(int i=0;i<8;++i)for(int j=0;j<8;++j)v[j]+=B[i][j]*z[i];
    return v;
}
struct Hull {
    V lo{},hi{};
    int p=G,n=G,possible=0;
};
struct Row{int h;Matrix B;V hi;int p,n;};
struct Batch{
    Matrix A;
    V hi{};
    vector<Row> rows;
    vector<Hull> rules;
    vector<int> stack[150];
    long long nodes=0;
    // Enclose every translate on this batch. For a ray we supply both
    // its initial order and the normalized limit, using the same rules.
    void add(V z){
        if(z[7]>1)return;
        Hull r;
        r.lo.fill(320*G);r.hi.fill(-320*G);
        for(const auto& row:rows){
            V v=product(row.B,z);
            for(int j=0;j<8;++j){
                r.lo[j]=min(r.lo[j],down(v[j],row.h));
                r.hi[j]=max(r.hi[j],up(v[j],row.h));
            }
            r.p=min(r.p,down(row.p+min(z[7],0),row.h));
            r.n=min(r.n,down(row.n,row.h));
            r.possible=max(r.possible,up(row.p+max(z[7],0),row.h));
        }
        rules.push_back(r);
    }
    // Search heuristics only. A missed or discarded shift proves nothing.
    void shifts(V v,V z,int i,int p,int n){
        if(i<0){add(z);return;}
        int t=A[i][i];
        for(int k=max(-20,-(v[i]+t+n)/t-1);k<=20&&k*t+v[i]<=p;++k){
            int a=v[i]+k*t,b=a+t;
            if(b< -n)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            z[i]=k;
            shifts(w,z,i-1,p-max(0,a),n-max(0,-b));
        }
    }
    // Closed real boxes. With multiplicity one the contraction distance
    // is integral on this scale. Retain its far endpoint.
    void common(V a,V b,int depth){
        check(depth<149);
        ++nodes;
        auto& keep=stack[depth+1];keep.clear();
        for(int id:stack[depth]){
            const auto& r=rules[id];
            int p=0,n=0,P=0,N=0;
            for(int j=0;j<8;++j){
                int x=a[j]+r.lo[j],y=b[j]+r.hi[j];
                p+=max(0,x);P+=max(0,y);n+=max(0,-y);N+=max(0,-x);
            }
            if(P<=r.p&&N<=r.n)return;
            if(n>G)continue;
            if(P<=r.p){
                int t=N-r.n;
                for(int j=0;j<8;++j)if(-r.lo[j]-a[j]>t)
                    b[j]=min(b[j],a[j]+t);
            }else if(N<=r.n){
                int t=P-r.p;
                for(int j=0;j<8;++j)if(r.hi[j]+b[j]>t)
                    a[j]=max(a[j],b[j]-t);
            }
            if(p<=r.possible)keep.push_back(id);
        }
        int i=0;
        for(int j=1;j<8;++j)if(b[j]-a[j]>b[i]-a[i])i=j;
        check(b[i]-a[i]>1);
        V l=a,u=b;
        u[i]=l[i]=(a[i]+b[i])/2;
        common(a,u,depth+1);common(l,b,depth+1);
    }
    void run(int count){
        int start=read(513,5000),label=read(0,29),L=read(1,10800);
        for(int i=0;i<8;++i){
            for(int& x:A[i])x=read(-L,L);
            check(A[i][i]>0);
        }
        rows.resize(count);
        for(auto& row:rows){
            row.h=read(513,60000);
            row.p=read(1,row.h);row.n=read(1,row.h);
            for(int i=0;i<8;++i){
                row.hi[i]=read(0,row.h+10);
                hi[i]=max(hi[i],up(row.hi[i],row.h));
            }
            for(auto& v:row.B)for(auto& x:v)x=read(-2*row.h,2*row.h);
        }
        shifts({},{},7,L*77/100,L*102/100);
        for(int i=0;i<int(rules.size());++i)stack[0].push_back(i);
        common({},hi,0);
        cout<<start<<' '<<label<<' '<<count<<' '<<rules.size()<<' '<<nodes<<endl;
    }
};
int main(){
    for(int n;(n=read(0,24000));)Batch{}.run(n);
    cin>>ws;check(cin.eof());
}
