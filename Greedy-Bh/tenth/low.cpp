// Direct one-copy check through the top digit floor(h/4). Adapted from
// ../ninth/finite/one.cpp. No candidate tenth terms or formula data.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t;
using V=array<int,9>;
void check(bool ok){if(!ok) throw runtime_error("one-copy certificate failed");}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=26);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
struct Row {
    int h;
    Z w[9];
    V lo{},hi{};
    vector<V> stack[140];
    long long nodes=0;
    Z value(const V& a)const{
        Z x=0;for(int i=0;i<9;++i)x+=a[i]*w[i];return x;
    }
    // Enumerate useful zero sums directly, as in ../ninth/balanced.cpp.
    void shifts(int i,V v,int p,int n,Z t){
        if(!i){
            if(t>p||t+hi[0]<-n)return;
            v[0]=int(t);
            check(value(v)==0&&v[8]>=-1);
            stack[0].push_back(v);
            return;
        }
        Z a=-p*w[i-1],b=n*w[i-1];
        for(int j=0;j<i;++j)b+=hi[j]*w[j];
        int l=int(max<Z>(-n-hi[i],(t+a)/w[i]-1));
        int u=int(min<Z>(p-lo[i],(t+b)/w[i]+1));
        if(i==8)l=max(l,-1);
        for(int k=l;k<=u;++k){
            v[i]=k;
            shifts(i-1,v,p-max(k+lo[i],0),n-max(-k-hi[i],0),t-k*w[i]);
        }
    }
    void visit(V a,V b,int q,int depth){

        check(depth<139);
        ++nodes;
        Z t=value(a);
        if(t>=w[8])return; // The Euclidean remainder must be less than W.
        q=min(q,int((h*w[8]/4-t)/w[8]));
        if(q<1)return;
        auto& keep=stack[depth+1];keep.clear();
        for(const auto& v:stack[depth]){
            int p=q+v[8],n=1,P=p,N=n;
            for(int i=0;i<8;++i){
                int x=a[i]+v[i],y=b[i]+v[i];
                p+=max(x,0);P+=max(y,0);
                n+=max(-y,0);N+=max(-x,0);
            }
            if(P<=h&&N<=h)return;
            if(n>h||p>h+2)continue;
            if(P<=h){
                int t=N-h-1;
                for(int i=0;i<8;++i)if(-v[i]-a[i]>t)b[i]=min(b[i],a[i]+t);
            }else if(N<=h){
                int t=P-h-1;
                for(int i=0;i<8;++i)if(v[i]+b[i]>t)a[i]=max(a[i],b[i]-t);
            }
            keep.push_back(v);
        }
        int j=0;
        for(int i=1;i<8;++i)if(b[i]-a[i]>b[j]-a[j])j=i;
        if(a[j]==b[j]){
            Z t=value(a);
            if(t>=w[8])return;
            q=min(q,int((h*w[8]/4-t)/w[8]));
            if(q<1)return;
            for(const auto& v:stack[depth]){
                int p=q+v[8],n=1;
                for(int i=0;i<8;++i){
                    p+=max(a[i]+v[i],0);n+=max(-a[i]-v[i],0);
                }
                if(p<=h&&n<=h)return;
            }
            check(false);
        }
        V c=a,d=b;
        d[j]=(a[j]+b[j])/2;c[j]=d[j]+1;
        visit(a,d,q,depth+1);visit(c,b,q,depth+1);
    }
    void run(){
        for(auto& x:w)x=large();
        check(4<=h&&h<=1500&&w[0]==1);
        for(int i=0;i<8;++i){
            check(w[i]<w[i+1]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
        }
        hi[8]=lo[8]=h/4;
        shifts(8,{},h,h-1,0);
        visit({},hi,h/4,0);
        cout<<h<<" "<<nodes<<endl;
    }
};
int main(){
    int h;
    while(cin>>h){Row r{};r.h=h;r.run();}
    check(cin.eof());
}
