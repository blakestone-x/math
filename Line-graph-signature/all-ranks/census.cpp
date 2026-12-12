// Direct check of the acyclic-matching inequality. Standard C++17, no libraries.
// Graphs are deduplicated using exhaustive individualization and color refinement.
// Generate by adding open ears to cycles. Every simple 2-connected graph has
// an open ear decomposition, and the intermediate degrees can never exceed 3.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Mask = unsigned;
static int pop(Mask m){return __builtin_popcount(m);}
static int first(Mask m){return __builtin_ctz(m);}
struct Graph {
    int n = 0;
    array<Mask,17> nb{};
    void add(int i,int j){
        assert(i!=j && !(nb[i]&(1u<<j)));
        nb[i]|=1u<<j; nb[j]|=1u<<i;
    }
    // Ordered cells, represented by bit masks. Refinement splits cells by
    // neighbor counts in existing cells. A discrete leaf encodes every edge.
    using Cells = vector<Mask>;
    string canon(Cells P) const {
        for(size_t i=0;i<P.size();) {
            Mask test=P[i++];
            Cells next;
            for(auto cell:P){
                if(pop(cell)==1){next.push_back(cell);continue;}
                Mask groups[4]={};
                for(auto x=cell;x;x&=x-1)
                    groups[pop(nb[first(x)]&test)] |= x&-x;
                for(auto part:groups)if(part)next.push_back(part);
            }
            if(next.size()!=P.size()){P=move(next);i=0;}
        }
        int k=-1,best=99;
        for(int i=0;i<(int)P.size();++i)if(pop(P[i])>1 && pop(P[i])<best){k=i; best=pop(P[i]);}
        if(k<0){
            string s;
            for(int i=0;i<n;i++){
                unsigned row=0;
                for(int j=0;j<n;j++)if(nb[first(P[i])]&P[j])row|=1u<<j;
                s+=char(row&255); s+=char((row>>8)&255);
            }
            return s;
        }
        string res;
        for(auto t=P[k];t;t&=t-1){
            auto Q=P;
            Mask bit=t&-t;
            Q[k]^=bit;
            Q.insert(Q.begin()+k,bit);
            string code=canon(move(Q));
            if(res.empty()||code<res)res=move(code);
        }
        return res;
    }
    // Independently decide if a given induced subgraph is a forest with
    // a perfect matching. First require acyclicity, then peel forced pairs.
    bool works(Mask set) const{
        Mask s=set;
        while(s){
            Mask old=s;
            for(auto x=s;x;x&=x-1)if(pop(nb[first(x)]&s)<=1)s^=x&-x;
            if(old==s)return false;
        }
        while(set){
            Mask old=set;
            for(auto x=set;x;x&=x-1){
                auto v=nb[first(x)]&set;
                if(!v)return false;
                if(pop(v)==1){set^=v|(x&-x);break;}
            }
            if(old==set)return false;
        }
        return true;
    }
    bool has(int k)const {
        for(Mask s=(1u<<n)-1;s;s--)if(pop(s)==2*k && works(s))return true;
        return k==0;
    }
};
int main(int argc,char**argv){
    const int N=argc>1?stoi(argv[1]):12;
    if(N<3||N>16)return 2;
    vector<map<string,Graph>> layer(N+1);
    long long total=0, tight=0;
    auto insert=[&](Graph g){
        auto code=g.canon({(1u<<g.n)-1});
        layer[g.n].emplace(move(code),g);
    };
    cout<<"order  graphs  tight\n";
    for(int n=3;n<=N;n++){
        Graph cycle;cycle.n=n;
        for(int i=0;i<n;i++)cycle.add(i,(i+1)%n);
        insert(cycle);
        // Iterate chord additions to closure, independent of map order.
        vector<Graph> work;
        for(auto& kv:layer[n])work.push_back(kv.second);
        int eq=0;
        for(size_t idx=0;idx<work.size();idx++){
            Graph g=work[idx];int R=0;
            for(int i=0;i<n;i++)R+=pop(g.nb[i])==2;
            int q=(n-R)/2+R, h=(q-1)/2;
            if(!g.has(h)){
                cerr<<"COUNTEREXAMPLE n="<<n<<" h="<<h<<" rows";
                for(int j=0;j<n;j++)cerr<<" "<<g.nb[j];
                cerr<<"\n";return 1;
            }
            eq+=!g.has(h+1);
            for(int a=0;a<n;a++)if(pop(g.nb[a])==2)
            for(int b=0;b<a;b++)if(pop(g.nb[b])==2)
            for(int d=0;d+n<=N;d++){
                if(!d && (g.nb[a]&(1u<<b)))continue;
                Graph child=g;int last=a;
                for(int j=0;j<d;j++) {child.add(last,child.n);last=child.n++;}
                child.add(last,b);
                auto count=layer[n].size();insert(child);
                if(layer[n].size()!=count)work.push_back(child);
            }
        }
        total+=work.size(); tight+=eq;
        cout<<n<<"  "<<work.size()<<"  "<<eq<<endl;
        layer[n].clear();
    }
    cout<<"Total "<<total<<", tight "<<tight<<", no violations.\n";
}
