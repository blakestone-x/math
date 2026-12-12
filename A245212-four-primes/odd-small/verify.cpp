// A245212. Positive odd n with four distinct primes at most 256.
// Build using C++17, GMP C++ bindings and optionally OpenMP.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Z = mpz_class;
using u64 = std::uint64_t;
#ifdef ALTERNATE
constexpr unsigned mod_bits=20;
#else
constexpr unsigned mod_bits=30;
#endif
using Bases = std::array<unsigned,4>;
struct Row { Z h, s, u; };
struct Residue { u64 h, s; };

bool prime(unsigned n) {
    for(unsigned j = 2; j*j <= n; ++j) if(n%j == 0) return false;
    return n>=2;
}

struct Stats {
    u64 small=0, triples=0, survivors=0, candidates=0, equal=0;
};

Stats check(Bases primes) {
    const Z bound = Z(1) << 700;
    std::array<std::vector<Row>,4> rows;
    std::array<unsigned,4> cap{}, threshold{}, mod{};
    Stats stats;
    for(int i=0; i<4; ++i) {
        const unsigned p = primes[i];
        Z power=1, H=1, S=1;
        for(unsigned e=1; (power*=p)<bound; ++e) {
            H += (e+1)*power;
            S += power;
            rows[i].push_back({H,S,(e+1)*power});
        }
        cap[i] = rows[i].size();
        // Largest p^t below 2^mod_bits. All modular products then fit in 64 bits.
        mod[i]=1;
        while(u64(mod[i])*p < (1u<<mod_bits)) {
            mod[i]*=p;
            ++threshold[i];
        }
        if(!threshold[i] || threshold[i]>cap[i]) std::abort();
    }

    // Partition by the first exponent at least its threshold.
    for(int i=0; i<4; ++i) {
        unsigned p=primes[i], M=mod[i];
        int j=(i+1)%4, k=(i+2)%4, l=(i+3)%4;
        std::array<std::vector<Residue>,4> r;
        for(int x : {j,k,l}) {
            for(unsigned e=0; e<cap[x]; ++e) {
                const Row& z=rows[x][e];
                r[x].push_back({mpz_fdiv_ui(z.h.get_mpz_t(),M),
                                mpz_fdiv_ui(z.s.get_mpz_t(),M)});
            }
        }
        stats.triples += u64(cap[j])*cap[k]*cap[l];
        for(unsigned a=0; a<cap[j]; ++a) for(unsigned b=0; b<cap[k]; ++b) {
            const u64 H0=r[j][a].h*r[k][b].h%M;
            const u64 S0=(r[j][a].s*r[k][b].s%M)*(p-1)%M;
            for(unsigned c=0; c<cap[l]; ++c) {
                if((H0*r[l][c].h + u64(M)*M - S0*r[l][c].s)%M) continue;
                ++stats.survivors;
                const Row &x=rows[j][a], &y=rows[k][b], &z=rows[l][c];
                Z H=x.h*y.h*z.h, S=x.s*y.s*z.s, U=x.u*y.u*z.u;
#ifdef ALTERNATE
                Z delta=H-(p-1)*S;
                if(delta==0) std::abort();
                for(unsigned e=1;e<=cap[i] && delta%p==0;e++) {
                    delta/=p;
                    if(e<threshold[i]) continue;
                    ++stats.candidates;
                    const Row &t=rows[i][e-1];
                    if(H*t.h+S*t.s==2*U*t.u) ++stats.equal;
                }
#else
                Z den=H-(p-1)*S, num=p*H-2*(p-1)*U;
                if(den==0 && num==0) std::abort();
                if(den<0) {den=-den; num=-num;}
                if(den==0 || num<=0) continue;
                Z e=(p*den)/((p-1)*num)-1;
                if(e<threshold[i] || e>cap[i]) continue;
                ++stats.candidates;
                const Row &t=rows[i][e.get_ui()-1];
                if(H*t.h+S*t.s==2*U*t.u) ++stats.equal;
#endif
            }
        }
        cap[i]=threshold[i]-1;
    }
    // All four exponents below threshold.
    for(unsigned a=0; a<cap[0]; ++a) for(unsigned b=0; b<cap[1]; ++b)
    for(unsigned c=0; c<cap[2]; ++c) for(unsigned d=0; d<cap[3]; ++d) {
        const Row &x=rows[0][a], &y=rows[1][b], &z=rows[2][c], &t=rows[3][d];
        ++stats.small;
        if(x.h*y.h*z.h*t.h+x.s*y.s*z.s*t.s==2*x.u*y.u*z.u*t.u) ++stats.equal;
    }
    return stats;
}

int main() {
    std::vector<Bases> supports;
    for(unsigned j=5; j<256; j+=2) if(prime(j))
    for(unsigned k=j+2; k<256; k+=2) if(prime(k))
    for(unsigned l=k+2; l<256; l+=2) if(prime(l))
        if(3*j*k*l>4*(j-1)*(k-1)*(l-1)) supports.push_back({3,j,k,l});
    u64 small=0, triples=0, survivors=0, candidates=0, equal=0;
    #pragma omp parallel for schedule(dynamic) reduction(+:small,triples,survivors,candidates,equal)
    for(unsigned i=0; i<supports.size(); ++i) {
        Bases bases=supports[i];
#ifdef ALTERNATE
        std::reverse(bases.begin(), bases.end());
#endif
        Stats z=check(bases);
        small+=z.small; triples+=z.triples; survivors+=z.survivors;
        candidates+=z.candidates; equal+=z.equal;
    }
    std::cout<<"Prime sets: "<<supports.size()<<"\n"
             <<"All exponents below threshold: "<<small<<"\n"
             <<"Other-exponent triples: "<<triples<<"\n"
             <<"Passed divisibility: "<<survivors<<"\n"
             <<"Candidate last exponents in range: "<<candidates<<"\n"
             <<"Equalities: "<<equal<<"\n";
    return equal ? 1 : 0;
}
