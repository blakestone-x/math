// Direct single-copy checker for exceptional orders. No formula or digit data.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t;
using V=array<int,8>;
void check(bool ok){if(!ok) throw runtime_error("one-copy certificate failed");}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=33);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
string str(Z x){return x<10?string(1,char('0'+x)):str(x/10)+char('0'+x%10);}
struct Row {
    int h;
    Z w[8],best,miss=0;
    V lo{},hi{};
    vector<V> stack[140];
    long long nodes=0,points=0;
    Z value(const V& a)const{
        Z x=0;for(int i=0;i<8;++i)x+=a[i]*w[i];return x;
    }
    // Enumerate useful zero sums directly, as in ../balanced.cpp.
    void shifts(int i,V v,int p,int n,Z t){
        if(!i){
            if(t>p||t+hi[0]<-n)return;
            v[0]=int(t);
            check(value(v)==0&&v[7]>=-1);
            stack[0].push_back(v);
            return;
        }
        Z a=-p*w[i-1],b=n*w[i-1];
        for(int j=0;j<i;++j)b+=hi[j]*w[j];
        int l=int(max<Z>(-n-hi[i],(t+a)/w[i]-1));
        int u=int(min<Z>(p-lo[i],(t+b)/w[i]+1));
        if(i==7)l=max(l,-1);
        for(int k=l;k<=u;++k){
            v[i]=k;
            shifts(i-1,v,p-max(k+lo[i],0),n-max(-k-hi[i],0),t-k*w[i]);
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
        if(miss)return;
        check(depth<139);
        ++nodes;
        auto& keep=stack[depth+1];keep.clear();
        for(const auto& v:stack[depth]){
            int p=q+v[7],n=1,P=p,N=n;
            for(int i=0;i<7;++i){
                int x=a[i]+v[i],y=b[i]+v[i];
                p+=max(x,0);P+=max(y,0);
                n+=max(-y,0);N+=max(-x,0);
            }
            if(P<=h&&N<=h)return;
            if(n>h||p>h+2)continue;
            if(P<=h){
                int t=N-h-1;
                for(int i=0;i<7;++i)if(-v[i]-a[i]>t)b[i]=min(b[i],a[i]+t);
            }else if(N<=h){
                int t=P-h-1;
                for(int i=0;i<7;++i)if(v[i]+b[i]>t)a[i]=max(a[i],b[i]-t);
            }
            keep.push_back(v);
        }
        int j=0;
        for(int i=1;i<7;++i)if(b[i]-a[i]>b[j]-a[j])j=i;
        if(a[j]==b[j]){
            Z t=value(a);
            for(;q>=1;--q){
                Z x=t+q*w[7];
                if(x>=best)continue;
                if(x<=w[7])return;
                ++points;
                if(!hit(7,x,h,h-1)){miss=x;return;}
            }
            return;
        }
        if(depth%7==0){
            Z t=value(a);
            if(t+w[7]>=best)return;
            q=min(q,int((best-1-t)/w[7]));
        }
        V c=a,d=b;
        d[j]=(a[j]+b[j])/2;c[j]=d[j]+1;
        visit(a,d,q,depth+1);visit(c,b,q,depth+1);
    }
    void run(){
        for(auto& x:w)x=large();
        best=large();
        check(1<=h&&h<=23323&&w[0]==1&&w[7]<best&&best<=h*w[7]+1);
        for(int i=0;i<7;++i){
            check(w[i]<w[i+1]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
        }
        hi[7]=int((best-1)/w[7]);lo[7]=max(1,hi[7]-2);
        shifts(7,{},h,h-1,0);
        visit({},hi,hi[7],0);
        cout<<h<<" "<<str(miss)<<" "<<nodes<<" "<<points<<endl;
    }
};
int main(){
    int h;
    while(cin>>h){Row r{};r.h=h;r.run();}
    check(cin.eof());
}
