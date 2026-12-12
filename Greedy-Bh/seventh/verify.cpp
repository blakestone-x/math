// Exact finite certificate for the first descent in column seven.
// C++17, no external dependencies. Standard input: terms.txt
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Z = int64_t;
using Row = array<Z,7>;
using Vec = array<int,6>;
void require(bool ok) {if(!ok) throw runtime_error("certificate failed");}

// Can z be represented by w[0..i] with positive and negative
// coefficient sums bounded by P and N? This part uses no carries.
bool attainable(const Row& w, int i, Z z, int P, int N) {
    if(z < -N*w[i] || z > P*w[i]) return false;
    if(i==0) return true;  // w[0]=1
    for(int d=-N;d<=P;d++)
        if(attainable(w,i-1,z-d*w[i],P-max(0,d),N-max(0,-d))) return true;
    return false;
}

struct Rule { Vec v; int p; };  // coefficient vector = p*digits + v
struct Cover {
    int h,top;
    Row w;
    Vec cap{};
    array<Vec,6> relation{};
    Z boxes=0;

    Vec expand(Z x,int j) const {
        Vec a{};
        for(int i=j;i>=0;--i) {
            require(x/w[i]<=h+1);
            a[i]=int(x/w[i]); x%=w[i];
        }
        return a;
    }
    Cover(int order,const Row& row,int index):h(order),top(index-1),w(row){
        for(int j=1;j<=top;++j) {
            relation[j]=expand(w[j],j-1);
            relation[j][j]=-1;
            cap[j-1]=int((w[j]-1)/w[j-1]);
        }
    }
    // A sufficient list of translations. No completeness assumption.
    void collect(int j, Rule r, int a, int b, int P, int N, vector<Rule>& rules) const {
        if(j<=0) {
            Z val=0;
            for(int i=0;i<=top;i++)val+=w[i]*r.v[i];
            require(val==0);
            rules.push_back(r);
            return;
        }
        for(int c=-9;c<=9;++c) {
            int offset=r.v[j]-c;
            int pp=P-max(0,offset+r.p*(j==top?b:0));
            int nn=N-max(0,-offset-r.p*(j==top?a:cap[j]));
            if(pp<0 || nn<0)continue;
            Rule t=r;
            for(int i=0;i<=j;++i)t.v[i]+=c*relation[j][i];
            collect(j-1,t,a,b,pp,nn,rules);
        }
    }

    bool covered(Vec low,Vec high,const vector<Rule>& rules) {
        ++boxes;
        vector<Rule> keep;
        for(const Rule& r:rules) {
            int maxP=0,maxN=r.p,minP=0,minN=r.p;
            for(int i=0;i<=top;++i) {
                const int l=r.p*low[i]+r.v[i], u=r.p*high[i]+r.v[i];
                maxP+=max(0,u); maxN+=max(0,-l);
                minP+=max(0,l); minN+=max(0,-u);
            }
            if(maxP<=h && maxN<=h)return true;
            if(minP<=h && minN<=h)keep.push_back(r);
        }
        int axis=0;
        for(int j=1;j<top;++j)
            if(high[j]-low[j]>high[axis]-low[axis])axis=j;
        Z smallest=0;
        for(int j=0;j<=top;j++)smallest+=low[j]*w[j];
        if(smallest>=w[top+1])return true;
        if(high[axis]==low[axis])axis=top;
        if(keep.empty() || high[axis]==low[axis])return false;
        int mid=(low[axis]+high[axis])/2;
        Vec cut=high; cut[axis]=mid;
        if(!covered(low,cut,keep))return false;
        low[axis]=mid+1;
        return covered(low,high,keep);
    }
    void verify() {
        Z x=w[top+1];
        for(int p=1;p<=h && p*x<=h*w[top];++p)
            require(!attainable(w,top,p*x,h,h-p));
        if(x==w[top]+1)return;
        Vec digit=expand(x,top);
        Vec low{},high=cap;
        low[top]=1;
        for(int j=top;j>=0;--j) {
            high[j]=digit[j]-1;
            if(low[j]<=high[j]) {
                vector<Rule> rules;
                for(int p=1;p<=(h<11?h:2);++p)
                    collect(top,Rule{{},p},low[top],(h<11?low[top]:high[top]),h,h-p,rules);
                if(!covered(low,high,rules)) {
                    cerr<<"unproved lower bound h="<<h<<" k="<<top+2<<" digit="<<j<<"\n";
                    require(false);
                }
            }
            low[j]=high[j]=digit[j];
        }
    }
};

int main(){
    Row prev{},w{};
    Z boxes=0;
    for(int h=1;h<=246;++h){
        int id=0; require(bool(cin>>id) && id==h);
        for(Z &x:w)require(bool(cin>>x) && x>0 && x<20000000000000LL);
        require(w[0]==1);
        Z before=boxes;
        for(int k=1;k<7;++k) {
            require(w[k]>w[k-1] && w[k]<=h*w[k-1]+1);
            Cover proof(h,w,k);
            proof.verify();
            boxes+=proof.boxes;
            if(h>1)require((prev[k]<w[k])==(k!=6 || h!=246));
        }
        if(h>=245)cout<<"h="<<h<<" seventh="<<w[6]<<" boxes="<<boxes-before<<"\n";
        if(h==246)cout<<"drop="<<prev[6]-w[6]<<"\n";
        prev=w;
    }
    cin>>ws;require(cin.eof());
    cout<<"Orders 1..246, columns 1..7 checked. Total boxes "<<boxes<<".\n";
}
