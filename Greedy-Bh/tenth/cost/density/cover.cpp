// Real subdivision shared by the limiting lattices. All endpoints are retained.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using V=array<int,8>;
using Matrix=array<V,8>;
void check(bool ok){if(!ok)throw runtime_error("cover failed");}
constexpr V L0={244000,24000,87000,11000,47000,21000,13000,33000};
constexpr V U0={254000,37000,100000,21000,59000,35000,27000,46000};

struct Model{
    Matrix A;
    V hi{},e{},act[13];
    array<int,9> row[13];
    int G,T,C;
    vector<V> pool[200];
    long long nodes=0,primary=0,secondary=0;

    // Necessary inequalities for a survivor. Each row is checked separately.
    bool active(V a,V b){
        for(int i=0;i<13;++i){
            int p=T,n=0,lo=0;
            bool sign=true;
            auto &u=row[i];bool pos=u[8];
            for(int j=0;j<8;++j){
                int x=a[j]+act[i][j],y=b[j]+act[i][j];
                p+=max(0,y);n+=max(0,-x);
                sign&=(bool(u[j])==pos?x>=2:y<=-2);
                if(!pos&&u[j])lo-=y;
            }
            if(!pos&&lo>G+2)continue;
            if(!sign||(pos?n>C:p>C))return false;
        }
        return true;
    }

    // A trial list. No exhaustiveness is needed at this step.
    void shifts(V v,int i,int p,int n){
        if(i<0){pool[0].push_back(v);return;}
        int t=A[i][i];
        for(int k=-12;k<=12;++k){
            int x=v[i]+k*t,y=x+t;
            if(y< -n||x>p)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            shifts(w,i-1,p-max(0,x),n-max(0,-y));
        }
    }

    void cover(V a,V b,int depth){
        check(depth<199);
        ++nodes;
        auto& keep=pool[depth+1];keep.clear();
        for(const auto& v:pool[depth]){
            int l=T,r=0,p=T,n=0;
            for(int j=0;j<8;++j){
                int x=a[j]+v[j],y=b[j]+v[j];
                l+=max(0,x);p+=max(0,y);r+=max(0,-y);n+=max(0,-x);
            }
            if(p<=C&&n<=C)return;
            if(r>C||l>C)continue;
            if(p<=C){
                int t=n-C;
                for(int j=0;j<8;++j)if(-v[j]-a[j]>=t)b[j]=min(b[j],a[j]+t);
            }else if(n<=C){
                int t=p-C;
                for(int j=0;j<8;++j)if(v[j]+b[j]>=t)a[j]=max(a[j],b[j]-t);
            }
            keep.push_back(v);
        }
        int i=0;
        bool first=true,other=(G==288000);
        for(int j=0;j<8;++j){
            if(b[j]-a[j]>b[i]-a[i])i=j;
            first &= a[j]>=e[j]-500 && b[j]<=e[j]+500;
            other &= a[j]>=L0[j] && b[j]<=U0[j];
        }
        if(first){++primary;return;}
        if(other&&active(a,b)){++secondary;return;}
        if(b[i]-a[i]<=1||keep.empty()){
            for(auto &v:keep){
                int p=T,n=0;
                for(int j=0;j<8;++j){p+=max(0,b[j]+v[j]);n+=max(0,-a[j]-v[j]);}
                if(p<=C&&n<=C)return;
            }
            check(false);
        }
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i];
        cover(a,u,depth+1);cover(l,b,depth+1);
    }
    void run(){
        check(bool(cin>>G)&&(G==288000||G==1296000));
        C=G-2;
        for(int&x:e)check(bool(cin>>x)&&0<=x&&x<=G);
        check(bool(cin>>T)&&0<T&&T<G);
        for(int i=0;i<8;++i){
            for(int&x:A[i])check(bool(cin>>x)&&-G<=x&&x<=G);
            for(int j=i+1;j<8;++j)check(!A[i][j]);
            hi[i]=A[i][i];check(hi[i]>0);
        }
        if(G==288000)for(int i=0;i<13;++i){
            for(int&x:act[i])check(bool(cin>>x)&&-8*G<=x&&x<=8*G);
            for(int&x:row[i])check(bool(cin>>x)&&-1<=x&&x<=1);
            check(row[i][8]>=0);
        }
        cin>>ws;check(cin.eof());
        shifts({},7,G-T,G);
        cover({},hi,0);
        cout<<"scale "<<G<<" shifts "<<pool[0].size()<<" boxes "<<nodes
            <<" primary "<<primary<<" secondary "<<secondary<<endl;
    }
};
int main(){Model{}.run();}
