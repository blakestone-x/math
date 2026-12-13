// Independent coverage check for the 2,784 shared input classes.
// C++17 with -I pointing to the vertex-201 source directory.
#include "profiles.hpp"
#include <numeric>

unsigned full, mat[7], words[512], nw, weight[2048];
long long count_rows(int d,unsigned same,unsigned one,unsigned two,unsigned three) {
    // All columns, including zero columns, are fixed at the outset.
    if (d==7) return 1;
    unsigned required=d==4 ? full^one : d==5 ? full^two : d==6 ? full^three : 0;
    if (weight[required]>6) return 0;
    long long n=0;
    for (unsigned i=0;i<nw;i++) {
        unsigned u=words[i];
        if ((required&~u) || (same&u&~(u<<1))) continue;
        int j=0;
        for (;j<d;j++) {
            unsigned c=weight[u&mat[j]];
            if(c!=3 && c!=4) break;
        }
        if (j!=d) continue;
        mat[d]=u;
        n+=count_rows(d+1,same&~(u^(u<<1)),one|u,two|(one&u),three|(two&u));
    }
    return n;
}
using Code=array<unsigned char,11>;
Code make_code(const Rows& r,array<int,7> order){
    Code key{};
    for (int j=0;j<7;j++)
        for (unsigned u=r[order[j]];u;u&=u-1) key[__builtin_ctz(u)]|=1u<<j;
    sort(key.begin(),key.end());
    return key;
}
int main() {
    for(int i=0;i<2048;i++)weight[i]=__builtin_popcount(i);
    census::build();
    long long multiplicity[12]={},classes[12]={};
    set<Code> reps;
    for(auto r:census::list) {
        unsigned cols=0;
        for (auto m:r) cols|=m;
        int s=weight[cols];
        int aut=0;
        array<int,7> order{0,1,2,3,4,5,6};
        Code base=make_code(r,order),small=base;
        do {
            Code z=make_code(r,order);
            if (z==base)aut++;
            small=min(small,z);
        } while (next_permutation(order.begin(),order.end()));
        assert(reps.insert(small).second);
        assert(aut && 5040%aut==0);
        multiplicity[s]+=5040/aut;
        classes[s]++;
    }
    for(int s=6;s<=11;s++) {
        full=(1u<<s)-1; nw=0;
        for(unsigned i=0;i<=full;i++) if(weight[i]==6)words[nw++]=i;
        long long labelled=count_rows(0,full-1,0,0,0);
        assert(labelled==multiplicity[s]);
        cout<<"points="<<s<<" classes="<<classes[s]<<" ordered="<<labelled
            <<" orbit sum="<<multiplicity[s]<<endl;
    }
}
