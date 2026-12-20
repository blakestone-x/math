"""Exact finite example and verification of the three-state formula."""
from fractions import Fraction as F
from itertools import product, permutations

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

K4 = [[20, -12, -5, -3], [-12, 20, -3, -5],
      [-3, -5, 20, -12], [-5, -3, -12, 20]]


def det(t, h):
    ans = 0
    for row in permutations(range(4)):
        coeff = 1
        for i, j in enumerate(row):
            coeff *= K4[i][j] - (4*t*h[i] if i == j else 0)
            if sum(k > j for k in row[:i]) % 2:
                coeff = -coeff
        ans += coeff
    return ans


def cubic(h):
    # det(4K-4tH) = t(A t^3+B t^2+C t+D)
    a = 256*h[0]*h[1]*h[2]*h[3]
    p, q = det(1,h), -det(-1,h)
    c = (p-q)//2-a
    b = (det(2,h)//2-8*a-2*c-(p+q)//2)//3
    d = (p+q)//2-b
    assert all(det(t,h) == t*(((a*t+b)*t+c)*t+d) for t in range(5))
    disc = b*b*c*c - 4*a*c**3 - 4*b**3*d - 27*a*a*d*d + 18*a*b*c*d
    # For disc < 0 the conjugate pair leads iff real root > -b/(3a).
    return (a,b,c,d), disc < 0 and 2*b**3-9*a*b*c+27*a*a*d < 0


winners = []
for first in product(range(2,8), repeat=3):
    h = first+(1,)
    coefs, leading = cubic(h)
    if leading:
        winners.append(h)
assert winners == [(7,7,3,1)]
print("216 triples of integer factors from 2 to 7 with state 4 unchanged")
print("Leading nonreal pair only at", winners[0])
assert cubic(winners[0])[0] == tuple(128*x for x in (294,-2380,4359,-2313))


def p(z):
    return ((294*z-2380)*z+4359)*z-2313


assert 294 % 13 and all(p(t) % 13 for t in range(13))
print("Irreducible cubic by reduction modulo 13")
lo, hi = F(5), F(6)
assert p(lo) < 0 < p(hi)
for _ in range(80):
    mid = (lo+hi)/2
    if p(mid) < 0:
        lo = mid
    else:
        hi = mid
amin, amax = (F(2380,294)-hi)/2, (F(2380,294)-lo)/2
b2min = F(2313,294)/hi - amax**2
b2max = F(2313,294)/lo - amin**2
assert F('1.16894446') < amin < amax < F('1.16894448')
assert F('.00752033')**2 < b2min < b2max < F('.00752035')**2
assert F('.00643')**2*amax**2 < b2min < b2max < F('.00644')**2*amin**2
print("Decay rate in (1.16894446,1.16894448)")
print("Frequency in (.00752033,.00752035), ratio in (.00643,.00644)")

balanced = uneven = 0
for nums in product(range(21),repeat=3):
    u,v,w = [F(i,20) for i in nums]
    r = [v*(1-w),w*(1-u),u*(1-v)]
    a = [1-x for x in r]
    if min(a)==0:
        continue
    D = sum(a)**2-2*sum(t*t for t in a)
    forward, reverse = u*v*w, (1-u)*(1-v)*(1-w)
    assert 4*a[0]*a[1]*a[2] - D == (forward-reverse)**2
    if forward==reverse:
        balanced += 1
        continue
    uneven += 1
    x = [t*(sum(a)-2*t)/D for t in a]
    assert min(x)>0 and sum(x)==1 and D>0
    q = sum(a[i]*x[i-1]*x[i-2] for i in range(3))
    assert 4*q-1==(forward-reverse)**2/D>0
    assert all(a[i-1]*x[i-2]+a[i-2]*x[i-1]==2*q for i in range(3))
print("Jump triples on the twentieth grid, balanced",balanced,"unbalanced",uneven)
