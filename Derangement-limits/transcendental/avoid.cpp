// Independent literal four-cut test and exhaustive basis avoidance.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
#ifdef NDEBUG
#error "Enable assertions."
#endif
using namespace std;
using Key = uint64_t;
using Counts = array<long long, 15>;
using Masks = unordered_map<Key, unsigned>;
using Perm = vector<int>;
constexpr int MAXN=13;
constexpr long long total[]={1,1,2,6,24,120,628,3196,15600,73302,
    333878,1483636,6465330,27741772,117574514};
array<Counts,MAXN+1> counts{},direct{};
set<string> banned;
long long gridded=0;
int hits(const Perm &p) {
    int s=0;
    for(int i=0;i<int(p.size());++i) s+=i==p[i];
    return s;
}
string label(const Perm &p) {
    string v;
    for(int a:p) v+=char('1'+a);
    return v;
}
bool cuts(const Perm &p) {
    int n=p.size();
    set<array<int,4>> grids;
    for(int l=0;l<=n;++l) for(int r=0;r<=n-l;++r)
    for(int b=0;b<=n;++b) for(int t=0;t<=n-b;++t) {
        int prev[]={n,n,n,-1,-1};
        bool ok=true;
        for(int i=0;i<n;++i) {
            int cell=i<l?0:i>=n-r?1:2;
            if(p[i]<b || p[i]>=n-t) {
                if(cell!=2) {ok=false;break;}
                cell=p[i]<b?3:4;
            }
            if((prev[cell]<p[i])!=(cell>=3)) {ok=false;break;}
            prev[cell]=p[i];
        }
        if(ok) grids.insert({l,r,b,t});
    }
    for(auto g:grids) {
        auto [l,r,b,t]=g;
        if(!l||!r) continue;
        int h=0,lastB=-1,lastC=-1,firstC=n,firstT=n;
        for(int j=1;j<=l;++j) h+=j+p[l-j]-b+1==l-b+1;
        for(int j=1;j<=r;++j) h+=j+n-t-p[n-r+j-1]==r-t+1;
        for(int i=l;i<n-r;++i) {
            if(p[i]<b) lastB=i;
            else if(p[i]>=n-t) firstT=min(firstT,i);
            else {
                firstC=min(firstC,i);lastC=i;
                h+=(i-l+1)+(n-t-p[i])==n-t+1-l;
            }
        }
        assert(h==hits(p));
        if(b&&t&&n-l-r-b-t>=3) {
            assert(grids.count({l,r,b+1,t})==(p[lastC]==b && lastC>lastB));
            assert(grids.count({l,r,b,t+1})==(p[firstC]==n-t-1 && firstC<firstT));
        }
    }
    gridded+=grids.size();
    return !grids.empty();
}
Key drop(const Perm &p,int j=-1) {
    Key v=0;
    for(int x:p) if(j<0||x!=p[j]) v=(v<<4)|(x-(j>=0&&x>p[j]));
    return v;
}
unsigned next_mask(const Perm &p,const Masks &shorter) {
    int k=p.size();
    unsigned result=(1u<<(k+1))-1;
    if(k<5) return result;
    if(k==5) {
        for(int r=0;r<=k;++r) {
            Perm q=p;
            for(int &v:q) v+=v>=r;
            q.push_back(r);
            if(banned.count(label(q))) result&=~(1u<<r);
        }
        return result;
    }
    // A newly created six-pattern misses at least one of the first six
    // old positions. Test the corresponding shorter extension masks.
    for(int i=0;i<6;++i) {
        unsigned m=shorter.at(drop(p,i)),bit=1u<<p[i];
        result&=(m&((bit<<1)-1))|((m&~(bit-1))<<1);
    }
    return result;
}
int main() {
    ifstream f("basis.txt");
    string s;
    while(f>>s) banned.insert(s);
    assert(banned.size()==92);
    set<string> observed;
    for(int n=0;n<=8;++n) {
        Perm p(n);
        iota(p.begin(),p.end(),0);
        gridded=0;
        do {
            if(cuts(p)) ++direct[n][hits(p)];
            else if(n==6) observed.insert(label(p));
        } while(next_permutation(p.begin(),p.end()));
        assert(gridded==((1LL<<(2*(n+1)))-1)/3);
    }
    assert(observed==banned);
    cout<<"literal four-cut test through 8, 92 exclusions at 6 confirmed\n";
    Masks previous{{0,1}};
    counts[0][0]=1;
    for(int n=1;n<MAXN;++n) {
        Masks current;
        if(n<MAXN-1) current.reserve(total[n]);
        for(auto [code,mask]:previous) {
            Perm p(n-1),q(n);
            Key k=code;
            for(int i=n-2;i>=0;--i) {p[i]=k&15;k>>=4;}
            for(int r=0;r<n;++r) if(mask&(1u<<r)) {
                for(int i=0;i<n-1;++i) q[i]=p[i]+(p[i]>=r);
                q[n-1]=r;
                ++counts[n][hits(q)];
                unsigned m=next_mask(q,previous);
                if(n<MAXN-1) current.emplace(drop(q),m);
                else for(int u=0;u<=n;++u) if(m&(1u<<u)) {
                    int h=(u==n);
                    for(int j=0;j<n;++j) h+=(q[j]+(q[j]>=u)==j);
                    ++counts[MAXN][h];
                }
            }
        }
        if(n<MAXN-1) assert(current.size()==size_t(total[n]));
        previous.swap(current);
    }
    cout<<"n total counts by number of fixed points (0 through n)\n";
    for(int n=0;n<=MAXN;++n) {
        assert(accumulate(counts[n].begin(),counts[n].end(),0LL)==total[n]);
        if(n<=8) assert(counts[n]==direct[n]);
        cout<<n<<' '<<total[n];
        for(int k=0;k<=n;++k) cout<<' '<<counts[n][k];
        cout<<'\n';
    }
}
