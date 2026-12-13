"""Exact local multiplicity bounds on the quadratic defect curve."""

from collections import Counter, defaultdict
from fractions import Fraction as R
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial
from pathlib import Path
import sys

from flint import nmod_mat, nmod_poly as F, fq_default_ctx, fq_default_poly_ctx

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check as c  # The checkpoint-17 operator, congruences, Taylor jets and minors.

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

P = 173
X = F([0, 1], P)
TIPS = ((2, 4, 6, 8, 10, 11, 12, 14, 16),
        (130, 132, 134, 135, 136, 137, 138, 139, 140))


def ordinary():
    counts = Counter()
    high = []
    for b in range(P):
        for d in range(1, P):
            deg, n = c.minors(b, d, P)
            pair = (deg < 613 and
                    (c.symbol**2).gcd(F([d, b, 1], P)).degree() == 2)
            assert 0 <= deg <= 613 and n >= 0
            if pair:
                assert n == 0
            if n > 1:
                high.append((b, d, n))
            counts[bool(pair), n] += 1
    print("interior (symbol pair, finite bound)", sorted(counts.items()))
    print("higher finite bounds", high)
    assert high == [(157, 49, 2)]


def det(u, v, w):
    return int(nmod_mat([u, v, w], P).det())


def endpoints():
    # Identify allowable limiting directions by the endpoint Taylor vectors.
    tests = {}
    for rev in (0, 1):
        for k in ([2*i for i in range(66, 72)] + [137, 139, 141] if rev
                  else [2*i for i in range(8)] + [9]):
            t = k*pow(2, -1, P) % P
            assert c.g(t) and c.gs(t)
            rows = [c.q, c.s, c.r]
            if rev:
                rows = [q[::-1] for q in rows[::-1]]
            vals = [F([0]*i + [int(a(t)) for a in q], P)
                    for i, q in enumerate(rows)]
            m = next(i for i in range(30) if any(v[i] for v in vals))
            assert m > 0
            U = [int(v[m]) for v in vals]
            T, W = [1, 0, 0], None
            if k in (4, 139):
                assert m == (2 if rev else 3)
                T = [int(rows[0][0].derivative().derivative()(t))*pow(2, -1, P) % P, 0, 0]
                W = [int(rows[0][1].derivative()(t)),
                     int(rows[1][0].derivative()(t)), 0]
                assert det(T, W, U)
            else:
                assert U[1] and rows[0][0].derivative()(t)
            # Verify zero coefficients over the integers, using the same
            # common scalar 2^603 on the three shifted rows.
            for i in range(3):
                q = jets(k-2*(2-i if rev else i))
                if rev:
                    q = q[::-1]
                assert all(not h[0] for h in q[:max(0, m-i)])
                if not i and W:
                    assert not q[0][1]
            hits = set()
            for y in range(1, P+1):
                V = [int(v(y)) if y < P else int(v[29]) for v in vals]
                h = det(T, U, V)
                if W is None:
                    possible = h == 0
                else:
                    a, b = det(T, W, V), det(V, W, U)
                    possible = (a*b == 0 if m == 3 else (h*h-a*b) % P == 0)
                if possible:
                    hits.add((rev, y) if y < P else (2, 0))
            tests[k] = hits
    bounds = Counter()
    for rev in (0, 1):
        for y in range(1, P+1-rev):
            qy = c.q[-1] if y == P else sum(h*pow(y, i, P) for i, h in enumerate(c.q))
            # y is in the original coordinate here.
            B = ((c.s[-1]//c.g)*qy if rev else (c.q[0]//c.g)*qy(X-1))
            assert 0 <= B.degree() <= 613
            key = (2, 0) if y == P else (rev, pow(y, -1, P) if rev else y)
            d = B.gcd(B(X-1))
            for k, hits in tests.items():
                if key not in hits:
                    z = X - (k*pow(2, -1, P) % P)
                    while not d % z:
                        d //= z
            bounds[d.degree()] += 1
    print("distinct endpoint classes", sorted(bounds.items()))
    assert sum(bounds.values()) == 2*P-1 and max(bounds) <= 1


jets = lru_cache(None)(c.jets)


@lru_cache(None)
def coefficients(k, rev, step=1):
    # The coefficient of v^l e^i d^j, where t=k/2+v, e=x+y, d=xy.
    # Remove G-division locally. Both q-rows are multiplied by 2^603.
    q, s = jets(k), jets(k-2*step)
    out = [defaultdict(int) for _ in range(4)]
    for a in range(27+step):
        for b in range(a+1, 28+step):
            h = q[a]*s[b-step] if a < 28 and b >= step else c.Z()
            if a >= step and b < 28:
                h -= q[b]*s[a-step]
            n, j = b-a-1, 27+step-b if rev else a
            for r in range(n//2+1):
                scale = (-1)**r * comb(n-r, r)
                for l in range(4):
                    out[l][n-2*r, j+r] += scale*h[l]
    data = [{u: v for u, v in q.items() if v} for q in out]
    assert step == 2 or any((0, 0) in q for q in data)
    return data


@lru_cache(None)
def profile(k, rev, side):
    # Side 1 is 1 < ord d / ord e < 2, side 2 is > 2.
    def precedes(i, j, a, b):
        return i+2*j <= a+2*b and (i+j <= a+b if side == 1 else j <= b)

    data = []
    for q in coefficients(k, rev):
        best, = [(i, j) for i, j in q
                 if not any((i, j) != (a, b) and precedes(a, b, i, j) for a, b in q)]
        assert q[best] % P
        data.append(best)
        if best == (0, 0):
            break
    return data


def lines(A):
    return {(R(i-a, v-u), R(j-b, v-u))
            for (u, (i, j)), (v, (a, b)) in combinations(enumerate(A), 2)}


def active(A, D, w):
    values = [i+j*D+l*w for l, (i, j) in enumerate(A)]
    return tuple(l for l, x in enumerate(values) if x == min(values))


def simultaneous(A, B, side):
    # Intersect two lower envelopes. Sample every crossing and open
    # interval on coincident lines, including the unbounded interval.
    def inside(r):
        return r > side and (side == 2 or r < 2)

    for (a, b), (x, y) in product(lines(A), lines(B)):
        if b != y:
            values = [(x-a)/(b-y)]
        elif a != x:
            continue
        else:
            cuts = {R(side)} | ({R(2)} if side == 1 else set())
            for i, j in lines(A) | lines(B) | {(0, 0)}:
                if b != j and inside(r := (i-a)/(b-j)):
                    cuts.add(r)
            values = sorted(cuts)
            if side == 2:
                values.append(max(values)+1)
            values += [(i+j)/2 for i, j in zip(values, values[1:])]
        for D in values:
            w = a+b*D
            I, J = active(A, D, w), active(B, D, w)
            if inside(D) and w > 0 and min(len(I), len(J)) > 1:
                yield a, b, D, I, J


def unit_gcd(f, g):
    assert f or g
    h = f.gcd(g)
    return h // X**next(i for i, v in enumerate(h) if v)


def open_cones(rev):
    seen = set()
    for k in TIPS[rev]:
        for side in (1, 2):
            A, B = [profile(s, rev, side) for s in (k, k-2)]
            for a, b, D, I, J in simultaneous(A, B, side):
                seen.add((k, side, str(a), str(b), I, J))
                critical = (k == 6 and D == 3)
                if critical:
                    assert a == 2 and b == 0
                forms = []
                for L, H, s in [(A, I, k), (B, J, k-2)]:
                    if not critical:
                        # v=e^a d^b Z factors out one common monomial.
                        assert len({(L[l][0]+a*l, L[l][1]+b*l) for l in H}) == 1
                    forms.append(F([int(coefficients(s, rev)[l][u] % P) if l in H else 0
                                    for l, u in enumerate(L)], P))
                if critical:
                    assert I == (1, 2) and forms[0].degree() == 2 and forms[0][1]
                else:
                    assert unit_gcd(*forms) == 1
    print("open cones", rev, sorted(seen))


def width(k, rev, n):
    return [min(i+n*j for i, j in q) for q in coefficients(k, rev)]


def scaled(k, rev, n, w, offset=0):
    # n=2 means e=h, d=h^2 u. n=1 means e=h u, d=h.
    m = min(a+l*w for l, a in enumerate(width(k, rev, n)))
    assert 4*w > m + offset
    out = []
    for l, q in enumerate(coefficients(k, rev)):
        row = {j if n == 2 else i: int(a % P)
               for (i, j), a in q.items() if i+n*j+l*w == m + offset}
        out.append(F([row.get(j, 0) for j in range(1+max(row, default=-1))], P))
    return out


def special(rev, n):
    hits = defaultdict(list)
    for k in TIPS[rev]:
        cuts = {R(0)}
        for s in (k, k-2):
            A = [(x, 0) for x in width(s, rev, n)]
            cuts.update(x for x, y in lines(A) if x > 0 and len(active(A, 0, x)) > 1)
        edges = sorted(cuts)
        edges.append(max(edges)+1)
        for w in sorted(cuts - {0}) + [(i+j)/2 for i, j in zip(edges, edges[1:])]:
            L = [scaled(s, rev, n, w) for s in (k, k-2)]
            for u in range(n-1, P):
                pair = [F([int(t(u)) for t in q], P) for q in L]
                g = unit_gcd(*pair)
                if g == 1:
                    continue
                assert w in cuts and w.denominator == 1 and g.degree() == 1
                z = int(-g[0]/g[1])
                hits[u].append((k, int(w), z))
    for u, cases in sorted(hits.items()):
        if len(cases) == 1:
            continue
        if n == 1:
            assert not rev and u == 100 and cases == [(6, 1, 7), (10, 3, 145)]
            # The first case fails the nonadjacent determinant at weight 3.
            N = coefficients(6, 0, 2)
            assert min(i+j+l for l, q in enumerate(N) for i, j in q) == 3
            lead = sum(int(a % P)*100**i*7**l for l, q in enumerate(N)
                       for (i, j), a in q.items() if i+j+l == 3)
            assert lead % P == 34
            print("  rejected by nonadjacent minor", cases[0], "residue", lead % P)
            continue
        slopes = []
        for k, w, z in cases:
            for s in (k, k-2):
                L = scaled(s, rev, n, w)
                if not any(h(u) for h in L):
                    break
            else:
                raise AssertionError((k, w, z, u))
            i, = [i for i, h in enumerate(L) if h]
            D = min(a+2*b for a, b in coefficients(s, rev)[i])
            assert [j for j, a in enumerate(width(s, rev, n)) if a+j*w == D+i*w] == [i]
            H = c.Z([coefficients(s, rev)[i].get((D-2*r, r), 0)
                     for r in range(D//2+1)])
            common = H if not slopes else common.gcd(H)
            den = int(L[i].derivative()(u))*pow(z, i, P) % P
            row = scaled(s, rev, n, w, 1)
            num = sum(int(h(u))*pow(z, j, P) for j, h in enumerate(row))
            slopes.append(-num*pow(den, -1, P) % P)
        assert not c.red(common, P)(u) and c.red(common, P).derivative()(u)
        print("  shared", u, "next coefficients", slopes)
        assert len(set(slopes)) == len(slopes)
    print("chart", rev, n, "hits", sorted(hits.items()))


def double_ends():
    for rev in (0, 1):
        B = ((c.s[-1]//c.g)*c.q[-1] if rev else (c.q[0]//c.g)*c.s[0])
        assert B.degree() == 613
        g = B.gcd(B(X-1))
        for k in TIPS[rev]:
            s = k*pow(2, -1, P) % P
            assert c.g(s) and c.gs(s) and not g(s)
            while not g(s):
                g //= X-s
        assert g == 1
        open_cones(rev)
        special(rev, 1)
        special(rev, 2)


def symbol_pairs():
    field = fq_default_ctx(P, 2, "w")
    S = fq_default_poly_ctx(field)
    V = S.gen()
    roots = S([int(x) for x in c.symbol]).roots()
    units = [field(i) for i in range(1, P)]
    norm = [a for a, m in (V**(P+1)-1).roots()]
    assert len(norm) == P+1
    ratios = units + [a for a in norm if a**P != a]
    assert len(ratios) == 2*P-2
    top = [S([int(g[603-j]) for g in c.q]) for j in range(5)]

    def form(a, m, u):
        co = []
        for j in range(m+1):
            row = top[j]
            for _ in range(m-j):
                row = row.derivative()
            co.append(row(a)*u**(m-j)/factorial(m-j))
        return S(co)

    def repeated(a, m, u):
        H, J = form(a, m, field(1)), form(a, m, u)
        diff = J-H if not u.is_one() else m*H-V*H.derivative()
        scale = a/(u-1) if not u.is_one() else a
        return H*J + V**2*scale*(H*diff.derivative()-diff*H.derivative())

    # Exact homogeneous part at either root of 4z^2-z-1.
    z = c.T
    poly = 4*z*z-z-1
    A = c.A.derivative().derivative()//2
    B = c.Z([h[602] for h in c.Q]).derivative()
    C = c.Z([h[601] for h in c.Q])
    assert not (B+3*z*A) % poly and not (4*C-3*z*z*A) % poly
    counts = Counter()
    pairs = 0
    for a, m in roots:
        H = form(a, m, field(1))
        assert H.degree() == m and not H[0].is_zero() and H.gcd(H.derivative()).degree() == 0
    for (a, m), (b, n) in combinations_with_replacement(roots, 2):
        if a**P == a and b**P == b:
            choices = units if a != b else ratios
        elif a**P == b:
            choices = norm
        else:
            continue
        pairs += 1
        H = form(a, m, field(1))
        if a == b:
            J, r = divmod(repeated(a, m, field(0)), V**m)
            assert r.is_zero() and J.degree() == m and not J[0].is_zero()
            assert J.gcd(J.derivative()).degree() == 0
        for u in choices:
            K = form(b, n, u)
            L = repeated(a, m, u) if a == b else H*K
            assert L.degree() == m+n and not L[0].is_zero()
            g = L.gcd(L.derivative())
            d = g.degree()
            counts[d] += 1
            if d <= 1:
                continue
            assert d == m == n == 2 and a != b and u == b/a
            assert (4*a*a-a-1).is_zero() and (4*b*b-b-1).is_zero()
            assert H.gcd(K).degree() == 2
            J, T = form(a, 3, field(1)), form(b, 3, u)
            slopes = [u/r*(2*(a+b)*r**2/(b-a) - J(r)/H.derivative()(r)
                           + T(r)/K.derivative()(r)) for r, _ in H.roots()]
            assert len(slopes) == 2 and slopes[0] != slopes[1]
    print("symbol pairs", pairs, "tangent gcd degrees", sorted(counts.items()))
    assert pairs == 16 and counts[2] == 1
    print("double tangent separated by third-order terms")


if __name__ == "__main__":
    c.inputs(sys.argv[1])
    c.setup(P)
    endpoints()
    double_ends()
    symbol_pairs()
    ordinary()
