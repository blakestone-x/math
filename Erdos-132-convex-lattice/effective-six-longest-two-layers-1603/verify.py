"""Numerical replay plus small exact order-three tests. Python 3 standard library."""
from fractions import Fraction as F
from itertools import combinations

def require(ok):
    if not ok:
        raise ArithmeticError("check failed")

# The two frame bounds with at least m^2/4 retained pairs.
require(2**7 >= 120 and F(5,60)*3 == F(1,4))
require((1 << 13) >= 16*512 and 2*F(1,32)**2 == F(1,512))
require(168 >= 26 + 4*7 and 6 >= 4 and 18 - 1 >= 2*4)
require(12 == 7+5 and 168 == 96 + 6*12)
require(4*(32*16) == 2**11)

# Strict inequalities a*x + b*y + c > 0. Eliminate y, then x.
def feasible(ineq):
    top, low, both = [], [], []
    for a,b,c in ineq:
        if b>0:
            low.append((a,b,c))
        elif b<0:
            top.append((a,b,c))
        else:
            both.append((a,c))
    for a,b,c in low:
        for d,e,f in top:
            both.append((b*d-e*a,b*f-e*c))
    lo = hi = None
    for a,c in both:
        if a>0:
            lo = F(-c,a) if lo is None else max(lo,F(-c,a))
        elif a<0:
            hi = F(-c,a) if hi is None else min(hi,F(-c,a))
        elif c<=0:
            return False
    return lo is None or hi is None or lo<hi

# Sites (t,t^2), heights t^2+t^4. Enumerate all strict upper cuts.
total = 0
for h in range(3,11):
    pts = [(t,t*t,t*t+t**4) for t in (2**j for j in range(h))]
    cuts = []
    for mask in range(1<<h):
        yes = [i for i in range(h) if mask>>i&1]
        no = [i for i in range(h) if not mask>>i&1]
        if feasible([tuple(a-b for a,b in zip(pts[i],pts[j])) for i in yes for j in no]):
            cuts.append(mask)
    triples = [c for c in cuts if c.bit_count()==3]
    require(len(triples)==3*h-8)
    for c in cuts:
        require(sum((p&c)==p for p in triples) >= c.bit_count()-2)
    total += len(cuts)
print("illustrative upper cuts, exact order-three count and coverage:", total)

# Median side size is floor((t-1)/2), including even counts.
for j in range(1,101):
    require(max(t for t in range(4*j+5) if (t-1)//2 <= 2*(j-1)) == 4*j-2)
    require(sum(4*k-2 for k in range(1,j+1)) == 2*j*j)
print("median and directional-sum arithmetic: j=1..100")

n = 10**182
J,I = 6,2
q0,q,h = 216000,7200,F(1,6000)
R,D = 2**11 * J**9, 2*J**2
W = (J-1)*D + I*(2*J-1)
require(F(6*J,q0) == h)
require(D==72 and W==382)
require(n>2*J**2+2)
for v in (128,2**96*(2*J)**6,2**168*q0**18,2**168*q**18*R**6):
    require(n>v)
    print("size input below 10^182:",v)
gap = (J-2-D*h) - ((3+I)*(F(2,3)+h)+F(6*I*W,q))
require(gap == F(103,6000) and gap*n > 576*J**4)
print("linear gap",gap,"boundary",576*J**4)
print("PASS: K=1 threshold 10^182 (arithmetic only)")
