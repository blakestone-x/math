// Exact continued-fraction sieve for the two parities, with GMP integers.
// Compile with C++17 and -lgmpxx -lgmp. Keep assertions enabled.
#include <cassert>
#include <iostream>
#include <gmpxx.h>
#ifdef NDEBUG
#error "Assertions are part of the certificate"
#endif
using Z = mpz_class;
#ifndef LAST
#define LAST 16384
#endif
static_assert(LAST >= 8);

Z floor_div(const Z& a, const Z& b) {
    Z r;
    mpz_fdiv_q(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
    return r;
}

// Phi(v) evaluated at v = t/4. Return 12 Phi(v).
Z phi12(const Z& t, int e) {
    Z w = e + 2*((sqrt(t)+1-e)/2);  // twice the rounded cutoff
    return w*(3*t-w*w+1);
}

Z score12(const Z& n, const Z& x, int e) {
    Z xx=x*x;
    // 12 times the score difference. x=2k.
    Z base = 12*n*n+(6*x-6*xx+24)*n+2*x*xx-6*xx-8*x-36*e;
    return base + phi12(4*n-8+(x-1)*(x-1),e)
                + phi12(4*n-8+(x+1)*(x+1),e) - 4*phi12(4*n-3-e,e);
}

struct Totals {
    long visited=0, retained=0, positive=0, ties=0;
    void show(long exponent) const {
        std::cout << exponent << " " << visited << " " << retained << " "
                  << positive << " " << ties << std::endl;
    }
};

// E = A i + B - W j,  a = p i - q j,  g = A q - W p.
// Thus W a + q B = q E - g i.
void block(int e, int h, const Z& W, const Z& B,
           const Z& p, const Z& q, const Z& g,
           const Z& inv, Totals& count) {
    Z M = Z(1)<<h;
    // |E/W - (theta i + gamma - j)| <= 16(i+1)/W < 1/M.
    // Necessarily -W/M <= E <= 11 W/M. Also |g i| < 2W.
    const Z R = q*B;
    const Z lo = -2-floor_div(R+q*(W>>h),W);
    const Z hi =  2+floor_div(11*q*(W>>h)-R,W);
    Z off = ((lo*inv-M)%q+q)%q;
    assert(0<=off && off<q);
    for (Z a=lo; a<=hi; ++a) {
        Z i = M+off;
        Z j = (p*i-a)/q;
        assert(p*i-q*j==a);
        Z ebase = a*W+R;
        for (; i<2*M; i+=q, j+=p) {
            ++count.visited;
            // First use a small window of the fixed-point arithmetic.
            // If s=floor(g/2^b), t=floor(ebase/2^b), b=log2(W)-2h-8,
            // then t+s*i <= q*E/2^b < t+s*i+i+1.
            int b = (2*LAST+40)-2*h-8;
            Z test=(ebase>>b)+(g>>b)*i, width=q<<(h+8);
            if (test > 11*width || test+i+1 < -width) continue;
            Z qe=ebase+g*i, err=16*q*(i+1);
            if (qe < -err || (qe-err)*i > 10*q*W) continue;
            Z x=2*i+e, n=(x*x+4*j+e)/2;
            if(n<1024) continue;
            assert(n%2==e && x<=n-4);
            ++count.retained;
            Z val=score12(n,x,e);
            assert(val%24==0);
            count.positive += val>0;
            count.ties += val==0;
        }
        off+=inv;
        if(off>=q) off-=q;
        if(off<0) off+=q;
        assert(0<=off && off<q);
    }
}

int main() {
    Z W=Z(1)<<(2*LAST+40);
    Z r=sqrt(2*W*W), s=sqrt(3*W*W), t=sqrt(6*W*W);
    Z A=floor_div(-5*W+16*r-12*s,6);
    Z B[2];
    B[0]=floor_div(114*W-4*r-12*s-48*t,18);
    B[1]=B[0]+floor_div(2*A-W,4);
    // Successive convergents p/q to A/W with previous P/Q.
    Z P=0,Q=1,p=1,q=0,a=A,b=W;
    Totals counts[2];
    std::cout<<"last_h visited retained positive ties (even, odd consecutively)\n";
    for (int h=4; h<=LAST; ++h) {
        Z M=Z(1)<<h;
        for (;;) {
            assert(b>0);
            Z t=floor_div(a,b);
            if(Q+t*q>M) break;
            a-=t*b; swap(a,b);
            P+=t*p; swap(P,p);
            Q+=t*q; swap(Q,q);
        }
        Z g=A*q-W*p, det=p*Q-q*P;
        assert(abs(det)==1 && 1<=q && q<=M && 0<=Q && Q<=q);
        assert(abs(g)*M<=W && 16*M*(2*M+1)<W);
        for(int e : {0,1}) block(e,h,W,B[e],p,q,g,Q*det,counts[e]);
        if(h%2048==0 || h==LAST) for(auto& c:counts) c.show(h);
    }
    assert(counts[0].ties+counts[1].ties==0);
    std::cout<<"No equality for 1024 <= n <= 2^"<<2*LAST<<".\n";
}
