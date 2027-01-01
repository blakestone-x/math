// Independent full score and length profile by position masks. C++20.
// With no arguments, compare against direct standardization on small inputs.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <memory>
#include <random>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Word=vector<int>;
using Profile=vector<Mask>;
constexpr int limit=40;
Mask digit(int k){return Mask(1)<<k;}

struct Counter{
    int n;
    vector<Mask> invalid;
    // atom uses REVERSED position bits for comparing occurrences.
    // compatible and next use ordinary target-position bits for extension.
    Mask all, atom[limit], up[64]{}, down[64]{}, disallow[limit][limit];
    Mask compatible[limit][limit][limit], next[limit][limit];
    Mask visits=0, counted=0;
    Mask keep=0, on=0, off=0;
    explicit Counter(const Word& v):n(int(v.size())),all(digit(n)-1){

        for(int j=0;j<64;j++)for(int k=0;k<64;k++){
            if((k&j)==j)up[j]|=digit(k);
            if((k&j)==k)down[j]|=digit(k);
        }
        for(int i=0;i<n;i++)atom[i]=digit(n-1-i);
        for(int i=0;i<n;i++)for(int j=0;j<n;j++){
            Mask t=0;
            for(int k=0;k<n;k++){
                // A common fixed point must be outside both closed intervals.
                if((i-k)*(j-k)<=0||(v[k]-v[i])*(v[k]-v[j])<=0)t|=atom[k];
                Mask q=0;
                for(int l=j+1;l<n;l++)
                    if(k!=l && ((v[i]<v[k])==(v[j]<v[l])))q|=digit(l);
                compatible[i][j][k]=q;
            }
            disallow[i][j]=t;
        }
    }
    // Mark all chosen U X for X a subset of extra. Process 64 masks at once.
    inline void exclude(Mask chosen,Mask extra){
        Mask base=chosen>>6;
        if(!extra){
            invalid[base]|=digit(chosen&63);
            return;
        }
        Mask pattern=up[chosen&63]&down[(chosen|extra)&63];
        Mask m=extra>>6, p=0;
        do{
            invalid[base+p]|=pattern;
            p=(p-m)&m;
        }while(p!=0);
    }
    // Record an increasing list of matched positions i -> j with i != j.
    // Every added target must satisfy all comparisons with earlier targets.
    void extend(int depth,int i,int j,Mask chosen,Mask extra){
        if(atom[i]&off)return;
        chosen|=atom[i]; extra&=~disallow[i][j];
        // Earlier positions can only be supplied now as common fixed points.
        // The mask -atom[i] selects the reversed bits for positions 0,...,i.
        Mask missing=on&~(chosen|extra);
        if(missing & (-atom[i]))return;
        ++visits;
        if(!missing) {
            ++counted;
            exclude(chosen&keep,extra&keep);
        }
        if(i+1>=n||j+1>=n)return;
        auto row=next[depth],old=next[depth-1];
        for(int k=n-1;k>i;--k){
            Mask hits=row[k]=old[k]&compatible[i][j][k];
            while(hits){
                int l=countr_zero(hits); hits&=hits-1;
                extend(depth+1,k,l,chosen,extra);
            }
        }
    }
    Profile slice(int fixed,Mask value){
        int live=n-fixed;
        keep=digit(live)-1;
        on=value<<live;
        off=all^(keep|on);
        invalid.assign(1+(keep>>6),0);
        for(int i=0;i<n;i++)next[0][i]=all;
        // At the first difference the source has the earlier position.
        for(int i=n-2;i>=0;i--)
            for(int j=i+1;j<n;j++)extend(1,i,j,0,all);
        Mask by_size[7]{};
        for(int j=0;j<64;j++)by_size[popcount(unsigned(j))]|=digit(j);
        Profile counts(n+1);
        for(size_t h=0;h<invalid.size();++h){
            Mask valid=~invalid[h];
            if(live<6)valid&=digit(int(digit(live)))-1;
            int t=popcount(h)+popcount(value);
            for(int k=0;k<=min(6,live);k++)counts[t+k]+=popcount(valid&by_size[k]);
        }
        return counts;
    }
    Profile solve(int fixed, bool progress=false){
        if(fixed<0||fixed>n)throw invalid_argument("bad number of fixed bits");
        Profile counts(n+1);
        for(Mask value=0;value<digit(fixed);++value){
            auto parts=slice(fixed,value);
            for(int j=0;j<=n;j++)counts[j]+=parts[j];
            if(progress)cerr<<"prefix "<<value<<" score "<<accumulate(parts.begin()+1,parts.end(),Mask(0))
                            <<" cumulative visits "<<visits<<" marked families "<<counted<<endl;
        }
        if(counts[0]!=1)throw runtime_error("empty mask");
        counts.erase(counts.begin());
        return counts;
    }
};

Profile direct(const Word& w){
    int n=int(w.size());
    set<Word> seen;
    Profile result(n);
    for(Mask t=1;t<digit(n);t++){
        Word pattern;
        for(int i=0;i<n;i++)if((t>>i)&1){
            int less=0;
            for(int j=0;j<n;j++)if((t>>j&1)&&w[j]<w[i])++less;
            pattern.push_back(less);
        }
        if(seen.insert(pattern).second)++result[pattern.size()-1];
    }
    return result;
}
void tests(){
    mt19937 e(34);int total=0;
    for(int n=1;n<=14;n++){
        Word v(n);iota(v.begin(),v.end(),1);
        auto verify=[&]{
            auto c=make_unique<Counter>(v);
            auto expected=direct(v);
            for(int d=0;d<=min(n,4);d++)
                if(c->solve(d)!=expected)throw runtime_error("profile mismatch");
            total++;
        };
        if(n<=6){do{verify();}while(next_permutation(v.begin(),v.end()));}
        else for(int j=0;j<30;j++){shuffle(v.begin(),v.end(),e);verify();}
    }
    cout<<"verified "<<total<<" profiles\n";
}
int main(int argc,char**argv){
    if(argc==1){tests();return 0;}
    Word w;
    if(argc<3)throw invalid_argument("use number of prefix bits, then word");
    int fixed=stoi(argv[1]);
    for(int i=2;i<argc;i++)w.push_back(stoi(argv[i]));
    Word v=w;sort(v.begin(),v.end());
    if(v.size()>limit)throw invalid_argument("word too long");
    for(int i=0;i<int(v.size());i++)if(v[i]!=i+1)throw invalid_argument("use 1..n");
    auto c=make_unique<Counter>(w);
    auto counts=c->solve(fixed,true);
    cout<<accumulate(counts.begin(),counts.end(),Mask(0))<<" "<<c->visits;
    for(auto x:counts)cout<<" "<<x;
    cout<<endl;
}
