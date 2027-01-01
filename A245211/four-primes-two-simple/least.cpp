// First prime > x and <= U dividing H_i(x)/gcd(H_i(x),C), or zero.
// C++20. The input form is i j x U. Integer operations use at most 64 bits.
#include <algorithm>
#include <cstdint>
#include <cmath>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using u=uint64_t;
struct Task{u i,j,x,U;};
u power(u x,u n,u mod){
    u z=1;
    while(n){
        if(n&1)z=z*x%mod;
        n>>=1;
        if(n)x=x*x%mod;
    }
    return z;
}
int main(){
    vector<Task> work;
    u i,j,x,b,lim=2;
    while(cin>>i>>j>>x>>b){
        if(j<4||j>113||i<4||i>113||x<=2||b<=x||b>1000000000)throw logic_error("bound");
        lim=max(lim,b);
        work.push_back({i,j,x,b});
    }
    if(!cin.eof())throw logic_error("input");
    vector<bool> live(lim+1,true);
    for(u d=2;d*d<=lim;++d)if(live[d])
        for(u m=d*d;m<=lim;m+=d)live[m]=false;
    vector<unsigned> primes;
    for(u d=2;d<=lim;++d)if(live[d])primes.push_back(d);
    for(auto [e,j2,t,B]:work){
        u answer=0;
        for(auto it=upper_bound(primes.begin(),primes.end(),t);it!=primes.end()&&*it<=B;it++){
            u r=*it;
            u C=4*(e+1)*(j2+1)+1;
            if(C%r==0 && (C!=r || r>20000))throw logic_error("C");
            u m=(C%r==0?r*r:r);
            if(((((e+1)*t-(e+2))%m)*power(t,e+1,m)+1)%m==0){answer=r;break;}
        }
        cout<<answer<<'\n';
    }
}
