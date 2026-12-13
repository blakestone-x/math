"""Exact finite diagnostics for skew inverse classes and the two-pin estimate."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, combinations
from math import lcm


def add(x, y):
    return (x[0]+y[0], x[1]+y[1])


def neg(x):
    return (-x[0], -x[1])


def sub(x, y):
    return add(x, neg(y))


def mul(x, y):
    return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])


def conj(x):
    return (x[0], -x[1])


def div(x, y):
    q = mul(x, conj(y))
    d = mul(y, conj(y))[0]
    return (F(q[0], d), F(q[1], d))


def det(x, y):
    return x[0]*y[1]-x[1]*y[0]


one = (1, 0)
ii = (0, 1)
zero = (0, 0)


def chart():
    # A strong class at zero, several weaker classes, repeated angles and
    # nonzero inverse coincidences.  All motions are exact.
    raw = [(s, zero) for s in range(-5, 6)]
    raw += [(s, p) for s in [-1, 0, 1] for p in [(-1, -1), (1, 1), (1, -1)]]
    raw += [(s, p) for s in [0, 2] for p in [(2, 1), (-2, 1), (0, 1)]]
    raw += [(13, (3, 2)), (27, (-3, -2))]
    a = len(raw)
    beta = [div((1, t), (1, -t)) for t, _ in raw]
    assert all(mul(b, conj(b)) == one for b in beta)
    frame = [(t, mul((1, -t), p)) for t, p in raw]
    assert len(set(frame)) == a
    grouped = defaultdict(set)
    translations = 0
    for i, j in combinations(range(a), 2):
        if beta[i] == beta[j]:
            translations += 1
            continue
        w = div(sub(raw[j][1], raw[i][1]), sub(beta[i], beta[j]))
        v = add(raw[i][1], mul(beta[i], w))
        # Compare each conjugate formula to the four maps in succession.
        U = mul(conj(beta[i]), beta[j])
        p0 = (1, 2)
        for k, (t, pk) in enumerate(raw):
            vk = add(pk, mul(beta[k], w))
            z = mul(conj(beta[k]), sub(p0, pk))
            z = add(raw[j][1], mul(beta[j], z))
            z = mul(conj(beta[i]), sub(z, raw[i][1]))
            z = add(pk, mul(beta[k], z))
            assert z == add(mul(U, p0), mul(sub(one, U), vk))
        grouped[w].add(v)
    skew = nonsingle = dense = zero_size = large = parallel = 0
    lines = set()
    by_w = {}
    for w, vals in grouped.items():
        point_class = [add(p, mul(b, w)) for (_, p), b in zip(raw, beta)]
        counts = Counter(point_class)
        assert set(vals) == {v for v, c in counts.items() if c > 1}
        by_w[w] = (point_class, counts)
        if w == zero:
            zero_size = max(counts.values())
        large += sum(c*c > 4*a for c in counts.values())
        members = sum(c for c in counts.values() if 2 <= c < 4)
        dense += (members >= 4)
        ls = []
        for v in vals:
            c0, c1 = sub(v, w), neg(mul(ii, add(v, w)))
            assert (c0, c1) not in lines
            assert {j for j, (t, b) in enumerate(frame)
                    if b == add(c0, mul((t, 0), c1))} == {
                        j for j, z in enumerate(point_class) if z == v}
            parallel += sum(k == c1 for _, k in lines)
            lines.add((c0, c1))
            ls.append((c0, c1))
            nonsingle += counts[v]*(counts[v]-1)//2
        for (c, d), (e, f) in combinations(ls, 2):
            # Real scalar triple product (up to sign) of the directions
            # (1,d), (1,f) and the displacement (0,c-e).
            assert det(sub(d, f), sub(c, e)) != 0
            skew += 1
    assert nonsingle + translations == a*(a-1)//2
    assert 2**4 <= a and dense and skew and large and parallel and zero_size**2 > 4*a
    print("frames", a, "nonsingleton classes", len(lines),
          "same-center skew pairs", skew, "dense scale-2 centers", dense,
          "max size at zero", zero_size, "large classes", large)
    return beta, by_w


def survivor_count(beta, by_w):
    pts = list(product(range(-3, 4), repeat=2))
    rank = {p:j for j,p in enumerate(pts)}
    a, m = len(beta), len(pts)
    assert a <= m
    B = 2
    gap = 2*B+2
    long_disp = Counter(sub(x, y) for x in pts for y in pts
                        if abs(rank[x]-rank[y]) >= gap)
    long_cap = max(long_disp.values())
    rows = kept = near = far = repeated = zeros = 0
    for w, (vals, counts) in by_w.items():
        # Each nontranslation small-source motion, including inverses.
        motions = {mul(conj(beta[i]), beta[j])
                   for i, j in product(range(a), repeat=2) if i != j
                   and vals[i] == vals[j] and counts[vals[i]]**2 <= 4*a}
        for U in motions:
            assert U != one
            c = sub(one, U)
            out = defaultdict(lambda: defaultdict(list))
            groups = Counter()
            for v in vals:
                u = 1 << (counts[v].bit_length()-1)
                groups[u] += 1
                offset = mul(c, v)
                # Clear denominators once, then test membership by integers.
                den = lcm(*(z.denominator for z in U+offset))
                h, k, r, s = [int(z*den) for z in U+offset]
                for p in pts:
                    x, y = p
                    xx, yy = h*x-k*y+r, h*y+k*x+s
                    if xx % den or yy % den:
                        continue
                    val = (xx//den, yy//den)
                    if val in rank:
                        out[u][p].append(rank[val])
            for u, g in groups.items():
                rows += 1
                zs = out[u]
                total = sum(map(len, zs.values()))
                lo = hi = 0
                for use in zs.values():
                    assert max(Counter(use).values()) < 2*u
                    repeated += len(use)-len(set(use))
                    for x, y in product(use, repeat=2):
                        if abs(x-y) < gap:
                            lo += 1
                        else:
                            hi += 1
                assert total**2 <= m*(lo+hi)
                assert lo <= (2*gap-1)*(2*u-1)*total
                assert hi <= g*g*long_cap
                assert total <= m*g
                kept += total
                zeros += (total == 0)
                near += lo
                far += hi
    assert rows and kept and near and far and repeated and zeros
    print("target-scale rows", rows, "empty", zeros, "survivors", kept,
          "short", near, "long", far, "repeated outputs", repeated)


def ledger():
    # Spatial equation: substitute N = a^2 / u^4 into uN, and compare
    # the powers of a,u for the two incidence terms using s0 = 2N/u.
    for a, u in [(F(1), F(0)), (F(0), F(1))]:
        N = 2*a-4*u
        assert a/2+3*N/4 == u+N
        assert 2*a/3+2*N/3-u/3 == u+N
    # Holder bound at the dyadic split.
    for a, b in [(F(1), F(0)), (F(0), F(1))]:
        x = (a-b)/4
        assert 2*a+b+x == (5*a/2)*F(2, 3)+(2*(b+x)+2*a-3*x)/3
        assert 2*a+b+x == (9*a+3*b)/4
    for z in [F(0), F(1, 4), F(3, 4), F(1), F(2)]:
        qL = 1+(1+z)/2
        eta = (1+z)/2
        u2 = (1+z)-F(5, 20)
        p1 = -5-F(3, 2)*(1+z)
        u1 = eta+p1/20
        assert qL == (3+z)/2 and eta == (1+z)/2
        assert u2 == z+F(3, 4) > 0 and u1 == (7+17*z)/40 > 0
    print("spatial exponents, dyadic split and five pin substitutions: exact")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    ledger()
    survivor_count(*chart())
