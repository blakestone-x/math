// An independent length-majorant replay for squarefree A245211.
// Distinct copies of each equal prime are consumed in index order. The search
// counts unit runs BEFORE nonunits and only asks for total length >= r.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <utility>
#include <unordered_set>
using namespace std;
using U=uint64_t;
using B=uint32_t;
using S=int16_t;
const int qs[]={3,5,11,13,19,29,37,53,59,61,67,83};
static U step(U x,U d,U m) {
    U t=m>4000000000ULL? U((__uint128_t(x)*d)%m):x*d%m;
    return (t&1)? t/2 : (t+m-1)/2;
}
static U unit(U x,U m){return (x&1)? x/2 : (x+m-1)/2;}
struct Actions {
    int n;
    vector<string> primes;
    vector<vector<B>> cuts;
    B all;
    vector<B> ids;
    int size;
    explicit Actions(vector<string> p):n(p.size()),primes(p),all((1U<<n)-1) {
        assert(n<=17);
        sort(primes.begin(),primes.end());
        cuts.resize(all+1);ids.resize(all+1);
        size=0;
        for(B t=0;t<=all;t++){
            bool keep=true;
            for(int i=1;i<n;i++)if(primes[i]==primes[i-1]&&(t>>i&1)&&!(t>>(i-1)&1))keep=false;
            if(!keep){ids[t]=~0U;continue;}
            ids[t]=size++;
            if(!t)continue;
            B b=(t-1)&t;
            for(;;){
                if(ids[b]!=~0U)cuts[t].push_back(b);
                if(!b)break;
                b=(b-1)&t;
            }
        }
    }
    vector<U> values(U m)const{
        vector<U> w(all+1,1);
        for(int i=0;i<n;i++){
            U a=0;for(char c:primes[i]){assert(c>='0'&&c<='9');a=(10*a+(c-'0'))%m;}
            for(B t=0;t<(1U<<i);t++)w[t+(1U<<i)]=__uint128_t(w[t])*a%m;
        }
        return w;
    }
};
// Maximum possible length modulo m, with leading but no trailing
// unit steps. Top-down recursion traverses the submultiset DAG.
struct Cap {
    const Actions &a;
    int m,b,limit;
    vector<unsigned short> jump;
    vector<S> memo;
    vector<U> v;
    vector<int> next,good;
    Cap(const Actions& ac,int q,int lim):a(ac),m(q),b(lim),memo(size_t(m)*a.size,-2),v(a.values(q)),next(m),good(m){
        // Cost policy only. If this projection is too expensive on the
        // current set of factors, omit it and search the larger set.
        limit=(m==39||m==33||m==11 || m==3 ? 17 : m==165 || m==195 ? 13 : m<150 ? 11 : 9);
        for(int j=0;j<m;j++){
            next[j]=unit(j,m);good[j]=(gcd(j,m)==1);
            for(int d=0;d<m;d++)jump.push_back(step(j,d,m));
        }
    }
    int eval(B rem,int x) {
        if(!good[x])return -1;
        if(rem==0)return x==m-1?0:-1;
        S& ans=memo[(size_t)a.ids[rem]*m+x];
        if(ans!=-2)return ans;
        // At -1 take all b leading units. Else a unit-only path
        // is forced to fail within b steps for an active prime.
        int val=-1;
        if(x!=m-1){
            int z=eval(rem,next[x]);
            if(z>=0)val=1+z;
        }
        auto row=jump.data()+x*m;
        for(B left:a.cuts[rem]){
            int z=eval(left,row[v[rem^left]]);
            if(z>=0)val=max(val,1+z);
        }
        if(val>=0&&x==m-1)val+=b;
        ans=val;return ans;
    }
};
struct Key{
    U x; B t; int lower;
    bool operator==(const Key&o)const{return x==o.x&&t==o.t&&lower==o.lower;}
};
struct HashKey{size_t operator()(const Key&k)const{return (k.x*37+k.t)*17389+k.lower;}};
struct Check {
    const Actions& a; int b; U m;
    vector<int> active;
    vector<Cap> tests;
    vector<U> v;
    unordered_set<Key,HashKey> bad;
    U count=0;
    Check(const Actions& ac,int guaranteed,int upper):a(ac),b(upper),m(1){
        for(int q:qs)if(q-2<=guaranteed){active.push_back(q);m*=q;}
        assert(m>1);
        v=a.values(m);
    }
    bool live(U x){
        for(int q:active)if(x%q==0)return false;
        return true;
    }
    bool search(B rem,U x,int need){
        if(!rem)return x==m-1&&need<=0;
        if(!live(x))return false;
        if(need>__builtin_popcount(rem)*(b+1))return false;
        need=max(0,need);
        for(auto &t:tests){
            if(a.n>13 && __builtin_popcount(rem)>t.limit)continue;
            if(t.eval(rem,int(x%t.m))<need)return false;
        }
        Key key{x,rem,need};
        if(bad.find(key)!=bad.end())return false;
        count++;
        int h=(x==m-1?b:0);
        do{
            for(B left:a.cuts[rem]){
                if(need-h-1>__builtin_popcount(left)*(b+1))continue;
                U y=step(x,v[rem^left],m);
                if(search(left,y,need-h-1))return true;
            }
            x=unit(x,m);h++;
        }while(h<=b&&live(x));
        if(bad.size()<600000)bad.insert(key);
        return false;
    }
    bool verify(int r){
        tests.reserve(26);
        for(int q:{3,11,33,39,165,195,5,13,19,29,37,53,59,61,67,83,15,55,65,143,209,247,319,377,407}){
            if(m%q!=0)continue;
            tests.emplace_back(a,q,b);
            if(a.n>13&&tests.back().limit<int(a.n))continue;
            int t=tests.back().eval(a.all,q-1);
            if(t<r){
                cout<<" projection "<<q<<" max "<<t;
                return true;
            }
        }
        bool success=!search(a.all,m-1,r);
        cout<<" joint "<<count;
        return success;
    }
};
int main(int argc,char**argv){
    assert(argc>=3);
    int r=stoi(argv[1]);
    Actions a(vector<string>(argv+2,argv+argc));
    int low=(r-1)/a.n;
    assert(low>=1&&r>=4&&r<=1000);
    while(low<r&&(!(r==315||r==385)||low<=80)){
        int high=r-1;
        for(int q:qs)if(q-2>low)high=min(high,q-3);
        cout<<r<<" "<<low<<" "<<high<<flush;
        Check c(a,low,high);
        bool ok=c.verify(r);
        cout<<" "<<(ok?"excluded":"unresolved")<<endl;
        if(!ok)return 1;
        low=high+1;
    }
    return 0;
}
