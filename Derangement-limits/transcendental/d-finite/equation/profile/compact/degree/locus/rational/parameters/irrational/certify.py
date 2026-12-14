"""Quadratic recurrence defect. Exact replay at 293 and 173.

Run: python3 -B certify.py q.csv
The upstream operator is the only data dependency.
"""

from collections import Counter, defaultdict
from fractions import Fraction as R
from functools import cache
from hashlib import sha256
from itertools import combinations, combinations_with_replacement
from math import comb, prod
from pathlib import Path
import sys

from flint import (
    fmpz,
    fmpz_poly as ZZ,
    nmod_poly as F,
    nmod_mat,
    fq_default_ctx,
    fq_default_poly_ctx,
)

if not __debug__:
    raise RuntimeError("Enable assertions")

SHA = "4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"
T = ZZ([0, 1])


def read(path):
    global Q, A, G, rad
    raw = Path(path).read_bytes()
    assert sha256(raw).hexdigest() == SHA
    Q = [ZZ([fmpz(k) for k in line.split(",")]) for line in raw.decode().splitlines()]
    assert len(Q) == 28 and all(v.degree() == 603 for v in Q)
    A = ZZ([v[603] for v in Q])
    fac = A.factor()[1]
    rad = prod(h for h, _ in fac)
    for h, m in fac:
        for j in range(m):
            assert not ZZ([v[603 - j] for v in Q]) % h ** (m - j)
    lam = (2 * T - 9) * (T - 2) * prod(T - i for i in range(8))
    mu = (
        384
        * (2 * T - 135)
        * (2 * T - 137) ** 2
        * (2 * T - 139)
        * prod(T - i for i in range(65, 71))
    )
    G, r = divmod(Q[0], lam)
    assert not r and G.degree() == 593
    S = [v(T - 1) for v in Q]
    assert S[27] == G * mu
    for u, v in zip(Q + [ZZ()], [ZZ()] + S):
        assert not (S[0] * u - Q[1] * v) % G
    print("operator", SHA, "exact orders, endpoints and adjacent identities")


def red(poly):
    return F([int(c % p) for c in poly], p)


def setup(prime):
    global p, X, q, rows, g, U, symbol
    p = prime
    assert fmpz(p).is_prime()
    X = F([0, 1], p)
    q = list(map(red, Q))
    rows = [[X * 0] * i + [v(X - i) for v in q] for i in range(3)]
    g = red(G)
    assert g.degree() == 593 and q[0].degree() == 603
    symbol, r = red(A), red(rad)
    assert symbol.degree() == 27 and symbol[0] and r.degree() == 20
    assert r.gcd(r.derivative()) == 1
    h, inv, _ = rows[1][1].xgcd(g)
    assert h == 1
    b = (inv * q[1]) % g
    u0 = []
    for u, v in zip(q + [X * 0], rows[1]):
        h, rem = divmod(u - b * v, g)
        assert not rem
        u0.append(h)
    U = [u0, [X * 0] + [v(X - 1) for v in u0], rows[2]]
    print("prime", p, "radical degree", r.degree(), "normalized rows integral")


def remainder(row, b, c):
    # Horner in z, using z^2 = -bz-c.
    a, d = row[-1], 0 * X
    for h in reversed(row[:-1]):
        a, d = h - c * d, a - b * d
    return a, d


def det(r, s):
    return r[0] * s[1] - r[1] * s[0]


def interior():
    counts, high, defects = Counter(), [], []
    shifted = g(X - 1)
    pg = g * shifted
    roots, regular = [], Counter()
    support = symbol**2
    for b in range(p):
        for c in range(1, p):
            K = X**2 + b * X + c
            pairing = int(not support % K)
            f, h = [remainder(row, b, c) for row in rows[:2]]
            M, rem = divmod(det(f, h), g)
            assert not rem and 0 <= M.degree() <= 613
            S, err = divmod(
                det(remainder(rows[1][1:], b, c), remainder(rows[2][1:], b, c)), shifted
            )
            assert not err
            D = M.gcd(S)
            N = L = D
            if D.degree():
                N = D.gcd(det(f, remainder(rows[2], b, c)))
                norm = [remainder(row, b, c) for row in U]
                minors = [det(u, v) for u, v in combinations(norm, 2)]
                L = minors[0].gcd(minors[1]).gcd(minors[2])
                assert L and not N % L
                if L.degree():
                    defects.append((b, c, *map(int, L)))
                if D.degree() >= 2:
                    high.append((b, c, D.degree(), N.degree(), L.degree()))
                    print(
                        "  high",
                        b,
                        c,
                        "adjacent gcd",
                        D,
                        "with nonadjacent",
                        N,
                        "normalized",
                        L,
                    )
                    print(
                        "    G, G(t-1), middle row mod gcd",
                        g % D,
                        g(X - 1) % D,
                        tuple(v % D for v in h),
                    )
                    print("    normalized (01,02,12) mod gcd", tuple(v % D for v in minors))
                if p == 293 and (b, c) == (160, 82):
                    assert D.degree() == 2 and not any(v % D for v in h)
                    assert not pg % D and L == 1 and N == D
                    assert D == (X + 31) * (X + 32)
                    assert [v % D for v in minors] == [134 * X + 233, 171 * X + 27, 0 * X]
                if p == 173 and (b, c) == (157, 49):
                    assert L == X**2 + 154 * X + 29 and not L.roots()
                    assert symbol.gcd(K) == 1 and M.degree() == 613
                    assert L.gcd(pg) == 1 and any(v % L for v in h)
            counts[pairing, D.degree(), N.degree(), L.degree()] += 1
            assert not pairing or L == 1
            if L.degree() == 1:
                t = int(-L[0] / L[1])
                k, ds = regular_point(t, b, c)
                regular[k] += 1
                if not roots and all(k):
                    roots.append((t, b, c, ds))
    print(
        "  interior (symbol pair, adjacent, with nonadjacent, normalized)",
        sorted(counts.items()),
    )
    print("  classes", sum(counts.values()), "positive normalized bounds", len(defects))
    print("  retained rows sha256", sha256(repr(defects).encode()).hexdigest())
    print("  higher adjacent bounds", high)
    assert sum(counts.values()) == p * (p - 1)
    assert max(k[-1] for k in counts) <= (1 if p == 293 else 2)
    if p == 173:
        assert [d[:2] for d in defects if len(d) >= 5] == [(157, 49)]
    else:
        assert (160, 82) in [d[:2] for d in high]
    print("  Jacobian minors tb,tc,bc (nonzero)", sorted(regular.items()))
    if p == 293:
        assert all(k[0] or k[1] for k in regular)
    print("  sample regular (t,b,c,minors)", roots)


@cache
def jet(k):
    # Coefficients through v^3 in 2^603 q(k/2 + v,z).
    out = []
    for f in Q:
        w = f
        data = []
        for j in range(4):
            a = fmpz(0)
            for i in range(603 - j, -1, -1):
                a = a * k + (w[i] << (603 - j - i))
            c, r = divmod(a << j, (1, 1, 2, 6)[j])
            assert not r
            data.append(c)
            w = w.derivative()
        out.append(ZZ(data))
    return out


def wedge(a, b, c):
    return int(nmod_mat([a, b, c], p).det())


def endpoint_data(rev):
    # Exact vanishing, independence of initial vectors, finite-field chart.
    ks = list(range(132, 144, 2)) + [137, 139, 141] if rev else list(range(0, 16, 2)) + [9]
    result = {}
    for k in ks:
        t = k * pow(2, -1, p) % p
        assert g(t) and g(t - 1)
        V = [
            [ZZ()] * i + (jet(k - 2 * (2 - i))[::-1] if rev else jet(k - 2 * i))
            for i in range(3)
        ]
        V = [v + [ZZ()] * (30 - len(v)) for v in V]
        m = min(j for j in range(30) if any(row[j][0] for row in V))
        l = min(i for i in range(4) if any(row[0][i] for row in V))
        assert m >= 1 and l == (2 if k in (4, 139) else 1)

        def coeff(a, b):
            return [int(row[b][a] % p) for row in V]

        T0, J, W = coeff(l, 0), coeff(0, m), coeff(1, 1)
        if l == 1:
            assert nmod_mat([T0, J], p).rank() == 2
        else:
            assert m == (2 if rev else 3) and wedge(T0, W, J)
        result[t] = T0, J, W, m, l, [F([int(v[0] % p) for v in row], p) for row in V]
    return result


def endpoints():
    # Each distinct pair meeting 0 or infinity, counted once.
    tables = [endpoint_data(i) for i in (0, 1)]
    bounds = Counter()
    for rev in (0, 1):
        for y in range(1, p + 1 - rev):
            # y=p represents infinity.
            qy = q[27] if y == p else sum(a * pow(y, j, p) for j, a in enumerate(q))
            B = qy * (rows[1][-1] // g) if rev else qy(X - 1) * (q[0] // g)
            assert 0 <= B.degree() <= 613
            H = B.gcd(B(X - 1))
            initial = H.degree()
            # The two-endpoint pair admits tests in both root charts.
            for r in ([rev] if y < p else [0, 1]):
                for t, (T0, J, W, m, l, R0) in tables[r].items():
                    if H(t):
                        continue
                    z = pow(y, -1, p) if r and y < p else y
                    V = [int(v(z)) if z < p else int(v[29]) for v in R0]
                    h = wedge(T0, V, J)
                    if l == 1:
                        keep = h == 0
                    else:
                        a, c = wedge(V, W, J), wedge(T0, W, V)
                        keep = a * c == 0 if m == 3 else (a * c - h * h) % p == 0
                    if not keep:
                        while not H(t):
                            H //= X - t
            bounds[rev, initial, H.degree()] += 1
            if H.degree() > 1:
                print("  high endpoint", rev, y, H, H.factor())
    print("  endpoints (reversed, before, after)", sorted(bounds.items()))
    print(
        "  distinct endpoints",
        sorted(sum((Counter({d: n}) for (r, b, d), n in bounds.items()), Counter()).items()),
    )
    assert sum(bounds.values()) == 2 * p - 1 and max(k[2] for k in bounds) <= 1


def regular_point(t, b, c):
    # For each normalized row F=q0*K+R, take the derivative of R wrt t
    # by reducing F_t, and wrt b,c by reducing -z*q0 and -q0.
    K = X**2 + b * X + c
    data = []
    for row in U:
        q0, r = divmod(F([int(h(t)) for h in row], p), K)
        rt = F([int(h.derivative()(t)) for h in row], p) % K

        def vector(f):
            return int(f[0]), int(f[1])

        data.append([vector(h) for h in (r, rt, (-X * q0) % K, (-q0) % K)])
    pivot = next(i for i, r in enumerate(data) if any(r[0]))
    r = data.pop(pivot)
    J = []
    for s in data:
        assert not det(r[0], s[0]) % p
        J.append([(det(r[i], s[0]) + det(r[0], s[i])) % p for i in range(1, 4)])
    minors = tuple(
        (J[0][i] * J[1][j] - J[0][j] * J[1][i]) % p for i, j in combinations(range(3), 2)
    )
    return tuple(int(d != 0) for d in minors), minors


@cache
def minors_at(k, rev, step=1):
    # Wedge z^a,z^b with a<b gives d^a times h_(b-a-1),
    # with h_0=1,h_1=e,h_n=e*h_(n-1)-d*h_(n-2).
    left = jet(k) + [ZZ()] * step
    right = [ZZ()] * step + jet(k - 2 * step)
    if rev:
        left, right = right[::-1], left[::-1]
    out = defaultdict(ZZ)
    for a, b in combinations(range(len(left)), 2):
        v = left[a] * right[b] - left[b] * right[a]
        n = b - a - 1
        for j in range(1 + n // 2):
            out[n - 2 * j, j + a] += ((-1) ** j * comb(n - j, j)) * v
    return tuple({key: v[u] for key, v in out.items() if v[u]} for u in range(4))


def min_profile(H, side):
    # On (1,2) or (2,infinity) one term dominates in each v layer
    # through the first unit constant. Test both bounding rays.
    terms = []
    for m in H:
        a, b = min(m, key=lambda x: (2 * x[1] + x[0], x[1] if side == 2 else sum(x)))
        assert all(
            a + 2 * b <= i + 2 * j and (b <= j if side == 2 else a + b <= i + j) for i, j in m
        )
        assert m[a, b] % p
        terms.append((a, b))
        if a == b == 0:
            return terms
    raise AssertionError("jet too short")


def ties(terms):
    return {
        (R(a - i, v - u), R(b - j, v - u))
        for (u, (a, b)), (v, (i, j)) in combinations(enumerate(terms), 2)
    }


def active(terms, D, w):
    weights = [a + b * D + i * w for i, (a, b) in enumerate(terms)]
    return tuple(i for i, t in enumerate(weights) if t == min(weights))


def samples(cuts, base, stop=None):
    # Every cut, one point per interval, and one beyond the last finite cut.
    values = sorted({x for x in cuts if base < x and (stop is None or x < stop)})
    ends = [R(base)] + values
    ends.append(R(stop) if stop else ends[-1] + 2)
    return sorted(values + [(x + y) / 2 for x, y in zip(ends, ends[1:])])


def unit_gcd(H, J):
    assert H or J
    v = H.gcd(J)
    while not v[0]:
        v //= X
    return v


def open_case(k, rev):
    H = [minors_at(j, rev) for j in (k, k - 2)]
    for side in (1, 2):
        T0, T1 = [min_profile(A0, side) for A0 in H]
        lines = ties(T0) | ties(T1) | {(R(0), R(0))}
        cuts = {(a - c) / (d - b) for (a, b), (c, d) in combinations(lines, 2) if b != d}
        for D in samples(cuts, side, 2 if side == 1 else None):
            # Each possible w comes from the first equation. Include all
            # crossings and sign changes in the cut list above.
            for a, b in ties(T0):
                w = a + b * D
                I, J = [active(T, D, w) for T in (T0, T1)]
                if w <= 0 or min(len(I), len(J)) < 2:
                    continue
                # At isolated crossings try all equivalent formal slopes.
                scaled = []
                for A0, T, I0 in zip(H, (T0, T1), (I, J)):
                    scaled.append(
                        F(
                            [
                                int(A0[u][pair] % p) if u in I0 else 0
                                for u, pair in enumerate(T)
                            ],
                            p,
                        )
                    )
                if k == 6 and D == 3:
                    assert (
                        D in cuts and w == 2 and I == (1, 2) and scaled[0][2] and scaled[0][1]
                    )
                else:
                    # The substitutions v=e^a0 d^b0 Z must yield a single
                    # common monomial per equation among the tied terms.
                    def factors(a0, b0):
                        return all(
                            len({(T[u][0] + u * a0, T[u][1] + u * b0) for u in S}) == 1
                            for S, T in [(I, T0), (J, T1)]
                        )

                    assert any(factors(y, z) for y, z in lines if y + z * D == w)
                    assert unit_gcd(*scaled) == 1
                yield (k, side, str(a), str(b), I, J)


def layers(H, n, w, extra=0):
    # The scaled polynomial, coefficient of h^extra, over the integers.
    lo = min(u * w + i + n * j for u, B in enumerate(H) for (i, j) in B)
    assert 4 * w > lo + extra
    result = []
    for u, B in enumerate(H):
        poly = ZZ()
        for (i, j), v in B.items():
            if u * w + i + n * j == lo + extra:
                poly[j if n == 2 else i] += v
        result.append(poly)
    return result


def charts(centers, rev, n):
    hits = defaultdict(list)
    removed = []
    for k in centers:
        H = [minors_at(r, rev) for r in (k, k - 2)]
        cuts = set()
        for B in H:
            m = [(min(i + n * j for i, j in C), 0) for C in B]
            cuts |= {a for a, b in ties(m)}
        for w in samples(cuts, 0):
            pol = [[red(v) for v in layers(B, n, w)] for B in H]
            for u in range(n - 1, p):
                tests = [F([int(h(u)) for h in V], p) for V in pol]
                L = unit_gcd(*tests)
                if L.degree() == 0:
                    continue
                assert w.denominator == 1 and L.degree() == 1 and w in cuts
                z = int(-L[0] / L[1])
                assert z
                # Additional necessary check using the outer rows.
                N = minors_at(k, rev, 2)
                low = min(r * w + i + n * j for r, C in enumerate(N) for (i, j) in C)
                if low < 4 * w:
                    value = (
                        sum(int(red(h)(u)) * z**i for i, h in enumerate(layers(N, n, w))) % p
                    )
                    if value:
                        removed.append((u, k, int(w), z, value))
                        continue
                hits[u].append((k, int(w), z))
    print("  chart", rev, n, "discarded by outer rows", removed)
    print("  chart", rev, n, "surviving (u, [(k,w,z)])", sorted(hits.items()))
    for u, vals in sorted(hits.items()):
        if len(vals) < 2:
            continue
        candidates = []
        for k, w, z in vals:
            for r in (k, k - 2):
                B = minors_at(r, rev)
                V = layers(B, n, w)
                if sum(bool(h) for h in V) != 1:
                    continue
                i, H0 = next((j, h) for j, h in enumerate(V) if h)
                lo = red(H0)
                if not lo(u) and lo.derivative()(u):
                    break
            else:
                raise AssertionError((u, vals, k))
            higher = layers(B, n, w, 1)
            num = sum(int(red(h)(u)) * z**j for j, h in enumerate(higher))
            denom = int(lo.derivative()(u)) * z**i
            candidates.append((-num * pow(denom, -1, p)) % p)
            common = H0 if len(candidates) == 1 else common.gcd(H0)
        assert not red(common)(u) and red(common).derivative()(u)
        print("    u", u, "next residues", candidates)
        assert len(set(candidates)) == len(candidates)


def doubles():
    for rev, B in enumerate(((q[0] // g) * rows[1][1], (rows[1][-1] // g) * q[-1])):
        assert B.degree() == 613
        C = B.gcd(B(X - 1))
        roots = sorted((int(2 * a), m) for a, m in C.roots())
        assert sum(m for k, m in roots) == C.degree()
        print("  double endpoint", rev, "(2s, multiplicity)", roots)
        centers = []
        open_tests = set()
        for k, m in roots:
            t = k * pow(2, -1, p) % p
            assert g(t) and g(t - 1)
            centers.append(k)
            open_tests.update(open_case(k, rev))
        print("  open ranges", sorted(open_tests))
        for n in (1, 2):
            charts(centers, rev, n)


def infinity():
    # The base field and its quadratic extension contain all possibilities
    # for the residue roots of the quadratic and for the displacement ratio.
    E = fq_default_ctx(p, 2, "a")
    S = fq_default_poly_ctx(E)
    V = S.gen()
    roots = S(list(map(int, symbol))).roots()
    norm = [a for a, _ in (V ** (p + 1) - 1).roots()]
    rational = [E(i) for i in range(1, p)]
    union = rational + [u for u in norm if u**p != u]
    assert len(norm) == p + 1 and len(union) == 2 * (p - 1)

    def terms(a, m):
        return [
            sum(
                E(comb(i, m - j) * int(q[i][603 - j])) * a ** (i - m + j)
                for i in range(m - j, 28)
            )
            for j in range(m + 1)
        ]

    def at(b, u):
        return S([x * u ** (len(b) - 1 - j) for j, x in enumerate(b)])

    def simple(H, m):
        assert not H[0].is_zero() and H.degree() == m
        assert H.gcd(H.derivative()).degree() == 0

    for a, m in roots:
        simple(S(terms(a, m)), m)
    # Exact proportionality after matching the two roots of 4z^2-z-1.
    g0 = 4 * T**2 - T - 1
    h = A.derivative().derivative() // 2
    assert not (ZZ([s[602] for s in Q]).derivative() + 3 * T * h) % g0
    assert not (4 * ZZ([s[601] for s in Q]) - 3 * T * T * h) % g0
    total, worst = Counter(), []
    pairs = 0
    for (a, m), (b, n) in combinations_with_replacement(roots, 2):
        if a == b and a**p == a:
            family, choices = "repeat", union
        elif a**p == a and b**p == b:
            family, choices = "split", rational
        elif a**p == b:
            family, choices = "conjugate", norm
        else:
            continue
        pairs += 1
        ca, cb = terms(a, m), terms(b, n)
        H = S(ca)

        def initial(u):
            J = at(cb, u)
            if a != b:
                return H * J
            # Polynomial divided difference, including u=1.
            d = S([ca[j] * sum((u**k for k in range(m - j)), E(0)) for j in range(m + 1)])
            return H * J + a * V**2 * (H * d.derivative() - d * H.derivative())

        L, rem = divmod(initial(E(0)), V**n)
        assert rem.is_zero()
        simple(L, m)
        for u in choices:
            L = initial(u)
            assert not L[0].is_zero() and L.degree() == m + n
            d = L.gcd(L.derivative()).degree()
            total[family, d] += 1
            if d < 2:
                continue
            assert d == m == n == 2 and a != b and u == b / a
            assert (4 * a * a - a - 1).is_zero() and (4 * b * b - b - 1).is_zero()
            J, H3, J3 = at(cb, u), S(terms(a, 3)), at(terms(b, 3), u)
            assert H.gcd(J).degree() == 2
            rr = H.roots()
            assert len(rr) == 2
            values = []
            for r, _ in rr:
                dt = 2 * a * r**2 / (b - a) - H3(r) / H.derivative()(r)
                du = u / r * (dt + J3(r) / J.derivative()(r) - 2 * b * r**2 / (a - b))
                values.append(du)
            assert values[0] != values[1]
            worst.append(family)
    print("  symbol roots over quadratic extension", len(roots), "pairs", pairs)
    print("  directions by gcd degree", sorted(total.items()))
    print("  separated by cubic terms", sorted(worst))
    assert pairs == (26 if p == 293 else 16)


def local_lift():
    # Independently differentiate the raw adjacent pair in the quotient
    # by K and then by D. Use Horner recurrences for the partials in z.
    assert p == 173
    b, c = 157, 49
    k = X**2 + b * X + c
    D = X**2 + 154 * X + 29
    assert k == (X - 27) * (X - 162) and not D.roots()
    assert k.gcd(symbol) == D.gcd(g * g(X - 1)) == 1
    jac = []
    for i in (0, 1):

        def partials(row):
            a, v, ab, vb, ac, vc = [0 * X] * 6
            for e in row[::-1]:
                a, v, ab, vb, ac, vc = (
                    e - c * v,
                    a - b * v,
                    -c * vb,
                    ab - b * vb - v,
                    -c * vc - v,
                    ac - b * vc,
                )
            return (a, v), (ab, vb), (ac, vc)

        r, r1, r2 = partials(rows[i][i:])
        s, s1, s2 = partials(rows[i + 1][i:])
        d0, err = divmod(det(r, s), D)
        assert not err
        v = [
            (det(r1, s) + det(r, s1)) % D,
            (det(r2, s) + det(r, s2)) % D,
            (-d0 * X) % D,
            (-d0) % D,
        ]
        jac.extend([int(a[j]) for a in v] for j in (0, 1))
        if i == 1:
            assert (r[0] + 162 * r[1]) % D == 69 * X + 58
    print("  lift Jacobian", jac, "det", int(nmod_mat(jac, p).det()))
    assert int(nmod_mat(jac, p).det()) == 14


if __name__ == "__main__":
    read(sys.argv[1])
    for prime in (293, 173):
        setup(prime)
        endpoints()
        doubles()
        infinity()
        interior()
        if prime == 173:
            local_lift()
