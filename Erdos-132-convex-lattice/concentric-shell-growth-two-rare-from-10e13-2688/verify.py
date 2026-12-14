"""Exact scalar margins and small finite diagnostics; no geometric proof by sampling."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb

N = 10**13
A = F(1778)       # lower bound for n^(1/4)
C = F(21544)      # lower bound for n^(1/3)
assert A**4 <= N and C**3 <= N
assert F(2, 3) - F(4, N) > F(".666")
assert F("6.2")**4 > F(4096, 3)
assert F(".3")**4 * (N // 2)**3 > 132**4
assert F(".595")**4 > F(1, 8)
h = F(".666")
H = F(".0015")
phi = F(".945")
assert 1 - (24*H + F(32, N))/h > phi
assert 3*phi**4*h**3/64 > F(".011")
M = max(H, F(4, N), F("6.5")*F(".595")/A)
# sqrt(h*n) >= 2,580,000
assert 2580000**2 <= h*N
d = F(".009") - M/h
assert d > 0 and d**2 > F(200, 99)*(H/h)**2 + F(50, 2580000)
print("conic and first supported shell: lower > .011, upper < .009")

# Random simple-edge drawing gives 4*(64*2/16)^(1/3)=8.
assert 4**3*64*2 == 8**3*16
assert F("12.7")**3 > 8**3 * 4
assert F(".01")*A**3 > 3
assert F("2.99")**3*A**9 > 10**9
assert 8*F("2.99")**4 > (8 + F(41, 10**6))**3
print("incidence constants and nonconcentric threshold: OK")

# Discrete induction for prefixes of supported sites.
assert F(2, 3) - 2*F(".0024") - F(9, N) > F(".6618")
assert 16*3/A + (16*10000 + 24/H)/N < F(".0271")
assert F(4*10000**2, N)*F(".466") < F(".000019")
def size(z):
    return F(2, 9)*z*(F(".6347")-z)**3/(F(".6618")-z) - F(".000019")
for z in [H, F(".361"), F(".466")]:
    assert size(z) > (F(".0001") if z == H else F(".0024"))
assert F(".466") - F(".361") == F(".105")
print("prefix endpoints .0015, .361, .466: extensions > .0001, .0024, .0024")

# Concentrated supported shells. Clear the fractional power after isolating it.
P = F(".466")
k = 417
assert k*F(".0024") > 1
for y in [F(".0024"), F(".105")]:
    rem = F("1.95") - 4*y/P**2 - 66*k*k/(P*P*N)
    assert rem > 0 and rem**3*y**4*C**3 > F("12.7")**3
assert (1-F(1,N))**2 > F("1.99")*(F(1,2)+F(1,N))
print("coupled shell-energy endpoints: upper < 1.95, lower > 1.99")

# Terminal angular grid. Each c, q is fixed over the indicated interval.
assert 17*F(".945")/2 >= 8 + F(31, N)
assert 19*F(".105") <= 2 < 20*F(".105")
assert 3*C**2 >= 8000 and F(".001")*C**2 >= 1
assert F("36.001") / C < F(".105")/2
for kappa, b in [(1, F("1.53")), (2, F("1.81"))]:
    assert b**4 > F(kappa,12)*F("4.001")**3
assert 4*F("4.001") < F("16.01")
assert 1 - F(".8")**2 == F(".36")
# Fixed-ratio affine control: a degree at most three polynomial identity
# in X after t=(1-X)/X, checked at four distinct rational arguments.
for X in [F(1,2), F(3,5), F(5,8), F(2,3)]:
    t = (1-X)/X
    val = 1/(1+t) + X*((1-t+2*t*t)/(1+t) + 4*t*t/(1+t)**2)
    assert val == 2-4*X*X*(1-X)
    assert val-1-X == (1-X)*(1-4*X*X) <= 0
assert F(2,3) + F(5,3)*F(1,2) == F(3,2)
print("R=2 affine interpolation and endpoint identity: OK")

def grid(lo, hi, r0, r1, c, q, cap):
    lo, hi, c, q, cap = map(F, (lo, hi, c, q, cap))
    nchecks = 0
    for r in range(r0, r1 + 1):
        right = min(hi, F(2,r+1))
        assert lo <= right
        for x in [lo, right]:
            if q < 1:
                assert r == 1 and x >= F(".8")
                matched = 2*(x+(1-x)**2/x)
            elif r == 2:
                if c == 3:
                    assert x <= F(1,2)
                    matched = F(2,3) + F(5,3)*x
                else:
                    assert c == 22
                    matched = 1 + x
            else:
                matched = (3-F(2,r))*x + F(2,r+1)
            first = F("16.01")*(c+F(".001"))*q*F(2*r,r+1)**2/(C*x**2)
            rem = cap - matched - first
            assert rem > 0
            assert rem**4 > (F("1.81")-F(".28")/r)**4*(q/c)**3
            nchecks += 1
    assert cap < F("1.99")
    return nchecks
rows = [
    (".105", ".25", 1, 1, 5, 1, "1.91"),
    (".105", ".25", 2, 18, 3, 1, "1.96"),
    (".25", ".8", 1, 7, 22, 1, "1.985"),
    (".8", ".945", 1, 1, 36, ".36", "1.96"),
]
assert F(2, 8) == F(".25") and F(2, 9) < F(".25")
assert F(2, 3) < F(".8")
counts = [grid(*row) for row in rows]
print("rational grid endpoint checks by row:", counts, "total:", sum(counts))

# Check the cell counting formula on small ordered blocks by direct enumeration.
tests = 0
for b1, b2 in product(range(4, 8), repeat=2):
    nmono = 0
    for a, b in product(combinations(range(b1), 4), combinations(range(b2), 4)):
        for p in permutations(b):
            if all(p[i] < p[i+1] for i in range(3)) or all(p[i] > p[i+1] for i in range(3)):
                nmono += 24
            tests += 1
    assert nmono == 48*comb(b1,4)*comb(b2,4)
    assert 12*nmono <= ((b1-1)*(b2-1))**4
print("monotone pairing diagnostics:", tests)

# For all simulated cyclic block sizes and each placement of the two arc
# cuts between sites, count the contiguous pieces in the common refinement.
ntests = 0
for m in range(3, 31):
    for t in range(1, m + 1):
        boundary = {i*m//t for i in range(t)}
        for l, r in combinations(range(m), 2):
            pieces = len(boundary | {l, r})
            assert pieces <= t + 2
            ntests += 1
print("cyclic block refinements:", ntests)
