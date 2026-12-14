#!/usr/bin/env python3
"""Exact arithmetic and labeled incidence diagnostics for 2667.

The geometry in theorem.md supplies the contact tests. This script verifies
the budgets under those tests and the exact modular control data only.
"""
from fractions import Fraction as Q
from itertools import combinations, product

# Rational margins in the common open inequalities.
Dcap = Q(231, 200)
assert Dcap**2 > Q(4, 3)
assert 35 + 10 * Dcap - 34 * Dcap**2 > 0
assert (Dcap + 1) * (1 - 2 * Dcap / 3) > Q(49, 100)
assert 2 * (Dcap + 1) / 3 < 3 - Dcap
assert 2 * (Dcap - 1) < (Dcap + 1) / 3
assert Q(1, 4) / Q(7, 9) < Q(3, 5)**2
assert (Q(49, 125) + Q(2, 9) / Q(49, 125)) / 2 < Q(3, 5)
assert 4 * Q(49, 125) * Q(4, 5)**2 > 1
assert (5 * Dcap - 1)**2 < 27
assert (1 + Q(2, 9))**2 < 3
assert Q(2, 3) < Q(139, 200) < Q(7, 9)
assert Q(22, 7) / 42 < Q(3, 40)
assert 3 - Q(9, 2) * Q(3, 40)**2 > Q(29, 10)
assert Q(29, 10)**2 > 7

# Bits A,B denote the two opposite shores of each bare-edge jump.
rows = {}
role_checks = 0
for g, h in product(range(4), repeat=2):
    jg, jh = g.bit_count(), h.bit_count()
    fg, fh = 2 - jg, 2 - jh
    # A_j,B_j are actual junction labels only if selected in that jump.
    chosen = {(jump, shore)
              for jump, mask in enumerate((g, h))
              for shore in range(2) if (mask >> shore) & 1}
    # The two potential cross contacts are sides rather than diagonals in
    # boundary order (A_g,A_h,B_g,B_h), even though their names use g/h.
    cycle = ((0, 0), (1, 0), (0, 1), (1, 1))
    cross_pairs = ({(0, 0), (1, 1)}, {(1, 0), (0, 1)})
    assert len(set.union(*cross_pairs)) == 4
    for pair in cross_pairs:
        i, j = sorted(cycle.index(x) for x in pair)
        assert j - i in (1, 3)
    cross_cost = min(1, sum(pair <= chosen for pair in cross_pairs))
    within_cost = int(g == 3) + int(h == 3)
    # A bare nominal extreme can be absent, a distinct site, or coincide
    # with the extreme toward the other jump, independently at A and B.
    missing = [((jump, shore) not in chosen)
               for jump in range(2) for shore in range(2)]
    for actual in product((None, 0, 1), repeat=4):
        nominees = {(s % 2, v) for s, v in enumerate(actual)
                    if missing[s] and v is not None}
        assert len(nominees) <= fg + fh
        if not chosen:
            assert max(sum(s == u for s, _ in nominees) for u in (0, 1)) <= 2
        role_checks += 1
    # The geometric one-matched plus one cross reading at an empty
    # jump, one missing center at one selected side, zero at two.
    path_cost = fg + fh
    bare_cost = 2 if (g, h) == (0, 0) else fg + fh
    cost = path_cost + bare_cost + within_cost + cross_cost
    ceiling = 3 + fg + fh
    assert cost <= ceiling
    key = tuple(sorted((jg, jh)))
    old = rows.setdefault(key, [path_cost, bare_cost, 0, 0, ceiling])
    assert old[0] == path_cost and old[1] == bare_cost and old[4] == ceiling
    old[2] = max(old[2], within_cost + cross_cost)
    old[3] = max(old[3], cost)
assert list(sorted(rows.values())) == sorted([
    [4, 2, 0, 6, 7], [3, 3, 0, 6, 6], [2, 2, 1, 5, 5],
    [2, 2, 1, 5, 5], [1, 1, 2, 4, 4], [0, 0, 3, 3, 3],
])
print(f"bare board: 16 masks, {role_checks} nominee patterns")
for key, row in sorted(rows.items()):
    print(*key, *row)

ledger_checks = 0
for k in range(3, 10):
    for a3, f, b, extra, singles, js in product(
        range(k), range(2 * k + 1), range(5), range(5), range(4), range(4)
    ):
        t = 3 * (k-1) + 2 + extra
        if b > t-k+1:
            continue
        j = 2*k-f
        n = t+singles+j+js
        unit = t-k+1-b+singles+2*j+2*js
        r_ret = unit-n-js
        assert r_ret == k+1-f-b
        for L, Z in ((0, 0), (min(1, singles//2), js)):
            total = (t+singles+b-(2*k-a3)-L) + (k+f+1) + (js-Z)
            assert total == n-2*r_ret-(k-a3+b)+3-L-Z
            if r_ret >= 1:
                assert total <= n
            ledger_checks += 1
print(f"retained integer identities: {ledger_checks}")

def pair(a, b):
    return tuple(sorted((a, b)))

def minor(a, n):
    return min(a % n, -a % n)

frames = variants = radial_checks = 0
for T in range(9, 82, 2):
    N = T+12
    q = T+7
    assert N % 2 and N >= 21
    m = (N-1)//2
    runs = [list(range(T)), [T+1, T+2], [T+4, T+5, T+6],
            [T+8, T+9, T+10]]
    active = set().union(*map(set, runs))
    missing = {T, T+3, T+7, T+11}
    assert active.isdisjoint(missing) and active | missing == set(range(N))
    expected_D = {pair(a, b) for run in runs for a, b in zip(run, run[1:])}
    expected_unit = {pair(a, a+3) for a in range(T-3)}
    for x in missing:
        expected_unit.add(pair((x-2) % N, (x+1) % N))
        expected_unit.add(pair((x-1) % N, (x+2) % N))
    actual = {length: set() for length in (m, m-1)}
    for a, b in combinations(sorted(active), 2):
        dist = minor(m*(a-b), N)
        if dist in actual:
            actual[dist].add((a, b))
    assert actual[m] == expected_D and actual[m-1] == expected_unit

    # Bearings are integers in units of pi/N. This determines the
    # farthest active sites for every positive radius on the given ray.
    def farthest(ray):
        distances = {x: minor(2*m*x-ray, 2*N) for x in active}
        far = max(distances.values())
        return far, {x for x, h in distances.items() if h == far}
    rays = {2*m*q % (2*N), (2*m*q+N) % (2*N)}
    assert farthest(2*m*q) == (N-1, {q-1, q+1})
    assert farthest(2*m*q+N) == (N-2, {q-2, q+2})
    radial_checks += 2
    for i in range(2, T-2):
        ray = 2*m*i % (2*N)
        assert ray not in rays
        rays.add(ray)
        assert farthest(ray) == (N-1, {i-1, i+1})
        radial_checks += 1
    for js in range(3, T-3):
        n = len(active)+2+js
        unit = len(expected_unit)+4+2*js
        assert unit-n == js-1 and unit-n-js == -1
        assert n+3-js <= n
        variants += 1
    frames += 1
print(f"regular controls: {frames} frames, {radial_checks} support rays, {variants} seam counts")
print("all diagnostics passed")
