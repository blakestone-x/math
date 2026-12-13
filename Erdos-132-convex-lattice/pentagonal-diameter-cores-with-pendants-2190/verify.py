"""Rational and cyclic guards for the five-core pendant proof.

No imports outside the Python standard library.  These are not a
search of planar point sets or an independent proof of the theorem.
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt

def f(x):
    return Q(str(x))

def root(r):
    assert r >= 0
    den = 10**10
    a = isqrt((r.numerator*den**2)//r.denominator)
    lo, hi = Q(a, den), Q(a+1, den)
    assert lo**2 <= r < hi**2
    return lo, hi

D, s = f(1.367), f(.367)
a, b = f(1.732), f(1.733)
assert a*a < 3 < b*b
assert D**6-4*D**2+1 > 0 and 6*D**4 > 8
assert D*D < 3 and D*s < 1 and 5 > 6*s*s
assert D*f(.619)<1 and (2*f(.619)+1)**2>5
assert 1 < f(.31)*a*(1+a/2)
assert 1+D-D*D > f(.18)*(2*D*D-1)
assert f(1.2)**3-f(1.8)*f(1.2)**2+f(.9)>0
print("Scale, corner and loaded-junction guards: PASS")

def gap(U):
    c, t = 1/(2*U), (1-1/U**2)/2
    y, Y = root(1-c*c)
    v, V = root(1-t*t)
    l, h = c*v-Y*t, c*V-y*t
    assert l>0
    return (8*c*l*((1-2*c*c)*v+2*c*y*t),
            8*c*h*((1-2*c*c)*V+2*c*Y*t))

L, U = f(1.32), f(1.33)
assert gap(L)[0] > f(.443) > f(.427) > 1-1/L**2
assert gap(U)[1] < f(.425) < f(.434) < 1-1/U**2
assert 1/(2*L)<f(.38)
assert f(.92)**2 < 1-1/(4*L*L) < 1-1/(4*U*U) < f(.927)**2
assert L**2-(U-1/U)**2/4>1 and U-f(.92)==f(.41)
assert U**2/4+f(.41)**2 < f(.782)**2
assert f(.38)+f(.927)*f(.782)/(2*L)<f(.655)
assert 2*(U-1)/a < f(.382)
assert 1+f(.382)**2-2*f(.382)*f(.655)>f(.79)**2>f(.782)**2
assert U**4 < f(.79)**2*(4*L**2-1)
print("One-pin exceptional row: PASS")

# (a,b) means bridge a,a+1 realizes a full core unit when b=1.
# By shifting the full angle indices, a full pair on bridge a has
# its side index a-2. All possible rotations are included.
idx = range(5)
shapes = [set()] + [{k} for k in idx] + [{k,(k+1)%5} for k in idx]
names = lambda k: k%5
tested = survivors = pins = 0
for counts in product(range(5),repeat=5):
    ell = sum(counts)
    if not 1<=ell<=4:
        continue
    occupied = {k for k in idx if counts[k]}
    incident = {k for k in idx if occupied & {k,(k+1)%5}}
    runs = sum((k-1)%5 not in occupied for k in occupied)
    assert len(incident)==len(occupied)+runs
    for full in shapes:
        assert sum({k,(k+1)%5} <= full for k in idx) <= 1
        if full & incident:
            continue
        for mask in range(32):
            units = {k for k in idx if mask>>k&1}
            if not full <= units <= full | incident:
                continue
            for sel in range(32):
                selected = {k for k in idx if sel>>k&1}
                kappa = 5-len(units)
                q0 = len(selected)-kappa-ell
                tested += 1
                if q0 < 1:
                    continue
                survivors += 1
                touched = set()
                for k in units:
                    if not counts[k]:
                        touched.add(names(k-1))
                    if not counts[names(k+1)]:
                        touched.add(names(k+2))
                assert selected & touched
                if selected & occupied or q0<2:
                    continue
                pins += 1
                assert q0==2 and len(full)==2 and ell==1
                assert len(selected)==4 and kappa==1 and incident<=units
                assert (set(idx)-units).isdisjoint(incident)
assert pins==10
print("Cyclic tests:",tested,"rich masks:",survivors,
      "no-loaded-junction masks with pins:",pins)
