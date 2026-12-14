// C++17. Read pairs "r, normalized unit mask" from the profile checker.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = std::uint64_t;
constexpr int npoints = 49*49;
static unsigned char dist[npoints][npoints];

void plane() {
    for (int i=0; i<npoints; ++i) {
        for (int j=0; j<npoints; ++j) {
            int x=i/49-j/49, y=i%49-j%49;
            dist[i][j] = (x*x+y*y)%49;
        }
    }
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
    bool contains(Set A, int k) const {
        int size=A.count();
        if (size<k) return false;
        if (k==1) return true;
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
        for (;;) {
            int v=rest.first();
            if (v<0) break;
            Set child;
            for (int j=0; j<W; ++j) child.w[j]=A.w[j]&adj[v].w[j];
            if (contains(child,k-1)) return true;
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
            A.add(i);
            const unsigned char* row=dist[P[i]];
            for (int j=0; j<n; ++j)
                adj[i].w[j/64] |= ((mask >> row[P[j]]) & U(1)) << (j%64);
        }
        return contains(A,k);
    }
};

bool test(int r, U mask) {
    std::vector<int> P;
    // (0,0) and (1,0) have indices 0 and 49.
    for (int i=0; i<npoints; ++i)
        if ((mask>>dist[0][i]) & (mask>>dist[49][i]) & U(1))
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

int main() {
#ifdef NDEBUG
    return 2;
#endif
    plane();
    long long n=0, survivors=0;
    int r;
    U mask;
    while (std::cin>>r>>mask) {
        assert(4<=r && r<=18 && (mask&2) && mask<(U(1)<<49));
        for (int j=0; j<49; j+=7) assert(((mask>>j)&1)==0);
        if (test(r,mask)) {
            ++survivors;
            std::cout << "survivor " << r << ' ' << mask << std::endl;
        }
        ++n;
    }
    assert(std::cin.eof());
    std::cout << "tested " << n << " survivors " << survivors << std::endl;
    assert(n==204148 && survivors==0);
}
