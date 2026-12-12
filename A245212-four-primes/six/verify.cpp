// Check all 2^a 3^b p^c q^d with 5 <= p < q.
// Only GMP integer arithmetic is used for unbounded quantities.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using Z = mpz_class;
using Count = std::uint64_t;
constexpr unsigned bits = 900;

unsigned exponent_bound(unsigned r) {
    Z power = r;
    unsigned e = 0;
    while (mpz_sizeinbase(power.get_mpz_t(), 2) <= bits) {
        power *= r;
        ++e;
    }
    return e;
}

bool prime(unsigned p) {
    for (unsigned j = 2; j*j <= p; ++j) if (p%j == 0) return false;
    return p >= 2;
}

int main() {
    std::vector<unsigned> primes, cmax, dmax;
    for (unsigned p = 5; p <= 10000; p += 2) {
        if (!prime(p)) continue;
        primes.push_back(p);
        cmax.push_back(exponent_bound(p));
        dmax.push_back(exponent_bound(p+2));
    }
    const unsigned bmax = exponent_bound(3);
    Count triples = 0, partial = 0, equal_partial = 0;
    Count tuples = 0, surviving = 0, tests = 0, hits = 0;
    unsigned largest = 0;
    #pragma omp parallel for schedule(dynamic) reduction(max:largest) reduction(+:triples,partial,equal_partial,tuples,surviving,tests,hits)
    for (unsigned b = 1; b <= bmax; ++b) {
        Z y;
        mpz_ui_pow_ui(y.get_mpz_t(), 3, b);
        const Z H3 = ((2*b+1)*3*y+1)/4, S3 = (3*y-1)/2;
        for (unsigned a = 1; a <= 5; ++a) {
            if (a >= 2 && b > 7) continue;
            const unsigned x = 1u << (a+1);
            const Z H = (a*x+1)*H3, S = (x-1)*S3;
            const Z U = (x/2)*(a+1)*(b+1)*y, G = 2*U-H;
            if (G <= 0) continue;
            unsigned bound = 31;
            if (a >= 2) {
                Z w = 1+S/G;
                if (w < 4) w = 4;
                const Z limit = 1+(5*U*w)/(w*G-S);
                if (limit > 10000) std::abort();
                bound = limit.get_ui();
            }
            largest = std::max(largest, bound);
            for (unsigned j = 0; j < primes.size() && primes[j] <= bound; ++j) {
                const unsigned p = primes[j], P = p-1;
                ++triples;
                // Exceptional intermediate equality with p truncated and q initial.
                const Z gap = 2*U*P-H*p;
                if (gap > 0) {
                    for (unsigned D = 2; H*D < P*S; ++D) {
                        ++partial;
                        const Z num = p*(P*S-D*H), den = D*P*gap;
                        if (num >= 2*den && num%den == 0) {
                            ++equal_partial;
                            #pragma omp critical
                            std::cerr << "Partial equality " << a << ' ' << b << ' '
                                      << p << ' ' << D << ' ' << num/den << '\n';
                        }
                    }
                }
                Z pc = 1, Hp = 1, Sp = 1;
                for (unsigned c = 1; c <= cmax[j]; ++c) {
                    pc *= p;
                    Hp += (c+1)*pc;
                    Sp += pc;
                    const Z A = H*Hp, J = S*Sp, M = 2*U*(c+1)*pc;
                    const Z delta = M-A;
                    if (delta <= 0) break; // h_p increases with c.
                    Z g, L, q, z, Q, Hq, Sq;
                    for (unsigned d = 1; d <= dmax[j]; ++d) {
                        ++tuples;
                        const bool odd_H = b%4<=1 && c%4<=1 && d%4<=1;
                        const bool odd_S = b%2==0 && c%2==0 && d%2==0;
                        if (odd_H != odd_S) continue;
                        g = (d+1)*delta-J;
                        if (g <= 0) continue;
                        L = d*A+J;
                        if (L <= p*g) continue;
                        mpz_cdiv_q(q.get_mpz_t(), L.get_mpz_t(), g.get_mpz_t());
                        if (mpz_even_p(q.get_mpz_t())) continue;
                        ++surviving;
                        if ((mpz_sizeinbase(q.get_mpz_t(), 2)-1)*d >= bits) continue;
                        mpz_pow_ui(z.get_mpz_t(), q.get_mpz_t(), d);
                        if (mpz_sizeinbase(z.get_mpz_t(), 2) > bits) continue;
                        ++tests;
                        Q = q-1;
                        Hq = ((d+1)*Q-1)*q*z+1;
                        Sq = (q*z-1)*Q;
                        if (A*Hq+J*Sq == M*(d+1)*z*Q*Q) {
                            ++hits;
                            #pragma omp critical
                            std::cerr << "Candidate " << a << ' ' << b << ' ' << p
                                      << ' ' << c << ' ' << q << ' ' << d << '\n';
                        }
                    }
                }
            }
        }
    }
    std::cout << "Largest p bound: " << largest
              << "\nTriples (a,b,p): " << triples
              << "\nIntermediate fractions tested: " << partial
              << "\nIntermediate integral C >= 2: " << equal_partial
              << "\nTuples (a,b,p,c,d): " << tuples
              << "\nOdd candidates q > p: " << surviving
              << "\nExact tests with q^d < 2^900: " << tests
              << "\nEqualities: " << hits << '\n';
    return (equal_partial || hits) ? 1 : 0;
}
