// g++ -O3 -std=c++17 turns.cpp -o turns && ./turns
// Independent whole-turn minimax. Each below-gap prefix can be sorted
// increasingly without changing its legality; the final pick is arbitrary.
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
constexpr int N=20;
signed char cached[1<<N][N+1];
int countByOutcome[3][3];
int eval(int set,int d);
int complete(int set,int d,int last) {
    int best=-1;
    for (int ps=set;ps;ps&=ps-1) {
        int n=__builtin_ctz(ps)+1, after=set^(1<<(n-1));
        if(n>=d)best=max(best,-eval(after,n-d));
        else if(n>last)best=max(best,complete(after,d-n,n));
        if(best==1)break;
    }
    return best;
}
int eval(int set,int d) {
    if(!set)return d?-1:0;
    auto &v=cached[set][d];
    if(!v)v=2+complete(set,d,0);
    return v-2;
}
int main(){
    int missing=0;
    for(int n=1;n<=N;n++)for(int set=1;set<(1<<n);set++) {
        int h=n-__builtin_popcount(set);
        if(4*n<24*(h+1))continue;
        for(int d=n;7*d>=3*n+24*(h+1);d--){
            if(!(set & (1<<(d-1)))){
                if(7*d<3*n+31*h+48)continue;
                missing++;
            }
            int v=eval(set,d);
            assert(v>=0 && h<=2);
            countByOutcome[h][v+1]++;
        }
    }
    cout<<"whole-turn minimax through N=20; losses, draws, wins\n";
    for(int h=0;h<=2;h++){
        cout<<"h="<<h<<":";
        for(int v:countByOutcome[h])cout<<' '<<v;
        cout<<'\n';
    }
    cout<<"covered missing-deficit states: "<<missing<<"\n";
}
