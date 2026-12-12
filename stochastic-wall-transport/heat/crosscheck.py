"""Independent high-budget check of heat.py, using mpmath and fixed quadrature."""
import mpmath as mp
from heat import evaluate, logarithmic_cutoff
mp.mp.dps=55

# Integrate the original profile directly at low frequency, use exact moments
# integrated on [0,infinity) above k=40, dropping exponentially small tails.
def low(k):
    def density(z):
        p=z*z*(1-z)**2
        d=2*z*(1-z)*(1-2*z)
        dd=2-12*z+12*z*z
        return mp.exp(-2*k*z)*((k*k*p)**2+2*(k*(d-k*p))**2+(dd-2*k*d+k*k*p)**2)
    return mp.quad(density,[0,mp.mpf('.125'),1])

def check():
    first=mp.fsum(low(k) for k in range(1,41))
    xs,ws=mp.gauss_quadrature(40,'legendre')
    for p in (6,40,150):
        B=10**p
        for K in [B*B,logarithmic_cutoff(p)]:
            H=2*(first+2*(mp.digamma(K+1)-mp.digamma(41))+mp.fsum(
                c*(mp.zeta(i,41)-mp.zeta(i,K+1)) for i,c in enumerate([-12,48,-108,108],2)))
            A2=B*B/H
            def series(z):
                # Different representation via derivatives of exp(-t)/(1-exp(-t)).
                d=mp.expm1(2*z)
                tail=mp.exp(-2*K*z) if K*z<120 else 0
                return (1-tail)*(d+1)*(d+2)/d**3-tail*K*(2*(1+d)/d**2+K/d)
            def integrand(t):
                z=mp.exp(-t)/2
                D=(z*(1-z))**4*(series(z)+series(1-z))/2
                return 2*A2*z/(1+A2*D)
            # At most exp(-36) missing scaled integral, slabs of width 4.
            total=mp.fsum(2*w*integrand(a+2+2*x)
                    for a in range(0,int(mp.log(A2))+37,4) for x,w in zip(xs,ws))
            exact=A2/total
            test=evaluate(float(B),K)[0]
            err=abs(test/exact-1)
            print(p, 'B^2' if K==B*B else 'B^2/logB',mp.nstr(exact,18),mp.nstr(err,6),flush=True)
            assert err<mp.mpf('1e-10')
if __name__=='__main__': check()
