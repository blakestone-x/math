"""Regenerate the eight-term derangement formula and certify its reduction.
Use the parent directory of this package, or pass the directory containing the
checkpoint-10 check.py and automata.txt as the first argument.
"""

import sys
from exact import *

prev = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else folder.parent
sys.path.insert(0, str(prev))
from check import L, R, C, PLAIN, BEFORE, AFTER, dfas, tables_text, minimize, reachable

all_dfas = dfas()
assert tables_text(all_dfas) == (prev / "automata.txt").read_text()
dfa = all_dfas[1]


def restricted(m, a, sel):
    def step(state, x):
        q, k = state
        if x >= 5 and (k == len(sel) or sel[k] != x - 5):
            return None
        j = m[q][x % 5]
        return (j, k + (x >= 5)) if j >= 0 else None

    return minimize(
        *reachable((0, 0), range(8), step, lambda q: a[q[0]] and q[1] == len(sel))
    )


def transfer(sel, base):
    sel = tuple(sel)
    m, a = restricted(*dfa, sel)
    n = len(m)
    lev = {0: 0}
    rows = []
    for i, r in enumerate(m):
        k = lev[i]
        b = {n: F(a[i])} if a[i] else {}
        for h, j in enumerate(r):
            if j < 0:
                continue
            inc = int(h >= 5)
            assert lev.setdefault(j, k + inc) == k + inc
            w = z
            for l, c in enumerate(sel):
                if inc and l == k:
                    continue
                e = (AFTER if l < k else BEFORE)[c][h % 5]
                if e:
                    w *= base[c] ** e
            b[j] = b.get(j, 0) + w
        rows.append(b)
    work = set(range(1, n))
    while work:
        i = min(
            work,
            key=lambda i: (
                (len(rows[i]) - int(i in rows[i]))
                * (sum(i in row for row in rows) - int(i in rows[i]))
            ),
        )
        work.remove(i)
        r = rows[i]
        d = 1 - r.pop(i, 0)
        r = {j: v / d for j, v in r.items()}
        rows[i] = {}
        for f in rows:
            if i in f:
                c = f.pop(i)
                for j, w in r.items():
                    f[j] = f.get(j, 0) + c * w
    r = rows[0]
    out = r[n] / (1 - r.get(0, 0))
    return out


assign = {
    "E": ((), {}),
    "L": ((L,), {L: x}),
    "R": ((R,), {R: x}),
    "C": ((C,), {C: x}),
    "RC": ((R, C), {R: u, C: x / u}),
    "CL": ((C, L), {C: u, L: x / u}),
    "RL": ((R, L), {R: u, L: x / u}),
    "RCL": ((R, C, L), {R: u, C: v / u, L: x / v}),
}


# At z=0 each listed factor becomes a nonzero monomial. After removal
# of these factors the denominator has no more poles inside the circle.
def factors(poly, name, k):
    active = False
    totals = [0, 0, 0]
    for line in (folder / "poles.txt").read_text().splitlines():
        if line in ("RL", "RC", "CL", "RCL", "RCLa", "G"):
            active = name == line
        elif active:
            h = fmpz_mpoly(line, ctx)
            c = h.subs({0: 0})
            assert c and len(c) == 1 and c.degrees()[k] > 0
            i = 0
            while not poly % h:
                poly = poly // h
                i += 1
            assert i > 0
            if name != "G":
                assert i == 1
            totals[0] += 1
            totals[1] += i * c.degrees()[k]
            totals[2] += int(c.degrees()[k] < h.degrees()[k])
            yield h, i
    c = poly.subs({0: 0})
    assert c and len(c) == 1 and c.degrees()[k] == 0
    print(name, "pole factors, small roots with multiplicity, mixed factors", *totals)


def at(terms, h, k):
    vals = coeffs(h, k)
    if len(vals) == 2:
        b, a = vals
        n = terms[-1]
        d = one
        for c in terms[-2::-1]:
            d *= a
            n = c * d - b * n
        return [F(n, d)]
    if len(vals) == 3:
        c, b, a = vals
        m, n = terms[-1], one * 0
        d = one
        for e in terms[-2::-1]:
            d *= a
            m, n = e * d - c * n, m * a - b * n
        return F(m, d), F(n, d)
    raise Exception(h)


def res(f, h, k, cs):
    a = at(cs, h, k)
    if len(a) == 1:
        (b,) = at(coeffs(f.d.derivative(k), k), h, k)
        return (a[0] / b,)
    # h = At^2 + Bt + C; t0=(-B+sqrt(D))/(2A), with sqrt(D)(0)=B(0)
    c, b, A = coeffs(h, k)
    r, s = at(coeffs(f.d.derivative(k), k), h, k)
    j, l = a
    # divide j+lt by r+st
    d = r * r * A - r * s * b + s * s * c
    u = (j * (r * A - s * b) + l * s * c) / d
    v = (l * r - j * s) * A / d
    assert len(b.subs({0: 0})) == 1
    sign = (b.subs({0: 0}).leading_coefficient() > 0) * 2 - 1
    D = b * b - 4 * c * A
    return u - v * F(b, 2 * A), v * F(sign * D, 2 * A), D


def ct(f, name, k=2):
    f = f / ctx.gen(k)
    cs = coeffs(f.n, k)
    out = F(0)
    roots = {}
    for h, i in factors(f.d, name, k):
        if not h.degrees()[k]:
            continue
        c = h.subs({0: 0})
        assert c and len(c) == 1, (c, h)
        if c.degrees()[k] == 0:
            continue
        assert i == 1, h

        val = res(f, h, k, cs)
        out += val[0]
        if len(val) > 1:
            assert c.degrees()[k] == 1
            assert str(val[2]) not in roots
            roots[str(val[2])] = val[1]
    return out, roots


def recip(f):
    d = max(f.n.degrees()[1], f.d.degrees()[1])
    return F(
        *(
            ctx.from_dict({(i, d - j, 0, 0): v for (i, j, a, b), v in g.terms()})
            for g in [f.n, f.d]
        )
    )


def trace(f, h):
    # sum all residues of f at roots of h
    co = proper(F(f.n, f.d // h), h)
    return co[-1] / coeffs(h, 1)[-1]


def deg(a):
    return a.degrees()[1]


def rational(g):
    f = g / x
    pure = F(0)
    roots = {}
    cubic = []
    for h, i in factors(f.d, "G", 1):
        d = deg(h)
        if not d:
            continue
        h0 = h.subs({0: 0})
        assert h0 and len(h0) == 1
        if not deg(h0):
            continue
        if deg(h0) == d:
            pure += trace(f, h**i)
        elif d == 2:
            assert i == 1
            v, w, disc = res(f, h, 1, coeffs(f.n, 1))
            pure += v
            roots[str(disc)] = roots.get(str(disc), F(0)) + w
        else:
            assert i == 1 and d == 3
            cubic.append(h)
    # residues for reciprocal pair
    h, k = sorted(cubic, key=lambda g: deg(g.subs({0: 0})))
    assert h == recip(F(k)).n and h == cubic_h
    assert not (recip(g) - g)
    pure -= trace(f, h)
    B = proper(F(f.n, f.d.derivative(1)), h)
    return pure, roots, [2 * v for v in B], h


def pull(g):
    # Replace the w variable in g by (x+1)^2/x.
    y = (x + 1) ** 2 / x

    def sub(a):
        return sum(y**i * c for i, c in enumerate(coeffs(a, 1)))

    return sub(g.n) / sub(g.d)


def verify():
    print("Block, numerator terms, denominator terms")
    raw = {}
    for name, case in assign.items():
        g = raw[name] = transfer(*case)
        print(name, len(g.n), len(g.d))
    for name in ["RC", "CL", "RCL"]:
        raw[name], b = ct(raw[name], name)
        assert not b
    a0, b0 = ct(raw["RL"], "RL")
    a1, b1 = ct(raw["RCL"], "RCLa", 3)
    f = raw["E"] - raw["L"] - raw["R"] - raw["C"] + raw["RC"] + raw["CL"] + a0 - a1
    g = (f + recip(f)) / 2
    Q = (Z**2 * (X + 1) - Z - 1) ** 2 - 4 * Z
    Qrev = (Z**2 * (X + 1) - (Z + 1) * X) ** 2 - 4 * Z * X**2
    Q4 = (Z**2 * (X + 1) ** 2 - (Z + 1) * X) ** 2 - 4 * Z * X**2
    assert set(b0) == set(b1) == set(map(str, (Q, Qrev, Q4)))
    h0, h1, h2 = (b0[str(j)] - b1[str(j)] for j in (Q, Qrev, Q4))
    assert not (h0 - recip(h1) * x)
    assert not (h2 - x * pull(H))
    print("Two reciprocal conics and the elliptic numerator H verified")
    q, d, b, h = rational(g)
    r = h0 * 2 / x
    assert Q.subs({1: 0}) == discs[1]
    d[str(discs[1])] += F(r.n.subs({1: 0}), (r.d // X).subs({1: 0}))
    K = Z**2 * X**2 + Z**2 * X - Z * X**2 - 2 * Z * X - Z + X
    rem = r.d // (X * K)
    assert rem * X * K == r.d and rem.subs({0: 0}).is_constant() and rem.subs({0: 0})
    c, j, delta = res(r, K, 1, coeffs(r.n, 1))
    assert delta == discs[2]
    m = z * (z + 1) / 2
    n = (z - 2) / (2 * z - 2)
    # At the small K root, 2 A x + B = sqrt(delta).
    sq = m + n * F(K.derivative(1))
    assert not (sq**2 - Q).n % K
    a = m * m - n * n * delta
    q += (c * m - j * n) / a
    d[str(delta)] += (j * m - c * n * delta) / a
    A, B, C0, L0 = map(F, coeffs(h, 1))
    t0 = -C0 / L0
    t1 = t0 * t0 - 2 * B / L0
    adj = b[0] + (t0 * b[1] + t1 * b[2]) / 3
    q += adj
    b[0] -= adj
    q0, d0, b0 = load_data()
    assert not q - q0 and set(d) == set(map(str, discs))
    assert all(not d[str(j)] - a for j, a in zip(discs, d0))
    assert all(not u - v for u, v in zip(b, b0))
    print("Rational, four radical and three cubic-field coefficients verified")


if __name__ == "__main__":
    verify()
