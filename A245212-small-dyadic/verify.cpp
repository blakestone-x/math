// A245212: n=2^a p^b q^c r^d, 5 <= p < q < r.  Exact GMP arithmetic.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Z = mpz_class;
using Count = std::uint64_t;
constexpr int N = 1600, maxq = 1<<22;
int bits(const Z& n) { return static_cast<int>(mpz_sizeinbase(n.get_mpz_t(),2)); }

std::vector<int> primes() {
    std::vector<bool> composite(maxq);
    std::vector<int> result;
    for (int i=2; i<maxq; ++i) {
        if (composite[i]) continue;
        result.push_back(i);
        if (i<=maxq/i) for (int j=i*i; j<maxq; j+=i) composite[j]=true;
    }
    return result;
}

// Can any q in [2^t,2^(t+1)) work? Apply the rational discrepancy
// bound to every combination of initial, truncated and exact pairs.
bool possible(int a, int p, int b, int len, const Z& H, const Z& S,
              const Z& U, const Z& G, int t) {
    const Z left=Z(1)<<t;
    for (int c=1; c<=N/t; ++c) for (int d=1; d<=N/t; ++d) {
        if ((b%4<=1 && c%4<=1 && d%4<=1)!=(b%2==0 && c%2==0 && d%2==0)) continue;
        const int E=(c+1)*(d+1);
        const Z gap=E*G-S;
        if (gap<=0 || left*gap>=2*U*E || 2*left*gap<=(d+1)*c*H+S) continue;
        const int k=bits(Z(128)*(1<<a)*(a+1)*(b+1)*E);
        const int bp=bits(Z(p-1))-1;
        const int bc=bits(Z(c+1))-1, bd=bits(Z(d+1))-1, bb=bits(Z(b+1))-1;
        for (int v=t; v<=N/d; ++v) {
            const int low[]={len-1+bp+bb, c*t+t+bc, d*v+v+bd};
            const int exact[]={len, c*(t+1), d*(v+1)};
            const int trunc[]={2*(bp+1), 2*(t+1), 2*(v+1)};
            bool ok=true;
            for (int stage=0; stage<11; ++stage) {
                // Stages 0..3: r initial. Stages 4..10: r exact or
                // truncated. In each mask a set bit marks truncation.
                const bool initial=stage<4;
                const int mask=initial ? stage : stage-3;
                int rhs=k, next=initial ? v : 10*N;
                for (int i=0; i<(initial?2:3); ++i) {
                    if (mask&(1<<i)) {
                        next=std::min(next,low[i]);
                        rhs+=trunc[i];
                    } else rhs+=exact[i];
                }
                if (next>=rhs) { ok=false; break; }
            }
            if (ok) return true;
        }
    }
    return false;
}

int main() {
    const auto prime = primes();
    Count allhits=0;
    for (int a=2; a<=9; ++a) {
        const Z x=1<<(a+1), X=a*x+1, Y=x-1, M=(a+1)*x;
        // The first three primes at least 3a already fail the corner bound.
        const auto i=std::lower_bound(prime.begin(),prime.end(),3*a);
        if (X*i[0]*i[1]*i[2]>M*(i[0]-1)*(i[1]-1)*(i[2]-1)) std::abort();
        Count partial=0, prefixes=0, tuples=0, odd=0, tests=0, hits=0;
        int largest=0, reduced=0;
        for (int p:prime) {
            if (p<5) continue;
            if (p>3*a-1) break;
            const int P=p-1;
            Z y=1, H=X, S=Y;
            for (int b=1; ; ++b) {
                y*=p;
                H+=X*(b+1)*y;
                S+=Y*y;
                const Z U=M*(b+1)*y, G=U-H;  // U is twice n*tau(n) on this prefix.
                if (G<=0) break;
                if (bits(y)>N) {
                    // Longer b are possible only where q is bounded independently of b.
                    if (M*P<=X*p || 2*M*P > 2*a*b*(M*P-X*p) || 2*a*b>=(1<<30)) std::abort();
                    break;
                }
                Z w=1+S/G;
                if (w<4) w=4;
                const Z top=(2*U*w)/(w*G-S);
                if (top>=(Z(1)<<30)) std::abort();
                int upper=top.get_ui();
                largest=std::max(largest,upper);
                // Exclude a partial equality with q truncated and r initial.
                // It would require q-1 > H/G and q-1 < (H+S/2)/G.
                const Z start=2+H/G, end=1+(2*H+S)/(2*G);
                for (int q=std::max(p+2,int(start.get_ui())); q<=upper && q<=end; ++q) {
                    const int Q=q-1;
                    for (int D=2; H*D<Q*S; ++D) {
                        ++partial;
                        const Z numerator=Q*S-D*H, denominator=Z(D)*Q*(Q*G-H);
                        if (numerator%denominator==0) std::abort();
                    }
                }
                while (upper>=(1<<16) && !possible(a,p,b,bits(y),H,S,U,G,bits(Z(upper))-1))
                    upper=(1<<(bits(Z(upper))-1))-1;
                if (upper>=maxq) std::abort();
                reduced=std::max(reduced,upper);
                const Z lower=1+H/(2*G);
                const auto begin=std::lower_bound(prime.begin(),prime.end(),std::max(p+2,int(lower.get_ui())));
                const auto endq=std::upper_bound(prime.begin(),prime.end(),upper);
                if (begin>=endq) continue;
                const int count=static_cast<int>(endq-begin);
                #pragma omp parallel for schedule(dynamic,128) reduction(+:prefixes,tuples,odd,tests,hits) if(count>1024)
                for (int j=0; j<count; ++j) {
                    const int q=begin[j], Q=q-1, low=bits(Z(q))-1, cap=N/low;
                    ++prefixes;
                    Z h=H,s=S,z=1;
                    const Z Kmax=128*(x/2)*(a+1)*(b+1)*(cap+1)*(cap+1)*P*P*Q*Q;
                    const int k=bits(Kmax);
                    for (int c=1; c<=cap; ++c) {
                        z*=q;
                        if (bits(z)>N) break;
                        h+=H*(c+1)*z;
                        s+=S*z;
                        const Z u=U*(c+1)*z, g=u-h;
                        if (g<=0) break;
                        Z D=1+s/g;
                        if (D<2) D=2;
                        if (D>cap+1) continue;
                        const Z R=1+(D*h+s)/(D*g-s);
                        if (R<=q) continue;
                        int t=bits(R), bound=k+2*t;
                        int first=D.get_ui()-1, last=cap;
                        std::array<int,2> sizes={bits(y),bits(z)};
                        std::sort(sizes.begin(),sizes.end());
                        for (int size:sizes) {
                            if (size>bound) {
                                first=std::max(first,(size-bound+t-1)/t);
                                last=std::min(last,bound/low);
                            }
                            bound+=size;
                        }
                        last=std::min(last,bound/low);
                        for (int d=first; d<=last; ++d) {
                            ++tuples;
                            if ((b%4<=1 && c%4<=1 && d%4<=1)!=(b%2==0 && c%2==0 && d%2==0)) continue;
                            const Z delta=(d+1)*g-s, L=d*h+s;
                            if (L<=q*delta) continue;
                            Z r;
                            mpz_cdiv_q(r.get_mpz_t(),L.get_mpz_t(),delta.get_mpz_t());
                            if (mpz_even_p(r.get_mpz_t())) continue;
                            ++odd;
                            if (!mpz_divisible_p(Z(h+s).get_mpz_t(),r.get_mpz_t())) continue;
                            ++tests;
                            Z v;
                            mpz_pow_ui(v.get_mpz_t(),r.get_mpz_t(),d);
                            const Z T=r-1;
                            if (h*(((d+1)*T-1)*r*v+1)+s*(r*v-1)*T==u*(d+1)*v*T*T) {
                                ++hits;
                                #pragma omp critical
                                std::cerr<<"Candidate "<<a<<' '<<p<<' '<<b<<' '<<q<<' '<<c<<' '<<r<<' '<<d<<'\n';
                            }
                        }
                    }
                }
            }
        }
        std::cout<<"a="<<a<<"  max q bound="<<largest<<"  reduced="<<reduced<<"  partial="<<partial
                 <<"  prefixes="<<prefixes<<"  tuples="<<tuples<<"  odd="<<odd
                 <<"  tests="<<tests<<"  hits="<<hits<<std::endl;
        allhits+=hits;
    }
    return allhits ? 1 : 0;
}
