"""Finite diagnostics for leaves.md and bounded-doubling.md, sections 2 and 5.

Run python3 check_allocations.py (Python 3.10+, no packages). Enumerate specified
Gaussian norm circles, write v = short + g * long, and compute valuations by
division in Z[i]. The long coefficients g and i*g have the same local offsets.
The tests cover the adaptive rule, both normalization signs, and the tensor
witness and determinant argument. Products and divisibility replace logarithms.
The selected exponents generate entire norm circles for each listed pattern.
For every leaf we enumerate all two-colorings of its tensor witnesses and
check each admissible threshold tie-breaking and each certifying minor.
The final counts require examples of all three activity types and nontrivial
simultaneous spreads after sifting. This does not prove asymptotic bounds.
"""
from collections import Counter
from itertools import combinations, product
from math import prod

if not __debug__:
    raise SystemExit("Assertions must be enabled")

stats = Counter()
primes = ((2, 1), (3, 2), (4, 1))  # norms 5, 13, 17


def mul(z, w):
    a, b = z
    c, d = w
    return a*c-b*d, a*d+b*c


def conj(z):
    return z[0], -z[1]


def norm(z):
    return z[0]**2 + z[1]**2


def gaussian(powers):
    z = (1, 0)
    for p, pair in zip(primes, powers):
        for q, k in zip((p, conj(p)), pair):
            for _ in range(k):
                z = mul(z, q)
    return z


def valuation(z, p):
    assert z != (0, 0)
    k, n = 0, norm(p)
    while True:
        a, b = mul(z, conj(p))
        if a % n or b % n:
            return k
        z, k = (a // n, b // n), k+1


def basis(rows):
    # Fraction-free elimination. Return original row indices.
    pivots, chosen = [], []
    for i, row in enumerate(rows):
        v = list(row)
        for j, w in pivots:
            v = [a*w[j]-b*v[j] for a, b in zip(v, w)]
        if any(v):
            pivots.append((next(j for j, a in enumerate(v) if a), v))
            chosen.append(i)
    return chosen


def rank(rows):
    return len(basis(rows))


def determinant(rows):
    if len(rows) == 1:
        return rows[0][0]
    return sum((-1)**j * a * determinant([v[:j]+v[j+1:] for v in rows[1:]])
               for j, a in enumerate(rows[0]))


def minors(rows, k):
    for block in combinations(rows, k):
        for cols in combinations(range(3), k):
            d = determinant([[v[j] for j in cols] for v in block])
            if d:
                yield abs(d)


def leaves(records):
    # Here k is at most 3. In a two-subspace cover one part contains
    # at least k-1 vectors from any fixed basis, hence equals their span.
    pts = sorted({u for u, _ in records})
    frame = [pts[i] for i in basis(pts)]
    k = len(frame)
    assert 1 <= k <= 3
    if k > 1:
        for h in combinations(frame, k-1):
            other = {u for u in pts if rank((*h, u)) == k}
            if rank(other) < k:
                stats["splits"] += 1
                for bit in (False, True):
                    yield from leaves([w for w in records if (w[0] in other) == bit])
                return
    yield records


def check_leaf(records, sifted):
    stats["leaves"] += 1
    k = rank(u for u, _ in records)
    tensors = [[a*b for a in u for b in u] for u, _ in records]
    W = [records[i] for i in basis(tensors)]
    assert len(W) <= k*(k+1)//2
    M = prod(minors([u for u, _ in W], k))
    assert M > 0
    for bits in product((0, 1), repeat=len(W)):
        stats["witness_colorings"] += 1
        assert any(rank(u for (u, _), c in zip(W, bits) if c == j) == k for j in (0, 1))

    spread_product = positive_product = 1
    varying = 0
    for i, prime in enumerate(primes):
        p = norm(prime)
        a = [val[i] for _, val in records]
        assert len({sum(pair) for pair in a}) == 1
        m = [min(row) for row in zip(*a)]
        s = sum(a[0]) - sum(m)
        if not s:
            continue
        varying += 1
        if sifted:
            assert all(max(pair) <= 0 for pair in a)
        spread_product *= p**s
        positive_product *= p**sum(max(x, 0) for _, val in W for x in val[i])
        t = (s+1)//2
        # Enumerate every tie-breaking and every spanning-side minor.
        choices = [[j for j in (0, 1) if val[i][j] >= m[j]+t] for _, val in W]
        assert all(choices)
        for colors in product(*choices):
            certified = False
            for j in (0, 1):
                rows = [u for (u, _), c in zip(W, colors) if c == j]
                h = m[j]+t
                for D in minors(rows, k):
                    certified = True
                    assert M % D == 0
                    assert D % (p**max(0, t-max(0, h))) == 0
                    charge = sum(max(0, val[i][j]) for _, val in W)
                    assert p**s <= D**2 * p**(2*charge)
                    assert (D**2 * p**(2*charge)) % (p**s) == 0
                    stats["charged_minors"] += 1
                    if t > max(0, h):
                        stats["determinant_needed"] += 1
                    if h > 0:
                        stats["positive_threshold"] += 1
            assert certified
    # Here there is only one pair above each p and no ramification.
    assert (M*positive_product)**2 % spread_product == 0
    if sifted:
        assert positive_product == 1
        if varying >= 2:
            stats['sifted_joint_spreads'] += 1


def run(exponents, offsets):
    g = gaussian(offsets)
    records, adaptive = [], []
    for allocation in product(*(range(k+1) for k in exponents)):
        z = gaussian([(a, k-a) for a, k in zip(allocation, exponents)])
        for _ in range(4):
            z = mul(z, (0, 1))
            assert norm(z) == prod(norm(p)**k for p, k in zip(primes, exponents))
            long = tuple(x // norm(g) for x in mul(z, conj(g)))
            short = tuple(x-y for x, y in zip(z, mul(g, long)))
            vals, passed = [], True
            for p in primes:
                pair, active = [], []
                for q in (p, conj(p)):
                    b = valuation(g, q)
                    v = valuation(z, q)-b
                    tr = 0 if not norm(short) else min(0, valuation(short, q)-b)
                    assert tr == min(0, v)
                    pair.append(v)
                    active.append(tr == 0)
                vals.append(tuple(pair))
                stats["active_" + str(sum(active))] += 1
                test = 0 if active[0] else 1 if active[1] else None
                ok = test is None or pair[test] == 0
                if pair[0] < 0 < pair[1]:
                    assert not ok  # A fixed first-side exclusion would miss this.
                    stats["adaptive_essential"] += 1
                if ok and sum(pair) >= 0:
                    assert all(active) and pair[0] == 0
                if ok and sum(pair) < 0:
                    assert max(pair) <= 0
                passed &= ok
            w = ((1, *short), tuple(vals))
            records.append(w)
            if passed:
                adaptive.append(w)
    stats["circles_with_offsets"] += 1
    stats["candidates"] += len(records)
    stats["survivors"] += len(adaptive)
    for sifted, group in ((False, records), (True, adaptive)):
        assert group
        parts = list(leaves(group))
        assert 1 <= len(parts) <= 4
        assert Counter(w for part in parts for w in part) == Counter(group)
        for part in parts:
            check_leaf(part, sifted)


if __name__ == "__main__":
    patterns = [
        ((0, 0), (0, 0), (0, 0)),
        ((1, 0), (0, 0), (0, 0)),
        ((1, 1), (0, 0), (0, 0)),
        ((2, 1), (1, 1), (0, 0)),
        ((1, 3), (1, 2), (2, 1)),
        ((3, 3), (2, 2), (1, 1)),
    ]
    for exponents in ((1, 0, 0), (2, 0, 0), (2, 1, 0), (3, 2, 1), (4, 2, 2)):
        for offsets in patterns:
            run(exponents, offsets)
    assert all(stats[key] for key in ("active_0", "active_1", "active_2",
               "adaptive_essential", "determinant_needed", "positive_threshold", "splits", "sifted_joint_spreads"))
    for key, value in sorted(stats.items()):
        print(key, value)
    print("PASS")
