// A complete per-order count from the differences of signed and Euclidean digits.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t;
using V=array<int,8>;
void check(bool ok){if(!ok)throw runtime_error("invalid count input or invariant");}
string str(Z n){check(n>=0);return n<10?string(1,char('0'+n)):str(n/10)+char('0'+n%10);}
Z number(){
    string t;check(bool(cin>>t)&&t.size()<=37);
    Z n=0;
    for(char d:t){check('0'<=d&&d<='9');n=10*n+(d-'0');}
    return n;
}
Z floorq(Z x,Z b){return x/b-(x%b<0);}
struct Rule{V k;int g,neg;};
struct Count{
    int h,lo,hi,cap,pivot;
    Z w[9],Y,total=0;
    Z rules=0,nodes=0,blocks=0;
    V upper;
    vector<Rule> pool[150];
    vector<Z> examples;
    // R is the difference remaining to be supplied on indices 0 through i.
    void enumerate(int i,Z R,int p,int n,Rule row){
        if(i<0){check(!R);pool[0].push_back(row);return;}
        int l=i==8?lo:0,u=i==8?hi:upper[i];
        Z b=i?w[i-1]:0;
        // Lower old positive, negative sums are bounded by p*b and n*b.
        // The lower Euclidean remainder lies in [0,w[i]-1].
        Z L=max<Z>(-n-u,-floorq(p*b-R,w[i]));
        Z U=min<Z>(p-l,floorq(R+n*b+w[i]-1,w[i]));
        if(L>U)return;
        for(int k=int(L);k<=int(U);++k){
            int P=max(0,l+k),N=max(0,-u-k);
            if(i==8){
                check(lo==hi||lo+k>=0);
                row.g=P-lo;row.neg=N;
            }else row.k[i]=k;
            enumerate(i-1,R-k*w[i],p-P,n-N,row);
        }
    }
    Z value(V v)const{Z t=0;for(int j=0;j<8;++j)t+=v[j]*w[j];return t;}
    bool canonical(V v)const{
        Z t=0;
        for(int j=0;j<8;++j){t+=v[j]*w[j];if(t>=w[j+1])return false;}
        return true;
    }
    void visit(V a,V b,int depth,int guaranteed){
        ++nodes;check(depth<149);
        int q=min(hi,cap-(a[7]>pivot));
        if(q<=guaranteed)return;
        auto& keep=pool[depth+1];keep.clear();
        int possible=guaranteed;
        for(auto& r:pool[depth]){
            int p=r.g,n=r.neg+1,P=p,N=n;
            for(int j=0;j<8;++j){
                int x=a[j]+r.k[j],y=b[j]+r.k[j];
                p+=max(0,x);P+=max(0,y);n+=max(0,-y);N+=max(0,-x);
            }
            if(n>h||p+guaranteed>=h)continue;
            if(N<=h){
                guaranteed=max(guaranteed,h-P);
                if(guaranteed>=q)return;
            }
            possible=max(possible,h-p);
            if(P+q<=h){
                int t=N-h-1;
                for(int j=0;j<8;++j)if(-r.k[j]-a[j]>t)b[j]=min(b[j],a[j]+t);
            }else if(N<=h){
                int t=P+q-h-1;
                for(int j=0;j<8;++j)if(r.k[j]+b[j]>t)a[j]=max(a[j],b[j]-t);
            }
            keep.push_back(r);
        }
        int i=0;
        for(int j=1;j<8;++j)if(b[j]-a[j]>b[i]-a[i])i=j;
        if(a[i]==b[i]||possible==guaranteed){
            if(!canonical(a))return;
            Z l=value(a),u=value(b);
            if(l+lo*w[8]>=Y)return;
            q=min(hi,int((Y-1-l)/w[8]));
            if(q<=guaranteed)return;
            if(a[i]==b[i]){
                // Later cuts may have reduced a box to one point.
                for(auto& r:keep){
                    int p=r.g,n=1+r.neg;
                    for(int j=0;j<8;++j){int v=a[j]+r.k[j];p+=max(0,v);n+=max(0,-v);}
                    if(n<=h)guaranteed=max(guaranteed,h-p);
                }
                if(l==0)guaranteed=max(guaranteed,1);
                if(guaranteed<q){
                    total+=q-guaranteed;
                    if(h<=21)for(int j=guaranteed+1;j<=q;++j)examples.push_back(l+j*w[8]);
                }
                return;
            }
            if(h>21&&canonical(b)&&u+q*w[8]<Y){
                Z v=1;for(int j=0;j<8;++j)v*=b[j]-a[j]+1;
                total+=v*(q-guaranteed);++blocks;return;
            }
        }
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i]+1;
        visit(a,u,depth+1,guaranteed);visit(l,b,depth+1,guaranteed);
    }
    void solve(){
        check(2<=h&&h<=23323);
        for(auto& x:w)x=number();
        check(w[0]==1&&w[8]<Z(1000000000000000000LL)*1000000000000000LL);
        for(int i=0;i<8;++i){
            check(w[i]<w[i+1]&&w[i+1]<=h*w[i]+1);
            upper[i]=(w[i+1]-1)/w[i];
        }
        Y=number();check(Y>w[8]&&Y<=h*w[8]+1);
        cap=(Y-1)/w[8];pivot=(Y-1-cap*w[8])/w[7];
        int start=h>=12?h/4:1;
        for(lo=start;lo<=cap;lo=hi+1){
            hi=h>=12?cap:lo;
            pool[0].clear();enumerate(8,0,h,h-1,{});
            rules+=pool[0].size();
            visit({},upper,0,lo-1);
        }
        sort(examples.begin(),examples.end());
        if(h<=21)check(total==Z(examples.size())&&adjacent_find(examples.begin(),examples.end())==examples.end());
        cout<<h<<' '<<str(rules)<<' '<<str(nodes)<<' '<<str(blocks)<<' '<<str(total);
        for(auto x:examples)cout<<' '<<str(x);
        cout<<endl;
    }
};
int main(){
    try{
        int h;while(cin>>h){Count c;c.h=h;c.solve();}
        check(cin.eof());
    }catch(const exception& e){cerr<<e.what()<<endl;return 1;}
}
