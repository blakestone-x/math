// Literal circular deletion counts for all 33 child circles, k=2,3,4 only.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using V=std::uint64_t;
using Word=std::array<int,34>;
using Key=std::array<V,3>;
constexpr int n=34;
constexpr std::array<int,33> p={13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21};
static V bit(int v){return V{1}<<(v-1);}
static V next(V a){V b=a&-a,y=a+b;return y|(((a^y)>>2)>>std::countr_zero(b));}
static V choose(int k){V z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
static Key key(const Word& q,V mask,int k){
    int j=0,r=0;
    const int lowest=std::countr_zero(((V{1}<<n)-1)&~mask)+1;
    while(q[j]!=lowest)++j;
    Key out{};
    for(int i=0;i<n;i++){
        int v=q[(j+i)%n];
        if(!(mask&bit(v))){
            V rank=v-1-std::popcount(mask&(bit(v)-1));
            out[r/12]|=rank<<(5*(r%12));r++;
        }
    }
    if(r!=n-k)throw 1;
    return out;
}
int main(){
    for(int e=0;e<n-1;e++){
        Word q{};
        int at=0;
        for(int j=0;j<n;j++)q[j]=j==e?n:p[at++];
        int breadth=2*n;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
            breadth=std::min(breadth,std::abs(q[i]-q[j])+std::min(j-i,n-j+i));
        std::cout<<e<<" "<<p[(e+n-2)%(n-1)]<<" "<<p[e]<<" "<<breadth;
        for(int k=2;k<=4;k++){
            std::vector<Key> x;
            x.reserve(choose(k));
            for(V a=(V{1}<<k)-1;a<(V{1}<<n);a=next(a))x.push_back(key(q,a,k));
            if(x.size()!=choose(k))return 2;
            std::sort(x.begin(),x.end());
            std::cout<<" "<<std::unique(x.begin(),x.end())-x.begin();
        }
        std::cout<<" "<<(key(q,bit(1)|bit(2)|bit(5),3)==key(q,bit(3)|bit(33)|bit(34),3))
                 <<" "<<(key(q,bit(1)|bit(2)|bit(18),3)==key(q,bit(16)|bit(33)|bit(34),3))<<"\n";
    }
}
