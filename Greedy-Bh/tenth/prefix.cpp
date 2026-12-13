// Verify a proposed tenth column or research_mode it from the nine old terms.
// Starts from checked zero sums as in ../ninth/finite/one.cpp. Only
// singletons may be rejected with more than two copies.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <set>
#include <vector>
using namespace std;
using Z=__int128_t;
using V=array<int,9>;
void check(bool ok){if(!ok) throw runtime_error("prefix certificate failed");}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=19);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
string str(Z x){return x<10?string(1,char('0'+x)):str(x/10)+char('0'+x%10);}
bool search_mode=false;
struct Row {
    int h;
    Z w[9],best;
    set<Z> rare;
    V lo{},hi{};
    struct Shift {int m;V v;}; vector<Shift> stack[140];
    long long nodes=0,points=0;
    Z value(const V& a)const{
        Z x=0;for(int i=0;i<9;++i)x+=a[i]*w[i];return x;
    }
    // Enumerate useful zero sums directly, as in ../ninth/balanced.cpp.
    void shifts(int m,int i,V v,int p,int n,Z t){
        if(!i){
            if(t>p||t+m*hi[0]<-n)return;
            v[0]=int(t);
            check(value(v)==0&&v[8]>=-m);
            stack[0].push_back({m,v});
            return;
        }
        Z a=-p*w[i-1],b=n*w[i-1];
        for(int j=0;j<i;++j)b+=m*hi[j]*w[j];
        int l=int(max<Z>(-n-m*hi[i],(t+a)/w[i]-1));
        int u=int(min<Z>(p-m*lo[i],(t+b)/w[i]+1));
        if(i==8)l=max(l,-m);
        for(int k=l;k<=u;++k){
            v[i]=k;
            shifts(m,i-1,v,p-max(k+m*lo[i],0),n-max(-k-m*hi[i],0),t-k*w[i]);
        }
    }
    bool hit(int i,Z x,int p,int n)const{
        if(x>p*w[i]||x< -n*w[i])return false;
        if(i==0)return true;
        int a=max(-n,int((x-p*w[i-1])/w[i])-1);
        int b=min(p,int((x+n*w[i-1])/w[i])+1);
        for(int k=a;k<=b;++k)
            if(hit(i-1,x-k*w[i],p-max(k,0),n-max(-k,0)))return true;
        return false;
    }
    void visit(V a,V b,int q,int depth){

        check(depth<139);
        ++nodes;
        auto& keep=stack[depth+1];keep.clear();
        for(const auto& [m,v]:stack[depth]){
            int p=m*q+v[8],n=m,P=p,N=n;
            for(int i=0;i<8;++i){
                int x=m*a[i]+v[i],y=m*b[i]+v[i];
                p+=max(x,0);P+=max(y,0);
                n+=max(-y,0);N+=max(-x,0);
            }
            if(P<=h&&N<=h)return;
            if(n>h||p>h+2)continue;
            if(P<=h){
                int t=N-h-1;
                for(int i=0;i<8;++i)if(-v[i]-m*a[i]>t)b[i]=min(b[i],a[i]+t/m);
            }else if(N<=h){
                int t=P-h-1;
                for(int i=0;i<8;++i)if(v[i]+m*b[i]>t)a[i]=max(a[i],b[i]-t/m);
            }
            keep.push_back({m,v});
        }
        int j=0;
        for(int i=1;i<8;++i)if(b[i]-a[i]>b[j]-a[j])j=i;
        if(a[j]==b[j]){
            Z t=value(a);
            if (t+w[8]>=best)return;
            q=min(q,int((best-1-t)/w[8]));
            for(;q>=1;--q){
                Z x=t+q*w[8];
                if(t>=w[8])return; // Outside the canonical remainder range.
                if(x>=best)continue;
                if(x<=w[8])return;
                for(const auto& [m,v]:stack[depth]){
                    int p=m*q+v[8],n=m;
                    for(int j=0;j<8;++j){
                        int u=m*a[j]+v[j];
                        p+=max(0,u);n+=max(0,-u);
                    }
                    if(p<=h&&n<=h)return;
                }
                ++points;
                int cap=h*w[8]/x;
                bool ok=true;
                for(int m=1;m<=cap;++m)
                    if(hit(8,m*x,h,h-m)){
                        ok=false;
                        if(m>=3)rare.insert(x);
                        break;
                    }
                if(ok){
                    check(search_mode);
                    best=x;
                }
            }
            return;
        }
        if(depth%3==0){
            Z t=value(a);
            if(t+w[8]>=best)return;
            q=min(q,int((best-1-t)/w[8]));
        }
        V c=a,d=b;
        d[j]=(a[j]+b[j])/2;c[j]=d[j]+1;
        visit(a,d,q,depth+1);visit(c,b,q,depth+1);
    }
    void run(){
        for(auto& x:w)x=large();
        check(1<=h&&h<=171);
        Z cap=(h*36/100+4)*w[8];
        best=search_mode?cap:large();
        check(w[0]==1&&w[8]<best&&best<=cap);
        for(int i=0;i<8;++i){
            check(w[i]<w[i+1]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
        }
        hi[8]=int((best-1)/w[8]);lo[8]=max(1,search_mode?h*26/100:hi[8]-1);
        for(int m=1;m<=2&&m<=h;++m)shifts(m,8,{},h,h-m,0);
        visit({},hi,hi[8],0);
        check(best<cap);
        for(int m=1;m*best<=h*w[8];++m)check(!hit(8,m*best,h,h-m));
        cout<<h<<" "<<str(best)<<" "<<nodes<<" "<<points;
        for(Z x:rare)if(x<best)cout<<" "<<str(x);
        cout<<endl;
    }
};
int main(int argc,char** argv){
    search_mode=argc==2&&string(argv[1])=="--generate";
    check(argc==1||search_mode);
    int h;
    while(cin>>h){Row r{};r.h=h;r.run();}
    check(cin.eof());
}
