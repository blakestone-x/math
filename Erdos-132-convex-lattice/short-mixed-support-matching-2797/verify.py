"""Exact inequalities for the controls in sources.md. No input files."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt


class I:
    """Closed rational intervals. No rounding except the outward square root."""
    def __init__(self, a, b=None):
        self.a, self.b = Q(a), Q(a if b is None else b)
        assert self.a <= self.b

    def __neg__(self):
        return I(-self.b, -self.a)

    def __add__(self, q):
        q = lift(q)
        return I(self.a + q.a, self.b + q.b)

    __radd__ = __add__

    def __sub__(self, q):
        return self + (-q)

    def __rsub__(self, q):
        return -self + q

    def __mul__(self, q):
        q = lift(q)
        p = [x*y for x in (self.a, self.b) for y in (q.a, q.b)]
        return I(min(p), max(p))

    __rmul__ = __mul__


def lift(q):
    return q if isinstance(q, I) else I(q)


def root(q):
    q = lift(q)
    assert q.a >= 0
    scale = 10**10
    lower = isqrt(q.a * scale**2 // 1)
    upper = isqrt(q.b * scale**2 // 1) + 1
    assert Q(lower, scale)**2 <= q.a <= q.b <= Q(upper, scale)**2
    return I(Q(lower, scale), Q(upper, scale))


def norm2(p, q):
    x, y = (lift(a)-b for a, b in zip(p, q))
    return x*x+y*y


def check(name, points, m, diam, unit, minimum):
    """Equalities are analytic identities in sources.md.
    Verify *strict* inequalities for all remaining pairs, and check that
    every named equality agrees with its enclosing interval.
    """
    tags = {}
    for label, pairs in [(I(D), diam), (I(1), unit), (m, minimum)]:
        for pair in pairs.split():
            key = ''.join(sorted(pair))
            assert key not in tags
            tags[key] = label*label
    cnt = 0
    for a, b in combinations(sorted(points), 2):
        t = norm2(points[a], points[b])
        key = a+b
        if key in tags:
            z = tags.pop(key)
            assert t.a <= z.b and z.a <= t.b
        else:
            assert m.b**2 < t.a and t.b < 1, (name, key, t.a, t.b)
            cnt += 1
    assert not tags
    print(name, 'sites', len(points), 'strict pairs', cnt)


def refl(p):
    return (p[0], -p[1])


def turn(p, q):
    x, y = p
    c, s = q
    return (x*c-y*s, x*s+y*c)


D = Q(11, 10)
w = root(D*D-Q(1, 4))-root(Q(3, 4))
assert Q(113, 1000) < w.a < w.b < Q(114, 1000)

# The two outward offsets on the true leaf fan, f=2,3.
m = Q(21, 200)
assert D-1 < m < w.a
s = m/(2*D)
alpha = (root(1-s*s), s)
c = (D*D+1-m*m)/(2*D)
theta = (c, root(1-c*c))
assert 0 < theta[1].a < theta[1].b < s
for f in (2, 3):
    ray = alpha if f == 2 else turn(alpha, alpha)
    X = (D*ray[0], D*ray[1])
    Y = turn(ray, theta)
    L = (Q(1, 2), D/2)
    P = dict(T=(0, 0), X=X, U=refl(X), Y=Y, V=refl(Y), L=L, R=refl(L))
    if f == 3:
        P["W"] = (D, 0)
    check("fan-"+str(f), P, I(m), "TX TU LR"+(" TW" if f == 3 else ""),
          "TY TV", "XY UV "+("XU" if f == 2 else "XW WU"))

# Failure at the closed endpoint m=w.
X = (1+root(Q(3, 4))*w, w*Q(1, 2))
P = dict(T=(0, 0), X=X, U=refl(X), Y=(1, 0), L=L, R=refl(L))
check("endpoint", P, w, "TX TU LR", "TY", "XY UY XU")

# An extra unit partner with only one diameter component on three vertices.
v = D-1/(2*D)
z = root(1-1/(4*D*D))
r = root(1-D*D/4)*(1/D)
Y = (v/2+z*r, z*Q(1, 2)-v*r)
P = dict(T=(0, 0), X=(D, 0), V=(v, z), Y=Y)
m = root(norm2(P["X"], Y))
assert Q(110, 1000) < m.a < m.b < Q(111, 1000) < w.a
check("three-vertex-tree", P, m, "TX TV", "XV TY VY", "XY")
print("PASS")
