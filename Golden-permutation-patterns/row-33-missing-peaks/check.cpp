// C++20, no external inputs.  Compile with -O3. See README.md for the proof.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Bits = uint64_t;
using Word = vector<int>;
using Counts = array<uint8_t,33>;
constexpr int z[] = {13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,
                    30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21};

int fact[12], base[12], start[10][10];
vector<Bits> missing;
vector<Counts> groups;

void check(bool ok) {
    if (!ok) { cerr<<"check failed\n"; exit(1); }
}
Word ascending(int n) {
    Word v(n); iota(v.begin(),v.end(),0); return v;
}
// Read the inverse permutation from highest value to lowest. At each step
// append the number of larger values to its left as a mixed-radix digit.
int inverse_index(const Word& d) {
    int at[11], n=int(d.size()), r=0;
    for (int i=0;i<n;++i) at[d[i]]=i;
    unsigned mask=0;
    for (int k=n-1;k>=0;--k) {
        unsigned b=1u<<at[k];
        r=(n-k)*r+popcount(mask&(b-1));
        mask|=b;
    }
    return base[n]+r;
}
// Enumerate subsets of VALUES of one rotation, visiting higher labels first.
Bits pos[34];
vector<Bits> seen;
template<int n> void visit(int top, Bits occupied, int code) {
    for (int x=top;x>=1;--x) {
        const Bits b=pos[x];
        int r=n*code+popcount(occupied&(b-1));
        int k=base[n]+r;
        seen[k/64]|=Bits(1)<<(k%64);
        if constexpr (n<11) visit<n+1>(x-1,occupied|b,r);
    }
}
void visibility() {
    Word labels(begin(z),end(z)); sort(labels.begin(),labels.end());
    for (int i=0;i<33;++i) check(labels[i]==i+1);
    int count=0; fact[0]=1;
    for (int i=1;i<=11;++i) {
        fact[i]=i*fact[i-1]; base[i]=count; count+=fact[i];
    }
    missing.assign(count,0);
    for (int j=0;j<33;++j) {
        for (int i=0;i<33;++i) pos[z[(i+j)%33]]=Bits(1)<<i;
        seen.assign((count+63)/64,0);
        visit<1>(33,0,0);
        for (int k=0;k<base[8];++k) check((seen[k/64]>>(k%64))&1);
        for (int k=base[8];k<count;++k)
            if (!((seen[k/64]>>(k%64))&1)) missing[k]|=Bits(1)<<j;
    }
    cout<<"All 33 rotations contain all patterns through length 7."<<endl;
}
// Lexicographic rank of the order type of d[a:b].
int lexrank(const Word& d,int a,int b) {
    int r=0;
    for (int i=a;i<b;++i) {
        int c=0;
        for (int j=i+1;j<b;++j) c+=(d[j]<d[i]);
        r=(b-i)*r+c;
    }
    return r;
}
void group_missing() {
    int size=0;
    for (int i=0;i<=9;++i) for (int l=0;l<=9 && i+l<=10;++l) {
        start[i][l]=size; size+=fact[i]*fact[l];
    }
    groups.resize(size);
    for (int n=8;n<=11;++n) {
        Word d=ascending(n);
        do {
            int i=int(find(d.begin(),d.end(),n-1)-d.begin()), l=n-1-i;
            if (i>9 || l>9) continue;
            Bits b=missing[inverse_index(d)];
            if (!b) continue;
            auto& a=groups[start[i][l]+lexrank(d,0,i)*fact[l]+lexrank(d,i+1,n)];
            while (b) {
                int j=countr_zero(b); b&=b-1;
                check(a[j]<252); ++a[j];
            }
        } while (next_permutation(d.begin(),d.end()));
    }
}
using Types = array<vector<int>,10>;
void remove_up_to_three(const Word& w,int depth,Types& t) {
    int n=int(w.size());
    t[n].push_back(lexrank(w,0,n));
    if (depth>0) for (int i=0;i<n;++i) {
        Word v=w; v.erase(v.begin()+i);
        remove_up_to_three(v,depth-1,t);
    }
}
Types types(const Word& w) {
    Types t; remove_up_to_three(w,3,t);
    for (auto& a:t) {
        sort(a.begin(),a.end()); a.erase(unique(a.begin(),a.end()),a.end());
    }
    return t;
}
bool has_type(const Types& t,const Word& w,int l,int r) {
    const auto& a=t[r-l];
    return binary_search(a.begin(),a.end(),lexrank(w,l,r));
}
// Reconstruct large candidate sets directly from permutations w. Represent
// (w,i) by the word d obtained by inserting the new maximum.
set<Word> reconstruct(const Word& a,const Word& b,int j,int lo,int hi) {
    int s=int(a.size()),t=int(b.size());
    const Types A=types(a), B=types(b);
    set<Word> peaks;
    for (int k=lo;k<=hi;++k) {
        Word w=ascending(k);
        do {
            for (int i=max(0,k-t);i<=min(s,k);++i) {
                if (!has_type(A,w,0,i) || !has_type(B,w,i,k)) continue;
                Word d=w;
                d.insert(d.begin()+i,k);
                if (missing[inverse_index(d)]&(Bits(1)<<j)) check(peaks.insert(d).second);
            }
        } while (next_permutation(w.begin(),w.end()));
    }
    return peaks;
}
// At total 7 also print a witness attaining 5. At larger totals inspect
// every case above the proposed sharp bound.
constexpr int cutoff[] = {0,0,0,0,0,0,0,4,48,243,996};
void over_limit(const Word& a,const Word& b,int j,int raw) {
    int s=int(a.size()),t=int(b.size());
    const auto peaks=reconstruct(a,b,j,7,s+t);
    check(int(peaks.size())==raw);
    // A disjoint conflict pair saves one place. No maximum matching needed.
    set<Word> free=peaks;
    int pairs=0;
    for (int n=s+t+1;n>=9;--n) for (const auto& d:peaks) {
        if (int(d.size())!=n || !free.count(d)) continue;
        Word w=d; w.erase(find(w.begin(),w.end(),n-1));
        if (free.erase(w)) {
            check(free.erase(d)==1); ++pairs;
        }
    }
    check(int(free.size())+2*pairs==raw && raw-pairs<=(s+t==7?5:cutoff[s+t]));
    cout<<"exception "; for (int x:a) cout<<x;
    cout<<" "; for (int x:b) cout<<x;
    cout<<" "<<j<<" "<<raw<<" "<<pairs<<" "<<raw-pairs<<"\n";
}
void bound(int s,int t) {
    vector<pair<Word,Types>> right;
    Word b=ascending(t);
    do { right.emplace_back(b,types(b)); } while (next_permutation(b.begin(),b.end()));
    Bits cases=0,sum=0,squares=0;
    int high=0,over=0;
    Word a=ascending(s);
    do {
        Types A=types(a);
        for (const auto& [beta,B]:right) {
            array<int,33> count{};
            for (int i=max(0,7-t);i<=s;++i)
              for (int l=max(0,7-i);l<=t;++l)
                for (int r:A[i]) for (int u:B[l]) {
                    const Counts& v=groups[start[i][l]+r*fact[l]+u];
                    for (int j=0;j<33;++j) count[j]+=v[j];
                }
            for (int j=0;j<33;++j) {
                int v=count[j]; high=max(high,v); ++cases;
                sum+=v; squares+=Bits(v)*v;
                if (v>cutoff[s+t]) { ++over; over_limit(a,beta,j,v); }
            }
        }
    } while (next_permutation(a.begin(),a.end()));
    check(cases==Bits(33)*fact[s]*fact[t]);
    cout<<s<<" "<<t<<" "<<cases<<" "<<high<<" "<<over<<" "<<sum<<" "<<squares<<endl;
}
int main() {
    visibility(); group_missing();
    cout<<"s t cases raw_max over sum sum_squares\n";
    for (int n=7;n<=10;++n) for (int s=1;s<n;++s) bound(s,n-s);
    // At 11 take *only* length-10 bottom words. No conflict is possible.
    auto witness=reconstruct({2,0,3,1,4},{5,2,3,1,4,0},21,10,10);
    check(witness.size()==2089 && witness.size()>(1u<<11));
    cout<<"boundary 20314 523140 21 "<<witness.size()<<"\n";
    cout<<"PASS\n";
}
