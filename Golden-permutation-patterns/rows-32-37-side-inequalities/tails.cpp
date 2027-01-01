// Equal-pattern classes of subwords whose pattern can follow a new maximum.
// Input is the standardized word z,r with all values from 1 through its length.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int lim=40;
inline U bit(int i){return U(1)<<i;}
inline U below(int i){return bit(i)-1;}
struct Search{
    int n;
    U smaller[lim]{},eligible[lim]{},low=0,all;
    vector<U> group[lim][lim];
    U totals[lim]{},ranks[lim]{},masks[lim]{};
    explicit Search(const vector<int>& w):n(int(w.size())-1),all(below(n)){
        auto t=w;
        sort(t.begin(),t.end());
        for(int i=0;i<=n;i++)if(t[i]!=i+1)throw logic_error("permutation required");
        int record=0;
        for(int i=0;i<n;i++){
            int x=w[i+1];
            if(x<w[0])low|=bit(i);
            for(int j=0;j<n;j++){
                if(w[j+1]<x)smaller[i]|=bit(j);
                if(w[j+1]<record)eligible[i]|=bit(j);
            }
            record=max(record,x);
        }
    }
    // The current list contains all occurrences of one pattern.
    // 'front' adds the new position at the left. The other order adds it at the right.
    template<bool front> void visit(int k,const vector<U>& occ){
        auto children=group[k];
        U next=0,used=0,rankset=0;
        for(U w:occ){
            rankset|=bit(popcount(w&low));
            int first=countr_zero(w);
            U options;
            if constexpr(front)options=below(first);
            else options=all & ~below(int(bit_width(w)));
            while(options){
                int i=countr_zero(options);options&=options-1;
                U z=w|bit(i);
                int value=popcount(w&smaller[i]);
                if(children[value].size()>=bit(22))throw length_error("large class on another word");
                children[value].push_back(z);
                used|=bit(value);
                if(!(z&~eligible[front?i:first]))next|=bit(value);
            }
        }
        ++totals[k];ranks[k]+=popcount(rankset);masks[k]+=occ.size();
        while(used){
            int j=countr_zero(used);used&=used-1;
            if(next&bit(j))visit<front>(k+1,children[j]);
            children[j].clear();
        }
    }
    template<bool front> void run(){
        totals[0]=ranks[0]=masks[0]=1;
        vector<U> one;
        bool live=false;
        for(int i=0;i<n;i++){
            one.push_back(bit(i));
            if(eligible[i]&bit(i))live=true;
        }
        if(live)visit<front>(1,one);
        U a=0,b=0;
        for(int k=0;k<=n;k++){
            printf("%d %llu %llu %llu\n",k,(unsigned long long)totals[k],
                (unsigned long long)ranks[k],(unsigned long long)masks[k]);
            a+=totals[k];b+=ranks[k];
        }
        printf("total %llu %llu\n",(unsigned long long)a,(unsigned long long)b);
    }
};
int main(int argc,char**argv){
    if(argc<4||argc-2>lim)return 1;
    vector<int> w;
    for(int i=2;i<argc;i++)w.push_back(atoi(argv[i]));
    Search s(w);
    if(atoi(argv[1]))s.run<true>();else s.run<false>();
}
