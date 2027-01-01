// Independent interval computation in quotient coordinates, C++20.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using Span=pair<int,int>; // Half-open
struct Move{int src,div,carry,constant;};
struct State{
    vector<Move> arrivals;
    vector<Span> ranges;
};
int N,rad;
int idx(int x,int y){return x*(N+1)+y;}
int main(int argc,char **argv){
    N=argc>1?stoi(argv[1]):53;
    if(N<1 || N>4096)throw invalid_argument("size");
    rad=8*N*N;
    vector<State> states((N+1)*(N+1));
    vector<int> active;
    vector<Span> box(states.size());
    vector<vector<int>> ds(2*N+1);
    for(int d=1;d<=2*N;d++)for(int k=d;k<=2*N;k+=d)ds[k].push_back(d);
    for(int a=1;a<=N;a++)for(int b=1;b<=N;b++)if(gcd(a,b)==1){
        int u=idx(a,b);
        active.push_back(u);
        // z = 2t + a + b
        box[u]={-(rad+a+b)/2,(rad-a-b)/2+1};
        states[u].ranges.push_back(box[u]);
        for(int d:ds[a+b]){
            if(!(d&1) != ((a&b&1)!=0))continue;
            int c=(a+b)/d;
            if(c>N)continue;
            int delta=d%2?0:d/2;
            int C=((d-1)*b)/2-c;
            states[idx(b,c)].arrivals.push_back({u,d,delta,C});
        }
    }
    vector<vector<Span>> temp(states.size());
    vector<int> head;
    vector<Span> fragments;
    auto record=[&](int k){
        uint64_t intervals=0,values=0;
        for(int u:active){
            intervals+=states[u].ranges.size();
            for(auto [x,y]:states[u].ranges)values+=y-x;
        }
        cout<<k<<" "<<active.size()<<" "<<intervals<<" "<<values<<endl;
    };
    record(0);
    for(int it=1;it<=2000;it++){
        head.clear();
        for(int u:active){
            fragments.clear();
            auto [L,R]=box[u];
            for(auto [s,d,m,h]:states[u].arrivals){
                int extra=rad+N+d; // add a multiple of d to make ceiling divisions unsigned
                int shift=(extra/d+2)*d;
                for(auto [x,y]:states[s].ranges){
                    // x <= d*k + m < y and t' = h-k
                    int k=(x-m+shift+d-1)/d-shift/d;
                    int l=(y-m+shift+d-1)/d-shift/d;
                    int s1=max(L,h-l+1),s2=min(R,h-k+1);
                    if(s1<s2)fragments.emplace_back(s1,s2);
                }
            }
            if(fragments.empty())continue;
            sort(fragments.begin(),fragments.end(),[](auto x,auto y){return x.second>y.second;});
            auto& dst=temp[u];
            for(auto [x,y]:fragments){
                if(dst.empty()||y<dst.back().first)dst.emplace_back(x,y);
                else dst.back().first=min(x,dst.back().first);
            }
            head.push_back(u);
        }
        for(int u:active){
            states[u].ranges.swap(temp[u]);
            vector<Span>().swap(temp[u]);
        }
        head.swap(active);
        record(it);
        if(active.empty())return 0;
    }
    throw logic_error("states remain");
}
