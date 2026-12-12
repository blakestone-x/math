// Odd A245212 with four distinct primes and largest prime > 256.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>

using Z = mpz_class;
using Count = std::uint64_t;
constexpr int limit = 1600;

int bits(const Z& n) { return static_cast<int>(mpz_sizeinbase(n.get_mpz_t(), 2)); }

struct Local { Z H, S, U; int length; };
std::vector<Local> table(int p) {
    std::vector<Local> result;
    Z power = 1, H = 1, S = 1;
    for (int e = 0; bits(power) <= limit; ++e) {
        result.push_back({H, S, (e+1)*power, bits(power)});
        power *= p;
        H += (e+2)*power;
        S += power;
    }
    return result;
}

// Restrict [lo,hi] to the true part of a monotone Boolean predicate.
// The direction can be either increasing or decreasing.
template<class Predicate>
void restrict_interval(int& lo, int& hi, Predicate keep) {
    if (lo > hi) return;
    const bool left = keep(lo), right = keep(hi);
    if (left == right) {
        if (!left) hi = lo-1;
        return;
    }
    int u = lo, v = hi;
    while (v-u > 1) {
        const int mid = (u+v)/2;
        if (keep(mid) == left) u = mid;
        else v = mid;
    }
    if (left) hi = u;
    else lo = v;
}

int main() {
    const auto X = table(3), Y = table(5);
    const int max_d = static_cast<int>(table(257).size())-1;
    Count total = 0;
    for (int p : {7,11,13}) {
        const auto Zp = table(p);
        Count triples = 0, tuples = 0, candidates = 0, tests = 0, hits = 0;
        #pragma omp parallel for schedule(dynamic) reduction(+:triples,tuples,candidates,tests,hits)
        for (int a = 1; a < static_cast<int>(X.size()); ++a) {
            for (int b = 1; b < static_cast<int>(Y.size()); ++b) {
                const Z H0 = X[a].H*Y[b].H, S0 = X[a].S*Y[b].S, U0 = X[a].U*Y[b].U;
                int lo = 1, hi = static_cast<int>(Zp.size())-1;
                restrict_interval(lo, hi, [&](int c) {
                    return H0*Zp[c].H < 2*U0*Zp[c].U;
                });
                restrict_interval(lo, hi, [&](int c) {
                    return 514*H0*Zp[c].H + 257*S0*Zp[c].S > 1024*U0*Zp[c].U;
                });
                for (int c = lo; c <= hi; ++c) {
                    ++triples;
                    const Z H = H0*Zp[c].H, S = S0*Zp[c].S, U = U0*Zp[c].U;
                    const Z G = 2*U-H;
                    Z w = 1+S/G;
                    if (w < 2) w = 2;
                    if (w > max_d+1) continue;
                    const Z Q = 1+(w*H+S)/(w*G-S);
                    if (Q < 257) continue;
                    const int u = bits(Q);
                    std::array<int,3> sizes = {X[a].length, Y[b].length, Zp[c].length};
                    std::sort(sizes.begin(), sizes.end());
                    int first = static_cast<int>(w.get_ui())-1, last = max_d;
                    int R = 64+2*u;
                    for (int size : sizes) {
                        if (size > R) {
                            // q^d must precede this fixed power.
                            last = std::min(last, R/8);
                            first = std::max(first, (size-R+u-1)/u);
                        }
                        R += size;
                    }
                    last = std::min(last, R/8);
                    Z g, L, q, z, P, Hq, Sq;
                    for (int d = first; d <= last; ++d) {
                        ++tuples;
                        const bool odd_H = a%4<=1 && b%4<=1 && c%4<=1 && d%4<=1;
                        const bool odd_S = a%2==0 && b%2==0 && c%2==0 && d%2==0;
                        if (odd_H != odd_S) continue;
                        g = (d+1)*G-S;
                        L = d*H+S;
                        if (L <= 256*g) continue;
                        mpz_cdiv_q(q.get_mpz_t(), L.get_mpz_t(), g.get_mpz_t());
                        if (mpz_even_p(q.get_mpz_t())) continue;
                        ++candidates;
                        if ((bits(q)-1)*d >= limit) continue;
                        mpz_pow_ui(z.get_mpz_t(), q.get_mpz_t(), d);
                        if (bits(z) > limit) continue;
                        ++tests;
                        P = q-1;
                        Hq = ((d+1)*P-1)*q*z+1;
                        Sq = (q*z-1)*P;
                        if (H*Hq+S*Sq == 2*U*(d+1)*z*P*P) {
                            ++hits;
                            #pragma omp critical
                            std::cerr << "Candidate " << a << ' ' << b << ' ' << p
                                      << ' ' << c << ' ' << q << ' ' << d << '\n';
                        }
                    }
                }
            }
        }
        std::cout << "p = " << p << "\n"
                  << "  Triples (a,b,c) after interval tests: " << triples
                  << "\n  Tuples (a,b,c,d) after size tests: " << tuples
                  << "\n  Odd candidates q > 256: " << candidates
                  << "\n  Exact tests with q^d < 2^1600: " << tests
                  << "\n  Equalities: " << hits << std::endl;
        total += hits;
    }
    return total ? 1 : 0;
}
