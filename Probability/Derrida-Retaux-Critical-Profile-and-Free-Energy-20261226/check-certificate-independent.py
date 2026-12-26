"""Independent cross-check of the two exact m=2, d=1 witnesses.

Requires Python >=3.10 and SymPy. Checks Bernstein positivity on the full
interval, propagates dyadic intervals to depth 40170, and computes logs
by the elementary positive power series for -log(1-w).
"""
from fractions import Fraction as Q
from math import comb
import sympy as sp


def verify(ok):
    if not ok:
        raise ArithmeticError("invalid witness")


x = sp.symbols("x")
P = sp.Poly(x**2/4 - x**3/16 + x**4/128 + 3*x**5/512
            - 41*x**6/6144 + 103*x**7/24576 - 213*x**8/131072, x)
T = sp.Poly(-x/8 + x**2/96 + 5*x**3/768 - 89*x**4/10240 + 2207*x**5/307200, x)
X = sp.Poly(x, x, domain=sp.QQ)


def positive(poly, minimum, denom=2500):
    """All Bernstein coefficients of p(x)/x^minimum strictly positive."""
    verify(all(poly.nth(j)==0 for j in range(minimum)))
    degree = poly.degree()-minimum
    c = [Q(poly.nth(j+minimum)) / (comb(degree,j) * denom**j) for j in range(degree+1)]
    verify(all(sum(comb(k,j)*c[j] for j in range(k+1)) > 0 for k in range(degree+1)))


for e in [-1,1]:
    p = P+e*X**9
    t = T-4*e*X**6
    positive(p, 2)
    positive(X-p, 1)
    positive(1-p.diff(), 0)
    positive(4+2*X+X**2*t.diff(), 0)
    z = X+p
    G = e*((2+z)*p.compose(z)-2*(1+z)*p)
    v = p.exquo(X)
    L = sum(sp.Rational((-1)**(r-1), r)*v**r for r in range(1,9 if e<0 else 8))
    B = -e*(4*v.exquo(X)+(1+v)*(2*L+t.compose(z)-t-1))
    print(e, "leading graph and time terms", G.nth(10), B.nth(7))
    positive(G,10,5000)
    positive(B,7,5000)


def log_interval(y):
    """Natural logarithm on [1,2] from w=1-1/y and sum w^j/j."""
    verify(1<=y<=2)
    w = 1-1/y
    total = Q(0)
    for j in range(92,0,-1):
        total = (total+Q(1,j))*w
    return total,total+w**93/(93*(1-w))


n = 40170
q = 2**188


def evaluate(r, expected_k):
    p = Q(P.eval(sp.Rational(r)))
    xlower,xupper = (q*r).__floor__(),(q*r).__ceil__()
    lower,upper = (q*(p-r**9)).__floor__(),(q*(p+r**9)).__ceil__()
    for _ in range(n):
        xlower,xupper = xlower+lower,xupper+upper
        # h' = 2h - 2h/(2+x'), propagate exact floor or ceiling.
        num,den = 2*q*lower,2*q+xlower
        lower = 2*lower - (num+den-1)//den
        upper = 2*upper - (2*q*upper)//(2*q+xupper)
        verify(0 < lower <= upper)
    k = (lower-q).bit_length()-q.bit_length()
    verify(k == expected_k)
    log2_lo,log2_hi = log_interval(Q(2))
    logx_lo,logx_hi = log_interval(2**14*r)
    logF_lo = k-n + log_interval(Q(lower-q, q*2**k))[0]/log2_hi
    logF_hi = k-n + log_interval(Q(upper, q*2**k))[1]/log2_lo
    tc = -4/r + Q(T.eval(sp.Rational(r)))
    lo = tc+2*logx_lo-28*log2_hi-4*r**6-logF_hi
    hi = tc+2*logx_hi-28*log2_lo+4*r**6-logF_lo
    verify(lo <= hi)
    places = 10**24
    print(r, "bounds in units of 10^-24", (places*lo).__floor__(),(places*hi).__ceil__())
    return lo,hi


a,b=evaluate(Q(1,10000),150)
c,d=evaluate(Q(80001,800000000),151)
verify(Q("1.0250759444746401769") < a <= b < Q("1.0250759444746401771"))
verify(Q("1.0250759444746399530") < c <= d < Q("1.0250759444746399532"))
verify(a-d>Q("2.23e-16"))
print("Both manuscript witnesses enclosed independently. Certified gap > 2.23e-16.")
