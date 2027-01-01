// Independent two-sided replay for r=315,385 and long runs.
// Use x+1, not x. Assign identical copies from opposite ends on the two sides.
// Filters only remove impossible matches. Compare all remaining pairs exactly.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
using Record=pair<U,unsigned>;
constexpr U modulus0=46386460035477705ULL;
static void require(bool b){if(!b)throw runtime_error("failed verification");}
static U times(U x,U y){return __uint128_t(x)*y%modulus0;}
static U half(U y){return (y+modulus0*(y&1))/2;}

// Each inserted key sets bits in one word. A negative test is conclusive
// because no bit is cleared and the probe is a deterministic function of k.
class Filter {
    vector<U> words;
    static U mix(U x){
        x*=0x9e3779b97f4a7c15ULL;
        x^=x>>33;
        x*=0xd6e8feb86659fd93ULL;
        return x^(x>>29);
    }
    static U bits(U x){
        return U(1)<<(x>>58) | U(1)<<((x>>52)&63) | U(1)<<((x>>46)&63)
             | U(1)<<((x>>40)&63) | U(1)<<((x>>34)&63);
    }
public:
    explicit Filter(int e):words(size_t(1)<<e){}
    void add(U k){U x=mix(k);words[x&(words.size()-1)]|=bits(x);}
    bool has(U k)const{
        U x=mix(k),b=bits(x);
        return (words[x&(words.size()-1)]&b)==b;
    }
};

class Replay {
    vector<string> atoms;
    unsigned n,all;
    vector<U> product;
    vector<vector<unsigned>> steps;
    vector<unsigned char> generated;
    Filter forward,reverse;
    vector<Record> hits;
    U num=0,collision=0,possible=0;
    // y is x+1 for the forward search and u(x+1) going backwards.
    // In either case y-u must be a product of u and a unit.
    static bool live(U y,U u){
        U t=y+modulus0-u;
        for(auto p:{3,5,11,13,19,29,37,53,59,61,67,83})
            if((t%p==0)!=(u%p==0))return false;
        return true;
    }
    template<bool right>
    void prepare(unsigned used){
        if(generated[used])return;
        generated[used]=1;
        unsigned rem=all^used;
        for(unsigned t=rem;t;t=(t-1)&rem){
            unsigned v=used|t;
            if(2*popcount(v)>=int(n))continue;
            bool ok=true;
            for(unsigned i=1;i<n;++i)if(atoms[i-1]==atoms[i]){
                unsigned pair=(v>>(i-1))&3U;
                if(pair==(right?1U:2U)){ok=false;break;}
            }
            if(ok)steps[used].push_back(t);
        }
    }
    template<int pass>
    void record(U k,unsigned used){
        ++num;
        if constexpr(pass==0)forward.add(k);
        if constexpr(pass==1){
            if(forward.has(k)){
                hits.emplace_back(k,used);
                reverse.add(k);
            }
        }
        if constexpr(pass==2){
            if(!reverse.has(k))return;
            auto it=lower_bound(hits.begin(),hits.end(),Record(k,0));
            for(;it!=hits.end()&&it->first==k;++it){
                ++collision;
                if(!(it->second&used))++possible;
            }
        }
    }
    template<int pass>
    void walk(unsigned used,U y){
        constexpr bool right=(pass==1);
        U u=right?product[used]:1;
        if(!live(y,u))return;
        U key=right?(2*y+modulus0-u)%modulus0:
                    times(product[all^used],y+modulus0-1);
        record<pass>(key,used);
        // One unit step at a time. Zero is fixed. At nonzero y a prime
        // with p not dividing y forces termination in at most p-2 steps.
        if(y)walk<pass>(used,right?2*y%modulus0:half(y));
        if(2*popcount(used)+2>=int(n))return;
        prepare<right>(used);
        for(auto t:steps[used]){
            unsigned v=used|t;
            U z=right?(2*y+product[v]+modulus0-u)%modulus0:
               half((times(product[t],y)+modulus0+1-product[t])%modulus0);
            walk<pass>(v,z);
        }
    }
    template<int pass>U generate(){
        num=0;
        for(auto &v:steps)v.clear();
        fill(generated.begin(),generated.end(),0);
        walk<pass>(0,0);
        cout<<"pass "<<pass<<" "<<num<<endl;
        return num;
    }
public:
    explicit Replay(vector<string> v):atoms(v),n(v.size()),all((1u<<n)-1),
        product(all+1,1),steps(all+1),generated(all+1),forward(n==17?26:22),reverse(n==17?24:20){
        sort(atoms.begin(),atoms.end());
        for(unsigned i=0;i<n;i++){
            U p=0;
            for(char c:atoms[i]){require('0'<=c&&c<='9');p=(10*p+c-'0')%modulus0;}
            for(unsigned t=0;t<(1u<<i);t++)product[t|(1u<<i)]=times(product[t],p);
        }
    }
    void verify(){
        U left=generate<0>();
        generate<1>();
        cout<<"retained "<<hits.size()<<endl;
        sort(hits.begin(),hits.end());
        require(generate<2>()==left);
        cout<<"equal "<<collision<<" possible "<<possible<<endl;
        require(possible==0);
    }
};

int main(int argc,char**argv){
    require(argc==17||argc==19);
    int r=stoi(argv[1]);
    require((r==315&&argc==19)||(r==385&&argc==17));
    cout<<r<<" 81 "<<(r-1)<<" "<<modulus0<<endl;
    Replay(vector<string>(argv+2,argv+argc)).verify();
}
