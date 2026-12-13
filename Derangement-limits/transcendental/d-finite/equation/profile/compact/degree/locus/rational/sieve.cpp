// Exhaust all primitive [a:b:c] of height <= 32,768, a>0 and c!=0.
// Residues of b,c in each table refer to the monic polynomial.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

#ifdef NDEBUG
#error "Enable assertions"
#endif

constexpr int H = 32768, N = 6;
constexpr std::array<int, N> primes = {149,151,157,163,173,181};
constexpr int words = (2*H+1+63)/64;
using u64 = std::uint64_t;

struct Data {
    int p;
    std::vector<std::vector<int>> possible;
    std::vector<std::vector<unsigned char>> good;
    std::vector<int> inv;
    std::vector<std::array<u64,words>> bits;

    void load(int m) {
        p = m;
        possible.resize(p);
        good.assign(p, std::vector<unsigned char>(p));
        std::ifstream in("p"+std::to_string(p)+".txt");
        assert(in);
        int b,c;
        while (in >> b >> c) {
            assert(0 <= b && b < p && 0 < c && c < p && !good[c][b]);
            possible[c].push_back(b);
            good[c][b] = 1;
        }
        assert(in.eof());
        inv.resize(p);
        for (int i = 1; i < p; ++i) {
            int j = 1;
            while (j < p && i*j%p != 1) ++j;
            assert(j < p);
            inv[i] = j;
        }
        bits.resize(p);
        for (int a = 0; a < p; ++a) {
            bits[a].fill(0);
            for (int c = -H; c <= H; ++c) {
                if (c == 0) continue;
                int r = (c%p+p)*inv[a]%p;
                // r==0 means that the prime does not constrain this pair.
                if (r == 0 || !possible[r].empty())
                    bits[a][(c+H)/64] |= u64(1) << ((c+H)%64);
            }
        }
    }
};

int main() {
    std::array<Data,N> D;
    for (int j = 0; j < N; ++j) D[j].load(primes[j]);
    u64 pairs=0, lifts=0, primitive=0;
    for (int a = 1; a <= H; ++a) {
        int A[N], I[N];
        const u64* masks[N];
        for (int j = 0; j < N; ++j) {
            A[j] = a%primes[j];
            I[j] = D[j].inv[A[j]];
            masks[j] = D[j].bits[A[j]].data();
        }
        for (int w = 0; w < words; ++w) {
            u64 mask = ~u64(0);
            for (int j = 0; j < N; ++j) mask &= masks[j][w];
            while (mask) {
                const int c = 64*w + __builtin_ctzll(mask) - H;
                mask &= mask-1;
                ++pairs;
                int R[N], active[N], n=0;
                for (int j = 0; j < N; ++j) {
                    int p=primes[j];
                    R[j]=(c%p+p)*I[j]%p;
                    if (R[j]) active[n++]=j;
                }
                // Each of a,c is divisible by at most two of the six primes.
                assert(n>=2);
                const int i=active[0], j=active[1];
                const int p=primes[i], q=primes[j], M=p*q;
                const int inv=D[j].inv[p%q];
                for (int u : D[i].possible[R[i]]) {
                    int x=A[i]*u%p;
                    for (int v : D[j].possible[R[j]]) {
                        int y=A[j]*v%q;
                        int t=x+p*((y+q-x)*inv%q); // p<q
                        // t in [0,M). Subtract all periods down to -H.
                        for (int b=t-(t+H)/M*M; b<=H; b+=M) {
                            ++lifts;
                            bool ok=true;
                            for (int h=2; h<n; ++h) {
                                int k=active[h], z=primes[k];
                                if (!D[k].good[R[k]][(b%z+z)*I[k]%z]) {
                                    ok=false;
                                    break;
                                }
                            }
                            if (ok && std::gcd(a,std::gcd(b,c))==1) {
                                ++primitive;
                                std::cout << a << ' ' << b << ' ' << c << '\n';
                            }
                        }
                    }
                }
            }
        }
    }
    std::cerr<<"height "<<H<<" pairs "<<pairs<<" lifts "<<lifts
             <<" primitive "<<primitive<<"\n";
}
