// Exhaust the interior for a fixed prime. Input gives polynomial rows
// of degree <=29, ascending in z, at t=0,...,p-1. Output all (t,b,c)
// with c nonzero where the two remainder columns have rank <2.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
#ifdef __AVX512VNNI__
#include <immintrin.h>
#endif
using namespace std;
using Poly = array<int16_t,32>;
static int dotmod(const Poly& a, const Poly& b, int p) {
#ifdef __AVX512VNNI__
    auto z=_mm512_dpwssd_epi32(_mm512_setzero_si512(),
                               _mm512_loadu_si512(a.data()),_mm512_loadu_si512(b.data()));
    return _mm512_reduce_add_epi32(z)%p;
#else
    int z=0;
    for (int j=0;j<30;++j) z+=a[j]*b[j];
    return z%p;
#endif
}
int main() {
    int p;
    if (!(cin>>p) || p<3 || p>1000) return 1;
    vector<array<Poly,3>> A(p);
    for (auto& rows:A) for(auto& row:rows) {
        row.fill(0);
        for (int j=0;j<30;++j) if (!(cin>>row[j])||row[j]<0||row[j]>=p) return 2;
    }
    for (int b=0;b<p;++b) for (int c=1;c<p;++c) {
        Poly u{},v{};
        u[0]=1;
        for (int j=1;j<30;++j) {
            u[j]=(p-c)*v[j-1]%p;
            v[j]=(u[j-1]+(p-b)*v[j-1])%p;
        }
        for (int t=0;t<p;++t) {
            const auto& row=A[t];
            int x=dotmod(row[0],u,p),y=dotmod(row[0],v,p);
            int r=dotmod(row[1],u,p),s=dotmod(row[1],v,p);
            if ((x*s-y*r)%p) continue;
            int i=dotmod(row[2],u,p),j=dotmod(row[2],v,p);
            if ((x*j-y*i)%p || (r*j-s*i)%p) continue;
            cout<<t<<' '<<b<<' '<<c<<'\n';
        }
    }
}
