// Alternate sieve via a unimodular basis. Independent arm-sum formulas.
// Compile with g++ -O3 -std=c++17 audit.cpp -lgmpxx -lgmp.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <gmpxx.h>
#ifdef NDEBUG
#error "Use assertions"
#endif
using Z = mpz_class;
constexpr int power = 2048;

Z floor_div(const Z &a, const Z &b) {
    Z q;
    mpz_fdiv_q(q.get_mpz_t(), a.get_mpz_t(), b.get_mpz_t());
    return q;
}

// Sum (v-j(j+a))_+ over positive integers j.
Z clip(const Z &v, int a) {
    Z h = (sqrt(4*v+a*a)-a)/2;
    return h*v-h*(h+1)*(2*h+1+3*a)/6;
}

Z difference(const Z &n, const Z &x) {
    int e = mpz_odd_p(n.get_mpz_t());
    Z i = (x-e)/2, m = n/2;
    Z sb;
    if (e == 0) sb = clip(n,1)+clip(n-2,1);
    else sb = 2*clip(n-1,0)-(n-2);
    Z gb = (2*n-3)*(n-2)+e-4*sb;
    Z g = i*(i-1+e), y = n-2+g;
    Z st = y+clip(y,1-e)+clip(y+2*i,1+e)-i*(i-1);
    Z shift = i*(m-1)*(1+e)-4*(i*i*i-i)/6-(1+2*e-n)*i*(i-1)/2;
    Z gt = (n-1)*(n-2+g)+2*shift-2*st;
    return gb-gt;
}

// Distances on a path with one or two leaves at the same vertex.
long direct(int n, int count, int site) {
    std::vector<long> t;
    int length = n-count-1;
    for (long j = 0; j <= length; ++j) {
        long d = (j*(j+1)+(length-j)*(length-j+1))/2;
        t.push_back(d+count*(std::abs(j-site)+1));
    }
    long leaf = t[site]+n-2;
    for (int j = 0; j < count; ++j) t.push_back(leaf);
    std::sort(t.begin(),t.end());
    long score = 0;
    for (int j = 0; j < n; ++j) score += (2*j+1-n)*t[j];
    return score;
}

void small() {
    static_assert(sizeof(long) >= 8);
    long count = 0;
    for (int n = 5; n < 1024; ++n) {
        long b = direct(n,2,(n-3)/2);
        for (int x = n%2; x <= n-4; x += 2) {
            long t = direct(n,1,(n-2-x)/2);
            assert(difference(n,x) == t-b);
            if (t == b)
                std::cout << "tie n=" << n << " x=" << x << " score=" << b << '\n';
            ++count;
        }
    }
    std::cout << count << " differences verified by direct distances.\n";
}

void sieve() {
    Z w;
    mpz_ui_pow_ui(w.get_mpz_t(),10,1300);
    Z c = sqrt(2*w*w), d = sqrt(3*w*w), f = sqrt(6*w*w);
    Z A = (16*c-12*d-5*w)/3, B = (228*w-96*f-24*d-8*c)/9;
    // x = qa + rb, z = pa + sb. g = Aq-Wp, h = Ar-Ws.
    Z q = 1, p = -1, r = 0, s = 1;
    Z g = A+w, h = -w;
    long visited = 0, retained = 0, corrections = 0;
    for (int j = 5; j <= power; ++j) {
        Z M = Z(1) << j;
        while (abs(g)*M > w) {
            Z t = floor_div(abs(h),abs(g));
            if ((h<0)!=(g<0)) t = -t;
            h -= t*g; r -= t*q; s -= t*p;
            swap(g,h); swap(q,r); swap(p,s);
        }
        if (q < 0) { q = -q; p = -p; g = -g; }
        if (q*h-r*g < 0) { r = -r; s = -s; h = -h; }
        assert(q*h-r*g == w && g == A*q-w*p && h == A*r-w*s);
        assert(q >= 1 && q <= M && abs(g)*M <= w);
        assert(M*16*(2*M+1) < w);
        // E = Ax+B-Wz is in [-W/M,81W/M].
        // Wb = q(E-B)-gx. Use the four corners to bound b.
        Z width = w/M+1;
        Z lo = -floor_div(q*(B+width)+g*(g>0 ? 2*M : M),w);
        Z hi = floor_div(q*(81*width-B)-g*(g>0 ? M : 2*M),w);
        for (Z b = lo; b <= hi; ++b) {
            Z a = -floor_div(r*b-M,q), u = floor_div(2*M-1-r*b,q);
            for (; a <= u; ++a) {
                ++visited;
                Z x = q*a+r*b, z = p*a+s*b;
                if (!mpz_congruent_ui_p(z.get_mpz_t(),mpz_odd_p(x.get_mpz_t()),4)) continue;
                Z E = g*a+h*b+B, err = 16*(x+1);
                if (E < -err || (E-err)*x > 80*w) continue;
                Z n = (x*x+z)/2;
                if (n < 1024) continue;
                ++retained;
                Z val = difference(n,x);
                assert(val != 0);
                if (val>0) ++corrections;
            }
        }
    }
    std::cout << "Independent enumeration visited " << visited << " lattice points.\n"
              << "Retained " << retained << " cases, " << corrections
              << " positive differences, no ties.\n";
}

int main() {
    small();
    sieve();
}
