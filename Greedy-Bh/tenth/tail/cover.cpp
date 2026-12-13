// Simultaneous real box cover for the tenth-term formula.
// See proof.tex for the two translated contact systems and all constants.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;
using V=array<int,8>;
using Matrix=array<V,8>;
struct Rule{V lo,hi;int m,p,n;};
struct Row{Matrix E;int q,r;};
constexpr int H=23324,R=5;
int G,T,J,M,L;
void check(bool ok){if(!ok)throw runtime_error("cover failed");}
// Positive-part ceiling on the scaled 1/h error.
int up(int a){return max(0,int((1LL*a*R+H-1)/H));}
V mul(const Matrix& x,const V& z){
    V w{};
    for(int i=0;i<8;++i)for(int j=0;j<8;j++)w[j]+=z[i]*x[i][j];
    return w;
}
struct Model{
    Matrix A;
    V e,hi{};
    Rule ct[18];
    int signs[18]; bool pos[18][8];
    vector<Rule> pool[200];
    vector<Row> rows;
    int q=0;
    long long nodes=0,cuts=0;
    // The maxima include zero, the limiting error at infinity.
    Rule make(V z,int m){
        V v=mul(A,z),a{},b{};
        for(const auto& row:rows){
            V w=mul(row.E,z);
            for(int j=0;j<8;++j){
                a[j]=min(a[j],w[j]);b[j]=max(b[j],w[j]);
            }
        }
        for(int j=0;j<8;++j){
            a[j]=v[j]-up(-a[j]);
            b[j]=v[j]+up(b[j]);
        }
        return {a,b,m,G-m*T-up(m*q-L*z[7]),G-up(L*max(m,z[7]))};
    }
    // Heuristic generation. Omitted shifts can only make the proof harder.
    void shifts(V v,V z,int m,int i,int p,int n){
        if(i<0){pool[0].push_back(make(z,m));return;}
        int t=A[i][i];
        for(int k=max(-10,-(v[i]+m*t+n)/t-2);k<=10&&k*t+v[i]<=p;++k){
            int x=v[i]+k*t,y=x+m*t;
            if(y< -n)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            z[i]=k;
            shifts(w,z,m,i-1,p-max(0,x),n-max(0,-y));
        }
    }
    // All nine active rows must hold for every point surviving the box.
    bool contact(V a,V b,int k){
        for(int i=k;i<k+9;++i){
            int P=0,N=0;bool sign=true;int n=0;
            for(int j=0;j<8;++j){
                int x=a[j]+ct[i].lo[j],y=b[j]+ct[i].hi[j];
                P+=max(0,y);N+=max(0,-x);
                sign&=pos[i][j]?(x>=0):(y<=0);
                if(!pos[i][j])n-=y;
            }
            if(!signs[i]&&n>G)continue;
            if(!sign||(signs[i]?N>ct[i].n:P>ct[i].p))return false;
        }
        ++cuts;return true;
    }
    void cover(V a,V b,int depth){
        check(depth<199);
        ++nodes;
        auto& keep=pool[depth+1];keep.clear();
        for(const auto& [lo,hi,m,p,n]:pool[depth]){
            int l=0,r=0,P=0,N=0;
            for(int j=0;j<8;++j){
                int x=m*a[j]+lo[j],y=m*b[j]+hi[j];
                l+=max(0,x);P+=max(0,y);r+=max(0,-y);N+=max(0,-x);
            }
            if(P<=p&&N<=n)return;
            if(r>n||l>p)continue;
            // Contractions retain the endpoint rounded outwards for REAL boxes.
            if(P<=p){
                int t=N-n;
                for(int j=0;j<8;++j)if(-lo[j]-m*a[j]>t)
                    b[j]=min(b[j],a[j]+(t+m-1)/m);
            }else if(N<=n){
                int t=P-p;
                for(int j=0;j<8;++j)if(hi[j]+m*b[j]>t)
                    a[j]=max(a[j],b[j]-(t+m-1)/m);
            }
            keep.push_back({lo,hi,m,p,n});
        }
        if(contact(a,b,0)||(J!=1&&contact(a,b,9)))return;
        int i=0;
        for(int j=1;j<8;j++)if(b[j]-a[j]>b[i]-a[i])i=j;
        if(b[i]-a[i]<=1||keep.empty()){
            for(const auto& [lo,hi,m,p,n]:keep){
                int P=0,N=0;
                for(int j=0;j<8;++j){
                    P+=max(0,m*b[j]+hi[j]);N+=max(0,-m*a[j]-lo[j]);
                }
                if(P<=p&&N<=n)return;
            }
            check(false);
        }
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i];
        cover(a,u,depth+1);cover(l,b,depth+1);
    }
    void run(){
        int B;
        check(bool(cin>>J>>L>>B));
        check(J==0||J==1||J==2||J==3||J==13);
        check(L==(J==1?162000:36000)&&B==(J==1?10800:3000));
        M=J==1?1:2;
        G=L*R;
        for(int& x:e){check(bool(cin>>x)&&0<=x&&x<=L);x*=R;}
        check(bool(cin>>T)&&0<T&&T<L);T*=R;
        for(int i=0;i<8;++i){
            for(int&x:A[i]){check(bool(cin>>x)&&-L<=x&&x<=L);x*=R;}
            for(int k=i+1;k<8;++k)check(A[i][k]==0);
            hi[i]=A[i][i];
            check(hi[i]>0);
        }
        V contacts[9];
        for(auto& z:contacts)for(int&x:z)check(bool(cin>>x)&&-9<=x&&x<=9);
        int count;check(bool(cin>>count)&&0<count&&count<=B);rows.resize(count);
        for(auto& o:rows){
            check(bool(cin>>o.r>>o.q)&&-250*L<=o.q&&o.q<=250*L);
            q=max(q,o.q);
            long long total=0;
            for(int i=0;i<8;++i){
                for(int&x:o.E[i]){
                    check(bool(cin>>x)&&-200*L<=x&&x<=200*L);
                    total+=max(x,-x);
                }
                check(total<=200*L);
                hi[i]=max(hi[i],A[i][i]+up(o.E[i][i]));
            }
        }
        for(int i=0;i<(J==1?9:18);++i){
            V z=contacts[i%9];
            if(i>=9)--z[J==0||J==3?0:2];
            if(i>=9&&J==2)++z[0];
            if(i>=9&&J==13)++z[1];
            check(z[7]<=1);
            ct[i]=make(z,1);
            V t=mul(A,contacts[i%9]);
            int P=T,N=0;
            for(int j=0;j<8;++j){
                int y=t[j]+e[j];
                P+=max(0,y);N+=max(0,-y);
                check(y!=0);pos[i][j]=y>0;
            }
            check(max(P,N)==G&&min(P,N)<G);
            signs[i]=P==G;
        }
        for(int m=1;m<=M;++m)shifts({},{},m,7,G-m*T,G);
        cin>>ws;check(cin.eof());
        cover({},hi,0);
        cout<<J<<" "<<rows.size()<<" "<<pool[0].size()<<" "<<nodes<<" "<<cuts<<endl;
    }
};
int main(){Model{}.run();}
