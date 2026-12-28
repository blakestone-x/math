"""Exact finite tests for complex-circles.md. Python 3.10+, standard library."""

from fractions import Fraction as Q
from itertools import product


# Gaussian rationals as pairs. A point in C^2 is a pair of these pairs.
ZERO = (0, 0)
ONE = (1, 0)
I = (0, 1)


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def sub(a, b):
    return a[0]-b[0], a[1]-b[1]


def mul(a, b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def norm(a):
    return a[0]**2 + a[1]**2


def div(a, b):
    u, v = mul(a, (b[0], -b[1]))
    return Q(u, norm(b)), Q(v, norm(b))


def orbit(x, y, phase):
    return tuple(add(a, mul(phase, sub(b, a))) for a, b in zip(x, y))


phases = [(Q(a, 5), Q(b, 5)) for a, b in product(range(-5, 6), repeat=2)
          if a*a+b*b == 25]
assert len(phases) == 12 and all(norm(u) == 1 for u in phases)


def concentrated(b, multiplier=2):
    # Targets y=(s/(t-i),(t+i)/(t-i)), t=1..b, s in [1,H]^2.
    # Center x=((c-ia)/(-2i),0) for each choice of Gaussian a and c.
    H = 4*b*multiplier
    zeta = {t: div((t, 1), (t, -1)) for t in range(1, b+1)}
    assert len(set(zeta.values())) == b and all(norm(z) == 1 for z in zeta.values())
    targets = {(t, s): (div(s, (t, -1)), zeta[t]) for t in zeta
               for s in product(range(1, H+1), repeat=2)}
    arms, centers, lines = set(), set(), set()
    for a in product(range(1, H//(4*b)+1), repeat=2):
        for c in product(range(1, H//2+1), repeat=2):
            x = (div(sub(c, mul(I, a)), (0, -2)), ZERO)
            centers.add(x)
            # On the complex line (x_1,0) + w*(a-x_1,1) there is only
            # one possible label at each w. Every available w occurs.
            line = (x, sub(a, x[0]))
            assert line[1] == div(add(c, mul(I, a)), (0, 2))
            assert line not in lines
            lines.add(line)
            for t, w in zeta.items():
                s = add(mul((t, 0), a), c)
                y = targets[t, s]
                assert y == (add(x[0], mul(w, line[1])), w)
                assert (x, y) not in arms
                arms.add((x, y))
    # The invertible shear (z,w) -> (z+Lw,w) preserves complex circles.
    points = centers | set(targets.values())
    n = len(points)
    assert n == len(centers)+b*H**2
    L = (4*H*b**2, 0)
    assert len({add(z, mul(L, w)) for z, w in points}) == n
    assert (b+1)**2 <= n < len(centers)**2
    assert len(lines) == (H//(4*b))**2*(H//2)**2
    assert len(arms) == b*len(lines)
    assert len(arms)*b**3 >= Q(n*n, 100)
    print("Concentrated centers, b", b, "H", H, "N", n, "centers", len(centers),
          "lines", len(lines), "arms", len(arms),
          "arms*b^3/N^2", Q(len(arms)*b**3, n*n))


def tubes():
    # A = {w=0}. B = {alpha*z+beta*w=c}. Test circles from A
    # through y in a fixed tube around A against the tube through y around B.
    labels = list(product(range(-1, 2), repeat=2))
    tested = contained = max_hits = max_centers = 0
    for alpha, beta, c in [(ONE, ZERO, ZERO), (ONE, I, ONE),
                           (ONE, (1, -1), (-1, 1)), (ZERO, ONE, ONE)]:
        def form(point):
            z, w = point
            return sub(add(mul(alpha, z), mul(beta, w)), c)

        for y in [(ONE, ONE), ((1, 1), I), ((-1, 0), (2, 1)), (I, (-1, -1))]:
            if not norm(form(y)):
                continue
            both = 0
            for a in labels:
                x = (a, ZERO)
                circle = [orbit(x, y, q) for q in phases]
                assert all(norm(p[1]) == norm(y[1]) for p in circle)
                hits = sum(norm(form(p)) == norm(form(y)) for p in circle)
                tested += 1
                if form(x) == ZERO or form(x) == form(y):
                    assert hits == len(phases)
                    contained += 1
                    both += 1
                else:
                    assert hits <= 2
                    max_hits = max(max_hits, hits)
            assert both <= (2 if alpha != ZERO else 0)
            max_centers = max(max_centers, both)
    assert max_hits == max_centers == 2
    print("Tube tests", tested, "double containments", contained,
          "max isolated intersections", max_hits, "max centers per target", max_centers)


# Real polynomial ring in (u,v,s,t) corresponding to (u+iv,s+it).
# Sparse integer polynomials suffice for the differential checks.
def plus(p, q, sign=1):
    r = p.copy()
    for a, c in q.items():
        r[a] = r.get(a, 0)+sign*c
    return {a: c for a, c in r.items() if c}


def times(p, q):
    r = {}
    for a, c in p.items():
        for b, d in q.items():
            k = tuple(i+j for i, j in zip(a, b))
            r[k] = r.get(k, 0)+c*d
    return {a: c for a, c in r.items() if c}


def der(p, j):
    return {a[:j]+(a[j]-1,)+a[j+1:]: a[j]*c for a, c in p.items() if a[j]}


unit = {(0, 0, 0, 0): 1}
U, V, S, T = [{tuple(int(i == j) for i in range(4)): 1} for j in range(4)]


def rotate(p, a):
    # dP[i(y-(a,0))] with real a.
    r = plus(times(U, der(p, 1)), times(V, der(p, 0)), -1)
    r = plus(r, der(p, 1), -a)
    r = plus(r, times(S, der(p, 3)))
    return plus(r, times(T, der(p, 2)), -1)


def rank_mod(rows):
    prime = 101
    basis = {}
    for row in rows:
        for i in range(len(row)):
            a = row[i]
            if a % prime:
                if i not in basis:
                    basis[i] = [(v*pow(a, -1, prime)) % prime for v in row]
                    break
                row = [(x-a*y) % prime for x, y in zip(row, basis[i])]
    return len(basis)


def differential():
    mon = [a for a in product(range(4), repeat=4) if sum(a) <= 3]
    # The cylinder |s+it|=1 has enough test sites to detect all degree <=3
    # relations. A rank lower bound modulo 101 lifts to the rationals.
    rows = []
    for u, v, w in product(range(4), range(4), phases):
        s, t = int(w[0]*5), int(w[1]*5)
        rows.append([u**a*v**b*s**c*t**d for a, b, c, d in mon])
    # Scaling the last two coordinates by 5 only scales evaluation columns.
    r = rank_mod(rows)
    F = plus(plus(times(S, S), times(T, T)), unit, -1)
    multiples = [times(F, p) for p in [unit, U, V, S, T]]
    assert all(rotate(F, a) == {} for a in (0, 1))
    for p in multiples:
        for j in (0, 1):
            assert der(p, j) in [{}, F]

    def vectors(ps):
        return [[p.get(a, 0) for a in mon] for p in ps]

    images = [rotate(p, a) for p in multiples for a in (0, 1)]
    assert len(mon)-r == rank_mod(vectors(multiples)) == 5
    assert rank_mod(vectors(multiples+images)) == 5
    # Verify exact closure on the integers, including the affine terms.
    for a in (0, 1):
        assert [rotate(p, a) for p in multiples] == [
            {}, plus({}, times(F, V), -1), plus(times(F, U), F, -a),
            plus({}, times(F, T), -1), times(F, S)]
    # T_1-T_0 gives -d_v and the Lie bracket yields -d_u.
    for m in mon:
        p = {m: 1}
        assert plus(rotate(p, 1), rotate(p, 0), -1) == plus({}, der(p, 1), -1)
        comm = plus(rotate(rotate(p, 1), 0), rotate(rotate(p, 0), 1), -1)
        assert comm == plus({}, der(p, 0), -1)
    print("Degree <=3 cylinder, sites", len(rows), "evaluation rank", r,
          "vanishing dimension", len(mon)-r, "Lie brackets checked", len(mon))


if __name__ == "__main__":
    for b, multiplier in ((3, 2), (3, 3), (5, 2), (8, 2)):
        concentrated(b, multiplier)
    tubes()
    differential()
