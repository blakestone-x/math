"""Exact diagnostics for the staircase law. Peak matching via a Gamma recurrence
and alternating initial-value ODE series, no special-function library.
Run with python3 -IB verify.py. Candidate decimals only seed tests."""

from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("enable assertions")

# For f(x)=Gamma(x)^2/Gamma(x+1/2)^2 the recurrence is
# f(x)=D(x) f(x+1), D(x)=(1+1/(2x))^2. Moreover x f(x)->1 by
# Jensen for sqrt(X) at Gamma(x) and Gamma(x+1/2):
# 1/x <= f(x) <= (x+1/2)/x^2.
# Seek P_-/x^M and P_+/x^M bracketing f on x>=32. Compute sixteen
# formal coefficients and append ±100/x^17, then prove the signs
# of the recurrence defects as shifted polynomials. The signs propagate
# from infinity because the ratio to f tends to one.

def gamma_comparison(sign):
    a = [F(0),F(1)]
    for n in range(2,17):
        v = F(0)
        for k in range(1,n):
            q = n+1-k
            def coeff(j):
                return (-1)**j*comb(k+j-1,j)
            v += a[k]*(coeff(q)+coeff(q-1)+F(coeff(q-2),4))
        a.append(v/(n-1))
    a.append(F(100*sign))
    M = len(a)-1
    p = list(reversed(a))
    # 4(x+1)^M*P(x) - (2x+1)^2*x^(M-2)*P(x+1)
    raw = [F(0)]*(2*M+1)
    for j,c in enumerate(p):
        for i in range(M+1):
            raw[i+j] += c*4*comb(M,i)
        for i in range(j+1):
            for d,w in enumerate((1,4,4)):
                raw[i+d+M-2] -= w*c*comb(j,i)
    shifted = [sum(raw[j]*comb(j,i)*32**(j-i)
                   for j in range(i,2*M+1)) for i in range(2*M+1)]
    assert all(sign*c >= 0 for c in shifted) and sign*shifted[0] > 0
    return tuple(a)

low, high = gamma_comparison(-1), gamma_comparison(1)

# Normalize phi_v(0)=1. Direct Gaussian integration at zero gives
# phi'_v(0)/phi_v(0)=(v-1)Gamma(1-v/2)/(sqrt(2) Gamma((3-v)/2)),
# on either side of v=1, using phi_v=-phi'_{v-1} on the upper side.
def initial_squared(v):
    e = v-1
    x = (1-e)/2
    assert x>0 and e!=0
    ratio = e**2/2
    for _ in range(40):
        ratio *= (1+1/(2*x))**2
        x += 1
    return tuple(ratio*sum(c/x**j for j,c in enumerate(poly))
                 for poly in (low,high))

def derivative_bounds(v,t,k):
    # y''+t y'+v y=0, basis series starting with t^k (k=0,1).
    # Derivative series alternating, shrinking by
    # (m+v)t^2/(m(m+1)) < 1 from every nonzero term.
    assert 0 < v < 2 and 0 < abs(t) < F(1,2)
    c = F(1)
    total = F(0)
    for m in range(k,55,2):
        last = total
        if m:
            total += m*c*t**(m-1)
        c *= -(m+v)/((m+1)*(m+2))
    return sorted((last,total))

def test(v,t,sign):
    assert t*(v-1) > 0
    a,b = derivative_bounds(v,t,0)
    c,d = derivative_bounds(v,t,1)
    assert c>0 and t*a<0 and t*b<0
    x,y = sorted((abs(a),abs(b)))
    lo,hi = initial_squared(v)
    assert 0 < lo < hi
    # The two derivative components have opposite signs, and the sign
    # of the second is sign(t). Compare their magnitudes by squaring.
    if sign*t>0:
        assert lo > (y/c)**2
    else:
        assert hi < (x/d)**2

# Two illustrative parameter values. Neither is needed to establish
# positivity or the all-rho theorem.
data = [(1, "1.381931626717590907195192", ".432203685196939743297477",
         ".00918309569974292944", "54.4478699066587"),
        (8, "1.059949996181130420048936", ".073798853650616165845064",
         ".00029931079307353555", "1670.5044107018170")]
eps = F(1,10**21)
for j,center,w,kap,astar in data:
    r = 1+F(1,j)
    t = F(w)
    d = (r**3-1)/(3*(r**4-1))
    for sign in (-1,1):
        v = F(center)+sign*eps
        assert 1<v<r
        test(v,t,sign)
        test(v/r,-t,sign)
        # At the lower endpoint both peaks are to the left of t,-t;
        # at the upper endpoint both are to the right. This sandwiches
        # nu; both derived constants are monotone on that bracket.
        k = d*(1+r-2*v)/4
        assert k>0 and F(kap)<k<F(kap)+F(1,10**20)
        assert F(astar)<1/(2*k)<F(astar)+F(1,10**13)
    print("rho", r, "nu within 1e-21 of", center)
    print("kappa floor at 20 decimals", kap, "alpha* floor at 13 decimals", astar)

# Explicit geometric sum versus one-shell recurrence for arbitrary step.
# Any step contributes J_k=int_0^1 z^k(1-theta(z))dz.  We can test each
# formal linear coefficient separately without selecting a polynomial theta.
cases = 0
for r in (F(9,8),F(5,4),F(4,3),F(7,4),F(2)):
    for j in (21,50,80,127):
        s=r**(-j)
        assert s < r-1
        for p in (1,2):
            c=(r**(p+1)-1)/((p+1)*(r**(p+2)-1))
            def B(k):
                return (1-1/r)*comb(p,k)/(r**(p+3+k)-1)
            def tot(v,k):
                if k==-1:
                    return c*v**(p+2)
                return -B(k)*v**(p+3+k)
            for k in range(-1,p+1):
                shell=((r**(p+1)-1)/(p+1)*s**(p+2) if k==-1 else
                       -(1-1/r)*comb(p,k)*s**(p+3+k))
                assert tot(r*s,k)-tot(s,k)==shell
                cases+=1
            # Transition moment bound J_k<=1/(k+1) implies plateau error.
            err=sum(B(k)*s**(p+3+k)/(k+1) for k in range(p+1))
            assert 0<err<c*s**(p+2)
print("geometric moment coefficients checked:", cases)

# A rational grid analogue of the endpoint-window count. Interval [a,b]
# may run up to excluded 2N.  The count loses at most two by rounding,
# for inside, boundary and just-outside centers.  This checks only the
# finite arithmetic behind the sampling argument.
def ceil(v):
    return -((-v.numerator)//v.denominator)
cases = 0
for N in list(range(1,65))+[2**20,2**80]:
    for width in (F(1,32),F(1,9),F(1,4)):
        for t in (1-width/2,F(1),1+width/2,F(3,2),2-width/2,F(2),2+width/2):
            a=max(F(N),N*(t-width))
            b=min(2*F(N),N*(t+width))
            assert b-a>=N*width/2
            count=max(0,min(2*N-1,b.numerator//b.denominator)-ceil(a)+1)
            assert b-a-2<=count<=b-a+1
            if N<=64:
                assert count==sum(a<=i<=b for i in range(N,2*N))
            cases+=1
print("integer windows checked:",cases)
print("PASS")
