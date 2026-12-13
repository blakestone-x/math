"""Diagnostics for the unique-diameter proof. Python 3 + SymPy."""
from fractions import Fraction as F
from itertools import combinations
from math import comb
import sympy as sp

assert __debug__
z, t, q = sp.symbols("z t q")


def zero(expr):
    num, den = sp.fraction(sp.cancel(expr))
    assert sp.rem(num, q*q-3, q) == 0 and den != 0


# Substitute c=cos(lambda), s=sin(lambda), with q^2=3.
c, s = (1-z*z)/(1+z*z), 2*z/(1+z*z)
D = c + q*s
cw, sw = D/2, (q*c-s)/2
ms = q*sw-cw
m = 2*s
G2 = lambda u: D*D+1-2*D*u
zero(cw*cw+sw*sw-1)
zero(ms-(2*c-D))
zero(G2(c)-ms**2-(D*D-2))
zero(G2(c)-m*m)
zero(G2(4*c**3-3*c) - m*m*(q*c+s)**2)
zero((D*D+3-4*D*(4*c**3-3*c))*(1+(s/c)**2)**2
     - 2*(s/c)*(3*(s/c)**3+7*q*(s/c)**2+11*(s/c)-q))
cu, su = (1-t*t)/(1+t*t), 2*t/(1+t*t)
zero(4*cu*cu+D*D-4*D*cu*(cw*cu+sw*su)-4*(sw*cu-cw*su)**2)
zero(2*(cw*(1-2*s*s)+sw*(2*c*s))-D-m*(q*(1-2*s*s)-2*c*s))
zero(4-2*q*cu-(2-q*cu+su)-(2-q*cu-su))
print("9 exact circle/angle identities")

lo, hi = F("1.732"), F("1.733")
assert lo**2 < 3 < hi**2
assert (F("1.4")**2-1)/2 < F(".7")**2 and 1-F(".7")**2 < F(".715")**2
assert hi*F(".715")-F(".7") < F(".7") and 1+F(".7") < lo
assert F("1.35")**2 < 2 and F(22,7)/9 < F(".35")
u = F(".14")
assert 3*u**3 + 7*lo*u**2 + 11*u > hi
assert F(22,7)/24 < u
L = F(3,2)*(1-F(".21")**2/6)
M = F(".866")*(1-F(".35")**2/2)-F(".175")
assert L > F("1.488") and M > F(".637")
margin = F("1.488")*F(".637")-F(".937")
assert margin > 0 and (1+4*u)**2 < F(5,2)
print("strict lower margin for opposite singles:", margin)

# Enumerate every nonempty coordinatewise chain in each small rectangle.
# A pair of ordered coordinates repeated once is just one cut.
def chains(a, b, i=0, j=0, chain=()):
    if chain:
        yield chain
    for x in range(i, a):
        for y in range(j, b):
            if not chain or (x, y) != chain[-1]:
                yield from chains(a, b, x, y, chain+((x, y),))


total = full = 0
for a in range(1, 6):
    for b in range(1, 6):
        count = 0
        for path in chains(a,b):
            total += 1
            assert len(path) <= a+b-1
            if len(path) == a+b-1:
                count += 1
                assert path[0] == (0,0) and path[-1] == (a-1,b-1)
                for (i,j),(x,y) in zip(path,path[1:]):
                    assert (x-i,y-j) in [(0,1),(1,0)]
        assert count == comb(a+b-2,a-1)
        full += count
print("cut chains, saturated:", total, full)

# Complete singleton examples. w=exp(pi i/(6k)), N=12k.
# Phi_24=w^8-w^4+1, Phi_36=w^12-w^6+1.
for k in (2,3):
    N = 12*k
    phi = sp.Poly(sp.cyclotomic_poly(N,z),z)
    assert phi.as_expr() == z**(4*k)-z**(2*k)+1
    w = lambda j: z**(j%N)
    W = w(2*k-1)
    Q = W+w(1-2*k)
    X = [w(2*j-1) for j in range(k+1)]
    Y = [Q-w(1-2*j) for j in range(k+1)]
    V = [W+w(-2*k-1-2*j) for j in range(k)]

    def reduce_coord(g):
        return sp.Poly(g,z).rem(phi).as_expr()

    def d2(a,b):
        g = sp.Poly(a-b,z)
        gc = sum(coeff*w(-exp) for (exp,), coeff in g.terms())
        return reduce_coord(g.as_expr()*gc)

    assert reduce_coord(X[-1]-Y[-1]) == 0
    assert reduce_coord(V[0]-X[0]) == reduce_coord(V[-1]-Y[0]) == 0
    points = [0,Q,W]+V+X[1:-1]+Y[1:-1]
    n = len(points)
    seq = [d2(a,b) for a,b in combinations(points,2)]
    diam, unit, short = d2(0,Q), 1, d2(0,Y[0])
    assert 0 not in seq and seq.count(diam) == 1
    assert seq.count(unit) == n+1 and seq.count(short) > n
    if k == 2:
        labels = [diam,unit,short,2*short]
        assert seq.count(2*short) == 2
    else:
        r = d2(0,Y[2])
        labels = [diam,unit,short,r,d2(X[0],X[2]),d2(X[2],Y[2])]
        assert 4*(n-1+1) > comb(n-1,2)
    assert len(set(labels)) == len(labels) and set(labels) <= set(seq)
    assert (len(labels)-1)*(n+1) > comb(n,2)
    print("singleton k =",k,"n =",n,"label counts:",*[seq.count(x) for x in labels])
print("PASS (diagnostics, not an exhaustive geometric proof)")
