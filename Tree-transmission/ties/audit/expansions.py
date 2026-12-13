"""Check the identities on pages 2–5. Requires SymPy."""
from sympy import Rational as Q, sqrt, symbols, expand, simplify, summation

if not __debug__:
    raise SystemExit("Enable assertions.")

n, k, j, p, u, P, U, c, i, m = symbols("n k j p u P U c i m")
a = -Q(5, 3)-4*sqrt(3)+16*sqrt(2)/3
b = Q(38, 3)-4*sqrt(2)/9-4*sqrt(3)/3-16*sqrt(6)/3
for e in (0, 1):
    s = 4*j+2*e+1-n
    split = summation(s*j, (j, 1, i-1)) + i*summation(s, (j, i, m-1))
    closed = i*(m-1)*(1+e)-2*(i**3-i)/3-(1+2*e-n)*i*(i-1)/2
    assert expand((split-closed).subs(n, 2*m+e)) == 0
    lt = ((n-1)*(n-2+i*(i-1+e))+2*split).subs(
        {m: (n-e)/2, i: k-Q(e, 2)})
    lb = (2*n-3)*(n-2)+e
    bare = lb-lt-4*(-2*n+2+e)-2*(n-2+2*k**2)
    poly = n**2+(k-2*k**2+2)*n+4*k**3/3-2*k**2-4*k/3-3*e
    assert expand(bare-poly) == 0
    for d in (0, 1):
        def phi(v, w):
            return 2*w*v-2*w**3/3+w/6
        v = n-1+Q(1-e, 4)
        D = poly-4*phi(v, p)
        for r in (-1, 1):
            D += phi(n-2+(k+Q(r, 2))**2, u+Q(r*d, 2))
        cubic = (3*n**2+(3*k-6*k**2+6+12*u-24*p)*n +
                 4*k**3-6*k**2+(6*d-4)*k-9*e+12*u*k**2-
                 4*u**3-(20+3*d)*u+8*p**3+(16+6*e)*p)
        assert expand(3*D-cubic) == 0
        changed = cubic.subs({p: sqrt(2)*k+P, u: sqrt(3)*k+U, n: 2*k**2+a*k+c})
        C = (sqrt(3)-3*sqrt(2))*a**2-44*sqrt(3)-14+48*sqrt(2)
        L = (24*sqrt(2)*(P-a/(2*sqrt(2)))**2-12*sqrt(3)*(U-a/(2*sqrt(3)))**2
             +(8*sqrt(2)-12*sqrt(3)-7)*c+(6-3*sqrt(3))*d+6*sqrt(2)*e+C)
        H = (8*P**3-24*P*c+(16+6*e)*P-4*U**3+12*U*c-(20+3*d)*U+
             3*c**2+6*c-9*e)
        assert expand(changed-6*(c-b)*k**2-k*L-H) == 0
        print("e", e, "d", d, "all polynomial identities verified")

# Enclose coefficients with exact rational endpoints. The named p and u bounds
# are for P=p-sqrt(2)k and U=u-sqrt(3)k in the manuscript.
lo2, hi2 = Q(14142, 10000), Q(14143, 10000)
lo3, hi3 = Q(17320, 10000), Q(17321, 10000)
lo6, hi6 = Q(24494, 10000), Q(24495, 10000)
for radical, lo, hi in ((2, lo2, hi2), (3, lo3, hi3), (6, lo6, hi6)):
    assert lo**2 < radical < hi**2
for s in (lo2, hi2):
    for t in (lo3, hi3):
        for v in (lo6, hi6):
            assert -106 < 100*(-5-12*t+16*s)/3 < -105
            assert -334 < 100*(114-4*s-12*t-48*v)/9 < -333
        assert -17 < 8*s-12*t-7 < -16
        assert 0 < 6-3*t and 6-3*t+6*s < 10
        for alpha in (Q(-106, 100), Q(-105, 100)):
            assert -26 < (t-3*s)*alpha**2-44*t-14+48*s < -24
            for endpoint in (Q(-11, 10), Q(1, 2)):
                assert abs(endpoint-alpha/(2*s)) < Q(88, 100)
            for endpoint in (-1, Q(1, 2)):
                assert abs(endpoint-alpha/(2*t)) < Q(81, 100)
assert -Q(1, 2)-(Q(106, 100)+Q(6, 16))/(lo2+Q(5, 4)) > -Q(11, 10)
assert -Q(1, 2)-(Q(106, 100)+Q(27, 64))/(lo3+Q(3, 2)) > -1
assert 24*hi2*Q(88, 100)**2 < 27
assert 12*hi3*Q(81, 100)**2 < 14
assert -120+98+Q(234, 16) < 0 < 13-Q(168, 16)
print("rational enclosures for the two boundary tests verified")
