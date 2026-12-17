"""Exact certificate for the hinged 15-bubble. Standard Python 3.9+.

All interval endpoints are integers in units 1/M.  Do not run with
assertions disabled.  There is no floating point or numerical solver.
"""
from math import isqrt

if not __debug__:
    raise RuntimeError("run Python without -O")
M = 10**26


class Box:
    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo = lo*M
        assert isinstance(lo, int) and isinstance(hi, int) and lo <= hi
        self.lo, self.hi = lo, hi

    def __neg__(a):
        return Box(-a.hi, -a.lo)

    def __add__(a, b):
        b = box(b)
        return Box(a.lo + b.lo, a.hi + b.hi)

    __radd__ = __add__

    def __sub__(a, b):
        return a + (-box(b))

    def __rsub__(a, b):
        return box(b) + (-a)

    def __mul__(a, b):
        b = box(b)
        ab = [x*y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
        return Box(min(ab)//M, -((-max(ab))//M))

    __rmul__ = __mul__

    def __truediv__(a, b):
        b = box(b)
        assert b.lo > 0
        return a*Box(M*M//b.hi, -((-M*M)//b.lo))

    def __rtruediv__(a, b):
        return box(b)/a


def box(a):
    return a if isinstance(a, Box) else Box(a)


def root(a):
    a = box(a)
    assert a.lo > 0
    return Box(isqrt(a.lo*M), isqrt(a.hi*M) + 1)


def four_atan(z):
    # z in (0,1/2). Bound with 48 and 49 terms of the alternating series.
    assert 0 < z.lo and 2*z.hi < M
    v, t = z, Box(0)
    for j in range(48):
        t = t + v/(2*j + 1)
        v = -v*z*z
    return 4*Box(t.lo, (t + v/97).hi)


def add(p, q):
    return p[0] + q[0], p[1] + q[1]


def mul(c, p):
    return c*p[0], c*p[1]


def sub(p, q):
    return add(p, mul(-1, q))


def dot(p, q):
    return p[0]*q[0] + p[1]*q[1]


def J(p):
    return -p[1], p[0]


def det(p, q):
    return dot(J(p), q)


def length(p):
    return root(dot(p, p))


def unit(p):
    return mul(1/length(p), p)


def mid(p, q):
    return mul(Box(1)/2, add(p, q))


# Geometry. P labels 1,...,8, B labels 9,...,14, center 15, exterior 0.
d, w = root(3)/2, root(11)/2
sn = (root(11) - root(2))/6
cs = (1 + root(22))/6
C, S = cs*cs - sn*sn, 2*cs*sn
assert C.lo > 0 and S.lo > 0
e = [(C, -S), (Box(1), Box(0)), (C, S), (-Box(25)/313, Box(312)/313)]
e += [mul(-1, x) for x in e]
P = [(Box(0), Box(0))]
for i in range(7):
    P.append(add(P[i], e[i]))
midpt = [add(P[i], mul(Box(1)/2, e[i])) for i in range(8)]
B = {i: sub(midpt[i], mul(w, J(e[i]))) for i in range(8) if i % 4 != 3}


def pn(i):
    return 1 + i


def bn(i):
    assert i in B
    return 9 + i - i//4


V = {}
for i in range(8):
    V['A', i] = add(midpt[i], mul(d, J(e[i])))
    v = w - root(3) if i in B else -d
    V['U', i] = add(midpt[i], mul(v, J(e[i])))
    if i % 4 in (0, 3):
        j = i if i % 4 == 0 else i-1
        sign = -1 if j == i else 1
        V['V', i] = add(P[i], mul(sign/root(3), J(sub(B[j], P[i]))))
    else:
        m = mid(B[i], B[i-1])
        n = J(mul(Box(1)/2, sub(B[i], B[i-1])))
        V['V', i] = add(m, mul(2*root(2)-root(3), n))
        V['W', i] = sub(m, mul(root(3), n))


# For a minor subarc with end normals f,g use the triangle formed
# by the endpoints and the intersection of the two tangent lines.
def cover(p, q, center, K, eps, f, g, hsin, hcos):
    half = add(mul(hcos, f), mul(eps*hsin, J(f)))
    normals = [f, unit(add(f, half)), half, unit(add(half, g)), g]
    points = [p] + [add(center, mul(1/K, v)) for v in normals[1:4]] + [q]
    pieces = []
    for i in range(4):
        a, b = normals[i:i+2]
        assert dot(a, b).lo > 0 and (eps*det(a, b)).lo > 0
        vertex = add(center, mul(1/(K*(1+dot(a, b))), add(a, b)))
        pieces.append((points[i], vertex, points[i+1]))
    return pieces


# Store oriented edges and check the face stars and signed areas.
edges = []
star = {key: [] for key in V}
areas = [Box(0) for _ in range(16)]


def edge(x, y, a, b, eps, K=None, center=None):
    p, q = V[x], V[y]
    chord = sub(q, p)
    c = length(chord)
    dirn = mul(1/c, chord)
    seg = Box(0)
    if K is None:
        assert eps == -1
        T0 = T1 = dirn
        pieces = [(p, q)]
        trig = None
    else:
        K = box(K)
        f = mul(K, sub(p, center))
        g = mul(K, sub(q, center))
        T0, T1 = mul(eps, J(f)), mul(eps, J(g))
        hsin, hcos = c*K/2, eps*det(f, g)/(c*K)
        phi = four_atan(hsin/(1 + hcos + root(2 + 2*hcos)))
        assert phi.lo > 0 and (hsin - phi*hcos).lo > 0
        seg = eps*(phi - hsin*hcos)/(K*K)
        pieces = cover(p, q, center, K, eps, f, g, hsin, hcos)
        trig = (K, hsin, hcos, phi)
    left, right = (a, b) if eps == 1 else (b, a)
    ar = det(p, q)/2 + seg
    areas[left] = areas[left] + ar
    areas[right] = areas[right] - ar
    star[x].append((left, right, T0))
    star[y].append((right, left, mul(-1, T1)))
    edges.append((x, y, c, dirn, eps, trig, pieces))


for i in range(8):
    j, z = (i + 1) % 8, (i - 1) % 8
    edge(('A', z), ('A', i), pn(i), 15, -1, 1, P[i])
    edge(('A', i), ('U', i), pn(i), pn(j), -1)
    if i in B:
        edge(('V', i), ('U', i), pn(i), bn(i), 1, Box(1)/2,
             sub(mul(2, P[i]), B[i]))
        edge(('U', i), ('V', j), pn(j), bn(i), 1, Box(1)/2,
             sub(mul(2, P[j]), B[i]))
        x = ('W', i) if ('W', i) in V else ('V', i)
        y = ('W', j) if ('W', j) in V else ('V', j)
        edge(x, y, bn(i), 0, 1, Box(1)/2, B[i])
    if i % 4 == 0:
        edge(('U', z), ('V', i), pn(i), 0, 1, 1, P[i])
    elif i % 4 == 3:
        edge(('V', i), ('U', i), pn(i), 0, 1, 1, P[i])
    else:
        edge(('V', i), ('W', i), bn(i-1), bn(i), -1)

assert len(V) == 28 and len(edges) == 42
for entry in star.values():
    assert len(entry) == len({l for l, r, z in entry}) == 3
    assert {l for l, r, z in entry} == {r for l, r, z in entry}
    for l, r, z in entry:
        assert l != r
        y, = [t0 for a, b, t0 in entry if l == b]
        assert det(z, y).lo > 0
assert areas[0].hi < 0 and all(a.lo > 0 for a in areas[1:])
print("positive faces", len(areas)-1, "stars", len(star))


def axes(piece):
    for i, point in enumerate(piece):
        yield J(sub(point, piece[i-1]))


def separated(F, G):
    # Endpoints that are the same vertex are literally the same tuple object.
    common = [p for p in F for q in G if p is q]
    if common:
        p, = common
        rays = [sub(x, p) for x in F if x is not p]
        rays += [sub(p, x) for x in G if x is not p]
        axis = (Box(0), Box(0))
        for v0 in rays:
            axis = add(axis, unit(v0))
        return all(dot(axis, v0).lo > 0 for v0 in rays)
    for axis in [(1, 0), (0, 1), *axes(F), *axes(G)]:
        u = [dot(axis, p) for p in F]
        v = [dot(axis, p) for p in G]
        if (max(x.hi for x in u) < min(y.lo for y in v)
                or max(y.hi for y in v) < min(x.lo for x in u)):
            return True
    return False


checks = 0
for i, first in enumerate(edges):
    for second in edges[:i]:
        for F in first[-1]:
            for G in second[-1]:
                assert separated(F, G), (first[:2], second[:2])
                checks += 1
print("separated pairs of pieces", checks)

# Sparse linear forms are lists of (coordinate index, coefficient).
# Repeated indices add. The empty list is the zero form.
count = 0


def free():
    global count
    count += 1
    return [(count-1, Box(1))]


def times(c, w):
    return [(i, c*x) for i, x in w]


def minus(w):
    return times(-1, w)


# Velocity gauge Z[V0]=0, Z[V3]_y=0; potential gauge h[V0]=0.
Z = {key: ([], []) if key == ('V', 0)
     else (free(), [] if key == ('V', 3) else free()) for key in V}
pot = {key: [] if key == ('V', 0) else free() for key in V}
n = count
assert n == 80
G = [[Box(0) for _ in range(n)] for _ in range(n)]


def product(c, x, y):
    # Add the symmetric matrix for c*x*y, where x,y are real forms.
    for i, r in x:
        for j, t0 in y:
            e = c*r*t0/2
            G[i][j] = G[i][j] + e
            G[j][i] = G[j][i] + e


def square(c, x):
    product(c, x, x)


def formdot(w, e):
    return times(e[0], w[0]) + times(e[1], w[1])


for x, y, c, dirn, eps, trig, _ in edges:
    p, q = V[x], V[y]
    u, v = Z[x], Z[y]
    diff = (v[0] + minus(u[0]), v[1] + minus(u[1]))
    # formdot() below takes a pair of sparse forms then a numerical direction.
    dc, ds = formdot(diff, dirn), formdot(diff, J(dirn))
    db = pot[y] + minus(pot[x]) + times(Box(1)/2, formdot(u, J(q)))
    db += times(-Box(1)/2, formdot(v, J(p)))
    if trig is None:
        square(1/c, ds)
        square(12/(c*c*c), db)
        continue
    K, hsin, hcos, phi = trig
    denom = 2*(hsin-phi*hcos)
    square(hcos/c, ds)
    square(K*hsin*(phi-hsin*hcos)/denom, dc)
    product(-2*eps*K*K*hsin*hsin/denom, dc, db)
    square(K*K*K*hcos/denom, db)
    product(-eps*K, u[0], v[1])
    product(eps*K, u[1], v[0])

# Symmetric integral lower matrix, with 1/100000000 extra removed.
width = [sum(e.hi - e.lo for e in row) for row in G]
L = [[e.lo for e in row] for row in G]
for i in range(n):
    L[i][i] -= width[i] + M//10**8
    for j in range(i):
        assert L[i][j] == L[j][i]

# Bareiss elimination in the upper triangle. No permutation.
prev = 1
for i in range(n):
    pivot = L[i][i]
    assert pivot > 0, i
    for j in range(i+1, n):
        for l in range(j, n):
            num = pivot*L[j][l] - L[i][j]*L[i][l]
            L[j][l], rem = divmod(num, prev)
            assert rem == 0
    prev = pivot

print("scale", M)
print("largest row width (scaled)", max(width))
print("positive leading minors", n)
print("last minor mod 1000000007", prev % 1000000007)
print("PASS: gauged vertex and potential form > 10^(-8) times squared coordinate norm off zero")
