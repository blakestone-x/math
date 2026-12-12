// Exact enumeration for 2^a p^b q^c. Build with or without -fopenmp.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using Count = std::uint64_t;
using Z = mpz_class;

bool prime(unsigned p) {
    for (unsigned d = 2; d*d <= p; ++d) if (p % d == 0) return false;
    return p >= 2;
}

// Largest positive exponent e with r^e < 2^700 (zero if none).
unsigned exponent_bound(unsigned r) {
    const Z limit = Z(1) << 700;
    Z power = r;
    unsigned e = 0;
    while (power < limit) { power *= r; ++e; }
    return e;
}

int main() {
    const Z limit = Z(1) << 700;
    Count pairs = 0, tuples = 0, parity = 0, gaps = 0;
    Count candidates = 0, tests = 0, hits = 0;

    #pragma omp parallel for schedule(dynamic) reduction(+:pairs,tuples,parity,gaps,candidates,tests,hits)
    for (unsigned p = 3; p <= 1403; p += 2) {
        if (!prime(p)) continue;
        const unsigned bmax = exponent_bound(p), cmax = exponent_bound(p+2);
        for (unsigned a = 1; a < std::min(700u, 2*p); ++a) {
            const unsigned t = a+1;
            if (p > 2*t+2) continue;
            ++pairs;
            const Z x = Z(1) << t;
            const Z H2 = a*x+1, S2 = x-1;
            Z y = 1, Hp = 1, Sp = 1;
            for (unsigned b = 1; b <= bmax; ++b) {
                y *= p;
                Hp += (b+1)*y;
                Sp += y;
                const Z A = H2*Hp, J = S2*Sp;
                const Z M = x*t*(b+1)*y;
                const Z step = M-A;
                Z g, L, q, z, Hq, Sq, Q;
                for (unsigned c = 1; c <= cmax; ++c) {
                    ++tuples;
                    bool odd_H = b%4 <= 1 && c%4 <= 1;
                    bool odd_S = b%2 == 0 && c%2 == 0;
                    if (odd_H != odd_S) { ++parity; continue; }
                    g = (c+1)*step-J;
                    if (g <= 0) continue;
                    ++gaps;
                    L = c*A+J;
                    // q = ceil(L/g). Discard q <= p before division.
                    if (L <= p*g) continue;
                    mpz_cdiv_q(q.get_mpz_t(), L.get_mpz_t(), g.get_mpz_t());
                    if (mpz_even_p(q.get_mpz_t())) continue;
                    ++candidates;
                    if ((mpz_sizeinbase(q.get_mpz_t(), 2)-1)*c >= 700) continue;
                    mpz_pow_ui(z.get_mpz_t(), q.get_mpz_t(), c);
                    if (z >= limit) continue;
                    ++tests;
                    // Compute the equality multiplied by (q-1)^2.
                    Q = q-1;
                    Hq = ((c+1)*Q-1)*q*z+1;
                    Sq = (q*z-1)*Q;
                    if (A*Hq+J*Sq == M*(c+1)*z*Q*Q) {
                        ++hits;
                        #pragma omp critical
                        std::cerr << "Candidate: " << a << ' ' << p << ' ' << b
                                  << ' ' << q << ' ' << c << '\n';
                    }
                }
            }
        }
    }
    std::cout << "Pairs (a,p): " << pairs
              << "\nTuples (a,p,b,c): " << tuples
              << "\nExcluded by parity: " << parity
              << "\nPositive gaps after parity: " << gaps
              << "\nOdd candidates q > p: " << candidates
              << "\nExact tests with q^c < 2^700: " << tests
              << "\nEqualities: " << hits << '\n';
    return hits ? 1 : 0;
}
