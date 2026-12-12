#include <iostream>
#include <cstdint>
#include <cassert>
#include <algorithm>
#include <vector>
using namespace std;
using M=__uint128_t;
constexpr M bit(int x){return M(1)<<x;}
int largest(M x){
    assert(x);
    uint64_t h=x>>64;
    return h ? 127-__builtin_clzll(h) : 63-__builtin_clzll(uint64_t(x));
}
int least(M x){return largest(x&-x);}
uint64_t nodes,blocks;
bool prove(M A,int n,int sum,int d);
bool choose(M A, M highs,M avail,int n,int sum,int d,int rest,int slots){
    if(rest==0){
        ++blocks;
        for(M w=highs;w;w&=w-1){
            int v=least(w);
            if(!prove(A^bit(v),n-1,sum-v,v))return false;
        }
        return true;
    }
    if(!slots||rest<2)return false;
    avail&=bit(rest+1)-1;
    while(avail){
        int v=largest(avail);avail^=bit(v);
        if(v*slots<rest)return false;
        if(choose(A^bit(v),highs,avail,n-1,sum-v,d,rest-v,slots-1))return true;
    }
    return false;
}
bool prove(M A,int n,int sum,int d){
    ++nodes;
    M high=0;
    int h=0,s=0;
    for(M live=A;live;){
        if(3*h+1>n||2*s+d>sum)break;
        int x=largest(live);live^=bit(x);
        if(x<=d && choose(A^bit(x),high,live,n-1,sum-x,d,d-x,n-3*h-1))return true;
        high|=bit(x);++h;s+=x;
    }
    return false;
}
int main(){
    for(int m=8;m<=84;++m){
        M A=(bit(m+1)-4)^bit(m-6);
        nodes=blocks=0;
        bool b=prove(A,m-2,m*(m+1)/2-1-(m-6),m-7);
        assert(!b);
        cout<<m<<" "<<nodes<<" "<<blocks<<endl;
    }
}
