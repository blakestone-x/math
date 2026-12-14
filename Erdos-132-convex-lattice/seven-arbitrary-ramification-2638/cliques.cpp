// C++17. cliques tangent|local|carry|red < stream.dat
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
using U = std::uint64_t;
constexpr int npoints = 49*49;
std::string mode;
static unsigned char dist[npoints][npoints];

void plane() {
    for (int i=0; i<npoints; ++i) {
        for (int j=0; j<npoints; ++j) {
            if(mode=="carry"){
                int x=i/49-j/49, y=i%49-j%49;
                dist[i][j]=(x*x+y*y)%49;
                continue;
            }
            int x=(i/49)%7-(j/49)%7, y=i%7-j%7;
            int u=i/343-j/343, v=(i/7)%7-(j/7)%7;
            int c=(x*x+y*y)%7;
            int z=1;
            for(int a=0;a<7;a++) z=z*c%49;
            dist[i][j] = (z+14*(x*u+y*v+98))%49;
        }
    }
}

// Type -2 is neutral, -1 violates the unwanted form.
// Other types are all possible eta for V=eta*y (tangent), or
// just 0 for the zero-velocity form (red and local).
int type[npoints];
void initType(){
    for(int i=0;i<npoints;i++){
        int u=i/343, v=i/7%7, y=i%7;
        if(mode=="carry") type[i]=-1;
        else if(mode!="tangent") type[i]=(u||v)?-1:0;
        else if(y==0)type[i]=(u||v)?-1:-2;
        else{
            int j=1;while((y*j)%7!=1)++j;
            type[i]=(u*j%7)*7+(v*j%7);
        }
    }
}

int combine(int a,int b){
    if(a==-2)return b;
    if(b==-2 || a==b)return a;
    return -1;
}
template<int W> struct Bits {
    std::array<U,W> w{};
    void add(int i) { w[i/64] |= U(1)<<(i%64); }
    void erase(int i) { w[i/64] &= ~(U(1)<<(i%64)); }
    int count() const {
        int s=0;
        for (auto a:w) s+=__builtin_popcountll(a);
        return s;
    }
    int first() const {
        for (int j=0; j<W; ++j) if (w[j]) return 64*j+__builtin_ctzll(w[j]);
        return -1;
    }
};

template<int W> struct Graph {
    using Set=Bits<W>;
    std::array<Set,64*W> adj;
    int id[64*W];
    bool contains(Set A, int k,int already) const {
        int size=A.count();
        if (size<k) return false;
        int force=-1; Set fresh;
        if(already!=-1) {
            int cnt[49]={};int maxi=-1;
            if (already==-2) {
                for(Set T=A;;) {
                    int v=T.first();
                    if(v<0)break;
                    T.erase(v);
                    int u=type[id[v]];
                    if(u>=0) {if(++cnt[u]>maxi) {maxi=cnt[u];force=u;}}
                }
            } else force=already;
            if (force>=0) {
                for(Set T=A;;){
                    int v=T.first();if(v<0)break;
                    T.erase(v);
                    if(combine(force,type[id[v]])==-1)fresh.add(v);
                }
                if(fresh.first()<0)return false;
            }
        }
        if (k==1) {
            for(;;){
                int v=A.first();
                if(v<0)return false;
                A.erase(v);
                if(combine(already,type[id[v]])==-1) return true;
            }
        }
        // Greedily color independent classes. Every k-clique must
        // meet the residue after removing k-1 such classes.
        Set rest=A;
        for (int h=1; h<k; ++h) {
            Set V=rest;
            for (;;) {
                int v=V.first();
                if (v<0) break;
                rest.erase(v);
                --size;
                V.erase(v);
                for (int j=0; j<W; ++j) V.w[j] &= ~adj[v].w[j];
            }
            if (size<k-h) return false;
        }
        // A clique escaping a proposed common type must also
        // hit fresh. Either hitting set alone suffices for branching.
        if(force>=0) {
            bool covers=true;
            for(int q=0;q<W;q++)if(rest.w[q]&~fresh.w[q])covers=false;
            if(!covers)rest=fresh;
        }
        for (;;) {
            int v=rest.first();
            if (v<0) break;
            Set child;
            for (int j=0; j<W; ++j) child.w[j]=A.w[j]&adj[v].w[j];
            if (contains(child,k-1,combine(already,type[id[v]]))) return true;
            A.erase(v);
            rest.erase(v);
        }
        return false;
    }
    bool test(const std::vector<int>& P, U mask, int k) {
        int n=static_cast<int>(P.size());
        assert(n<=64*W);
        Set A;
        for (int i=0; i<n; ++i) {
            id[i]=P[i];
            A.add(i);
            const unsigned char* row=dist[P[i]];
            for (int j=0; j<n; ++j)
                adj[i].w[j/64] |= ((mask >> row[P[j]]) & U(1)) << (j%64);
        }
        return contains(A,k,-2);
    }
};

bool test(int r, U mask, U spokes) {
    std::vector<int> P;
    // (0,0) and (1,0) have indices 0 and 49.
    for (int i=0; i<npoints; ++i)
        if ((spokes>>dist[0][i]) & (mask>>dist[49][i]) & U(1))
            P.push_back(i);
    int n=static_cast<int>(P.size());
    if (n<=128) return Graph<2>{}.test(P,mask,2*r);
    if (n<=192) return Graph<3>{}.test(P,mask,2*r);
    if (n<=256) return Graph<4>{}.test(P,mask,2*r);
    if (n<=320) return Graph<5>{}.test(P,mask,2*r);
    if (n<=384) return Graph<6>{}.test(P,mask,2*r);
    if (n<=448) return Graph<7>{}.test(P,mask,2*r);
    if (n<=512) return Graph<8>{}.test(P,mask,2*r);
    if (n<=768) return Graph<12>{}.test(P,mask,2*r);
    return Graph<38>{}.test(P,mask,2*r);
}


int main(int argc,char** argv){
#ifdef NDEBUG
    return 2;
#endif
    assert(argc==2);
    mode=argv[1];
    assert(mode=="tangent"||mode=="red"||mode=="carry"||mode=="local");
    plane();
    initType();
    int tries[19]={}, yes[19]={};
    int total=0, survivors=0, r;
    U mask, spokes;
    while(std::cin>>r){
        std::cin>>mask;
        spokes=mask;
        if(mode=="red") std::cin>>spokes;
        assert(std::cin && 1<=r && r<=18 && (spokes&2) && !(spokes&~mask) && mask<(U(1)<<49));
        for(int j=0;j<49;j+=7) assert(((mask>>j)&1)==0);
        ++tries[r]; ++total;
        if(test(r,mask,spokes)){
            ++yes[r]; ++survivors;
            std::cout<<r<<" "<<mask;
            if(mode=="red")std::cout<<" "<<spokes;
            std::cout<<"\n";
        }
    }
    assert(std::cin.eof());
    for(int j=1;j<=18;++j)if(tries[j])
        std::cerr<<mode<<" threshold "<<j<<" tests "<<tries[j]<<" survivors "<<yes[j]<<"\n";
    std::cerr<<mode<<" total "<<total<<" survivors "<<survivors<<"\n";
}
