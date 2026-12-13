"""Exact diagnostics for the all-placements rare-distance argument.

Run with Python 3, assertions enabled.  No numerical approximations, network
access, package installation or data files are needed.  These tests are not
an exhaustive search over planar sets or a proof of the incidence bounds.
"""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import gcd
from functools import reduce


def exponents():
    a, s, z, g = F(41, 102), F(5, 34), F(10, 51), F(103, 204)
    eps = F(1, 5000)
    assert a-F(2, 5) == F(1, 510)
    assert 0 < s < z < F(1, 4) < a < F(1, 2) < g < F(3, 4)
    # Log exponents: B, X on the full pool, X/sqrt(q), the two local sizes,
    # the heavy target t and q for the two dyadic-window estimates.
    B, X, S, Z, T, qw, qg = map(F, [-6, -3, 5, -1, 2, 3, 2])
    Xr = -8 + F(9, 2)
    tests = []

    def check(name, power, log=None):
        assert power < 0 or (power == 0 and log is not None and log < 0)
        tests.append((name, power, log))

    # Full-pool conic estimates using M about m*s^2 and W=weight sum.
    M = 1+2*s
    V = 1+a+s
    common = V-2
    check("line", common + a)
    check("constant", common)
    check("projection", common+1-M/2)
    check("conic ST", common+F(2, 3)-M/6, Xr+2*S/3)
    check("conic SZ", common+(10-M)/21+2*eps)
    # Radial triples, including q <= L^2 (T_shell/t)^(1/6).
    check("radial selection", 2*a+z-1, 2*B+4*qw+Z)
    check("lifted line cube", 3*a/2-z/2-g, 3*B/2+5*qg-Z/2-T)
    assert F(5, 6)-1 < 0
    check("lifted point", F(3, 4)+a-z-1)
    check("lifted line", -g)
    # At population n^rho, count directly from V, M*k and the weight cap.
    V = 1+(a+z)/2
    M = 1+z
    for rho in (g, F(3, 4)):
        k = 1-rho
        W = M+k
        assert W < 2 and 1+s < 2
        q1 = (2*V+2*W+rho)/3-(M+1)
        q2 = V/2+(7*W+rho)/8-(M+1)
        assert q1 == (a-rho)/3
        assert q2 == (2+2*a+z-6*rho)/8
        if rho == g:
            assert q2 == -F(1, 272)
            # Treating the ellipses as arbitrary conics would NOT suffice.
            assert (10*V+19*W+2*rho)/21-(M+1) > 0
        for j, p in enumerate([q1, q2+2*eps, V+rho-M-1, W-M-1]):
            check("ellipse %d at %s" % (j+1, rho), p)
    # Expand the three dyadic pin bounds as exponents of formal variables.
    # Keys: Q=qL, H=eta, A=1/a1, v1,v2,v3=nu, p1,p2,p3, u1,u2,u3.
    for power in (F(1, 2), F(1), F(2)):
        v = Counter(Q=F(1), A=power, v2=power, v3=1+power, p3=F(-5))
        for j in (3, 2):
            x = v.pop("v%d" % j)
            y = v.pop("p%d" % j)
            assert x > 0 and y < 0
            v["Q"] += x/2
            v["v%d" % (j-1)] += x/2
            v["p%d" % (j-1)] += y-3*x/2
            v["u%d" % j] += x+y/20
        assert v["p1"] == -(29+15*power)/4
        v["H"] = v.pop("v1")
        v["u1"] = v["H"] + v.pop("p1")/20
        assert v["u1"] == (45*power-9)/80 > 0
        assert v["u2"] == (7+57*power)/40 > 0
        assert v["u3"] == power+F(3, 4) > 0
        assert v["Q"] == (7+5*power)/4
        assert v["H"] == (1+3*power)/4
        xp, sp = power+v["H"]/2, -power+v["H"]/2
        assert xp == (1+11*power)/8 and sp == (1-5*power)/8
        base = -power + a*xp + s*sp
        logs = 2*v["Q"] + X*xp + S*sp
        if power == 1:
            check("translation", base+a)
            check("unequal centers", base+F(1, 6)+g/2)
        if power == F(1, 2):
            # sqrt(B) = sqrt(X)/q^2; the combined q exponent stays positive.
            assert v["Q"]-2 == F(3, 8)
            check("small class", base+a/2, logs+X/2-2)
        if power == 2:
            check("large class", base+2*g, logs+2*T)
    crit = {name:log for name,p,log in tests if p == 0}
    assert crit == {"conic ST": -F(1, 6), "radial selection": -1,
                    "lifted line cube": -F(1, 2), "small class": -F(17, 8),
                    "large class": -F(7, 4)}
    print("exponents:", len(tests), "checks; critical log powers:",
          ", ".join("%s=%s" % (k, v) for k, v in crit.items()))


def norm(p):
    return p[0]**2+p[1]**2


def dot(p, q):
    return p[0]*q[0]+p[1]*q[1]


def sub(p, q):
    return (p[0]-q[0], p[1]-q[1])


def add(p, q):
    return (p[0]+q[0], p[1]+q[1])


def scale(p, a):
    return (a*p[0], a*p[1])


def mul(p, q):
    return (p[0]*q[0]-p[1]*q[1], p[1]*q[0]+p[0]*q[1])


def conj(p):
    return (p[0], -p[1])


def div(p, q):
    return scale(mul(p, conj(q)), F(1, norm(q)))


def primitive(coeffs):
    d = reduce(gcd, coeffs)
    return tuple(x//d for x in coeffs)


def poly(f, z):
    a, b, c, d, e, h = f
    x, y = z
    return a*x*x+2*b*x*y+c*y*y+2*d*x+2*e*y+h


def hypersurface(f):
    a, b, c, d, e, h = f
    det = a*c-b*b
    H1, H2 = b*e-c*d, b*d-a*e
    P0 = -d*H1-e*H2-h*det
    U1, U2 = P0*c, P0*a
    return ((U1-U2)**2-4*H1*(U1-U2)*(H1-H2)
            +4*U1*(H1-H2)**2)


def ellipse(a, b, d, t):
    # Gram entries a,b,d; squared test radius t.
    u, v = a+t, b+t
    C = b*u*u-2*d*u*v+a*v*v-4*t*(a*b-d*d)
    return primitive((b, -d, a, -b*u+d*v, d*u-a*v, C))


def ellipse_checks():
    P = [p for p in product(range(-3, 4), repeat=2) if norm(p)]
    shells = defaultdict(list)
    for p in P:
        shells[norm(p)].append(p)
    cap = 2*max(map(len, shells.values()))
    records, ties, collisions = 0, 0, 0
    labels, all_labels = {}, defaultdict(set)
    weights = Counter()
    for i, u in permutations(P, 2):
        a, b, d = norm(i), norm(u), dot(i, u)
        if a*b == d*d:
            continue
        for t, sites in shells.items():
            f = ellipse(a, b, d, t)
            assert hypersurface(f) == 0
            all_labels[f].add((a, b, d, t))
            for sign in (-1, 1):
                if (a-t)*sign < 0:
                    continue
                key = (sign, f)
                label = (a, b, d, t)
                if key in labels:
                    assert labels[key] == label
                    collisions += 1
                labels[key] = label
                weights[key] += 1
                assert weights[key] <= cap
            ties += (a == t)
            ims = {(norm(sub(z, i)), norm(sub(z, u))) for z in sites}
            assert len(ims) == len(sites)
            for rec in ims:
                assert poly(f, rec) == 0
                records += 1
    assert hypersurface((1, 0, 2, 0, 0, -1)) != 0
    assert hypersurface(ellipse(2, 3, 0, 1)) == 0
    assert -2*(8-12)+4*3*(3-4) == -4
    ambiguous = sum(len(v)>1 for v in all_labels.values())
    assert ties and ambiguous and max(weights.values()) == cap
    print("ellipses:", records, "records,", len(all_labels),
          "primitive curves,", ambiguous, "ambiguities before ordering,",
          collisions, "retained repeats,", ties, "ties; max weight", cap)

def circle_signs():
    # Construct exact circular coincidences between triples centered at
    # DIFFERENT points, including reflections and equal-radius controls.
    dirs = [(x, y) for x in range(-5, 6) for y in range(-5, 6)
            if x*x+y*y == 25]
    first, second = (6, -9), (-4, 3)
    strict = ties = 0
    for shape in permutations(dirs[:7], 3):
        for a, b in product(range(1, 5), repeat=2):
            for reflect in (False, True):
                transform = conj if reflect else lambda x: x
                A = [add(first, scale(p, a)) for p in shape]
                B = [add(second, scale(transform(p), b)) for p in shape]
                same = all(norm(sub(x, y)) == norm(sub(z, w))
                           for (x, y), (z, w) in zip(permutations(A, 2),
                                                      permutations(B, 2)))
                for direction in dirs:
                    x = add(first, scale(direction, b))
                    y = add(second, scale(transform(direction), a))
                    assert [norm(sub(p, x)) for p in A] == [
                        norm(sub(p, y)) for p in B]
                    d1 = norm(sub(x, first))-norm(sub(A[0], first))
                    d2 = norm(sub(y, second))-norm(sub(B[0], second))
                    if same:
                        assert d1 == d2 == 0 and a == b
                        ties += 1
                    else:
                        assert d1*d2 < 0
                        strict += 1
    print("circumcenter signs:", strict, "strict swaps;", ties, "ties")


def repeated_frames():
    # Rational rotations on a radius-25 shell around each of two owners.
    # Inverse classes at zero are large; several nonzero intersections occur.
    zero = (0, 0)
    centers = [(0, 0), (1, 2)]
    shell = [(x, y) for x in range(-25, 26) for y in range(-25, 26)
             if x*x+y*y == 625]
    sites = set(centers)
    H = []
    for p in centers:
        for v in shell:
            sites.add(add(p, v))
            H.append((p, div(v, (25, 0))))
    a, m = len(H), len(sites)
    assert len(set(H)) == a <= m
    assert all(norm(r) == 1 for p, r in H)

    def image(i, y):
        p, r = H[i]
        return mul(conj(r), sub(y, p))

    def inv(i, x):
        p, r = H[i]
        return add(p, mul(r, x))

    # Enumerate every nonsingleton inverse class exactly.
    pairs = defaultdict(set)
    translations = 0
    for i, j in permutations(range(a), 2):
        p, r = H[i]
        q, s = H[j]
        if r == s:
            assert p != q
            translations += 1
            continue
        w = div(sub(q, p), sub(r, s))
        v = inv(i, w)
        assert v == inv(j, w)
        pairs[w, v].update((i, j))
    assert sum(len(I)*(len(I)-1) for I in pairs.values())+translations == a*(a-1)
    large = {wv:I for wv, I in pairs.items() if len(I)**2 > 4*a}
    assert set(large) == {(zero, c) for c in centers}
    assert sum(map(len, large.values())) <= 2*a
    for J, K in permutations(pairs.values(), 2):
        assert len(J & K) <= 1
    images = [{image(i, y) for y in sites} for i in range(a)]
    assert all(len(A) == m for A in images)
    # Compare actual N counts against the independent intersection sum.
    counts = [sum(image(i, y) in images[k] for i in range(a))
              for y in sites for k in range(a)]
    assert sum(counts) == sum(len(A & B) for A in images for B in images)
    S = sum(x*x for x in counts)
    assert S*len(set.union(*images))**2 >= a**3*m**3
    trimmed = [A.copy() for A in images]
    threshold = 14
    for (w, v), I in large.items():
        mult = Counter(norm(sub(y, v)) for y in sites)
        bad = [y for y in sites if norm(sub(y, v)) and
               mult[norm(sub(y, v))] > threshold]
        for i in I:
            trimmed[i].discard(w)
            trimmed[i].difference_update(image(i, y) for y in bad)
    assert all(A for A in trimmed)
    pins = set.union(*trimmed)
    for x in pins:
        indices = {i for i, A in enumerate(trimmed) if x in A}
        assert all(len(I & indices) <= threshold for I in pairs.values())
    print("motions:", a, "frames,", len(centers), "owners,", m, "sites,",
          len(pairs), "inverse classes of size >=2,", len(large),
          "large at zero,", len(pins), "post-trim pins; second moment", S)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    exponents()
    ellipse_checks()
    circle_signs()
    repeated_frames()
