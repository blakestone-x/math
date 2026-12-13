"""Additional exact diagnostics for the boundary-load proof; Python 3.9+."""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError("enable assertions")

def correlated():
    # On arrival of probability p, T~Beta(d,1); R=T^q; W=T^(q+1).
    # Unit power q=0 and q>0 (vanishing boundary reward, singular joint law).
    count = 0
    slopes = 0
    for d in range(1, 10):
        for q in range(7):
            r = d+q
            a = F(r, r+1)
            for p in (F(1), F(3,4), F(1,9)):
                for base in (2,3,5,17):
                    y = F(1,base)
                    f = p*d*y**(r-1)
                    fluid = p*d*y**r/r
                    u = p*d*y**(r+1)/(r+1)
                    e2 = p*d*y**(d+2*q+2)/(d+2*q+2)
                    variance = e2-u*u
                    assert variance > 0
                    curvature = (variance/2)/(y**3*f)
                    # Conditional exact scaled size U chosen from the law on T<=y.
                    # Relative successor load u'/u=1+xi/(k-1), xi=1-Y/u.
                    chosen = p*y**d
                    U = y**(q+1)/u
                    x1 = 1 - chosen*U*F(d,d+q+1)
                    x2 = 1 + chosen*(U*U*F(d,d+2*q+2)-2*U*F(d,d+q+1))
                    assert x1 == 0 and x2 > 0
                    drift = fluid*a*(1-a)*x2/2
                    assert drift == curvature
                    assert curvature == y**q/(2*(d+2*q+2))-p*d*y**r/(2*(r+1)**2)
                    # The fractional Gaussian area coefficient uses no joint density.
                    sigma2 = variance/(u*y)
                    beta = r+1
                    assert sigma2/(2*beta) == curvature and beta == y*y*f/u
                    count += 1
                    for i in range(8,33):
                        v = F(i,16)
                        muv = (y/v)**(r+1)*p*d/(r+1)
                        assert (u-muv)*(v-1) >= u*(v-1)**2/2
                        slopes += 1
    print("dependent-reward drift / fractional coefficient", count, "; slopes", slopes)

def simplex():
    # At unit capacity, uniform n-sample, sum of k smallest marks is
    # k*D1+...+Dk for normalized iid exponential spacings D1,...,D(n+1).
    # Distinct positive rates give a signed exponential expansion for the
    # tail after subtracting the total, with n-k+1 independent negatives.
    # P(sum_{j=1}^k (j-1) E_j > Gamma(n-k+1,1)) evaluated exactly.
    count = 0
    pmf = [F(1)]
    for n in range(1,53):
        nxt = [F(0)]*(n+1)
        for j,v in enumerate(pmf):
            nxt[j] += v*F(j,j+1)
            nxt[j+1] += v/(j+1)
        pmf = nxt
        for k in range(1,n+1):
            fail = sum(F((-1)**(k-1-j)*j**(k-2), factorial(j-1)*factorial(k-1-j)) *
                       F(j,j+1)**(n-k+1) for j in range(1,k))
            assert fail == sum(pmf[:k])
            count += 1
    print("independent exponential-spacing / birth chain tails",count)

correlated()
simplex()
print("PASS")
