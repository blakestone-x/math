"""Finite diagnostics for the analytic theorem; no external dependencies."""
from fractions import Fraction as F
from itertools import combinations, permutations

if not __debug__:
    raise SystemExit("Run Python without -O; these checks use assertions.")


def levels(m, L):
    # Below 256L all terms are discarded, so k >= 8 suffices.
    return [i * (1 << (k - 3)) for k in range(8, m.bit_length())
            for i in range(8, 16) if 256*L <= i*(1 << (k-3)) <= m]


def small_hosts():
    # Verify the last-label transfer where its local premise holds and
    # the distinct pivot slots, across all masks and sites, unconditionally.
    hosts = masks = fibers = windows = pivots = 0
    L = 1
    for m in range(2, 7):
        for y in permutations(range(m)):
            hosts += 1
            all_bits = range(1 << m)
            order = sorted(range(m), key=y.__getitem__)
            kind = {}
            parts = {}
            for b in all_bits:
                masks += 1
                values = [y[u] for u in range(m) if b >> u & 1]
                a = tuple(sum(v < w for v in values) for w in values)
                kind[b] = a
                parts.setdefault(a, []).append(b)
            for group in parts.values():
                fibers += 1
                X = [{(b % (1 << j)).bit_count() for b in group}
                     for j in range(m+1)]
                Y = [{sum(b >> u & 1 for u in order[:j]) for b in group}
                     for j in range(m+1)]
                excess = [len(X[u])+len(X[u+1])-2 for u in range(m)]
                for j in range(m+1):
                    J = order[max(0, j-4*L-1):j]
                    if len(J) == 4*L+1 and any(
                            all(not (b >> u & 1) for u in J) for b in group):
                        continue
                    assert len(Y[j])-1 <= 2*sum(excess[u] for u in J)
                    windows += 1
                if len(group) < 2:
                    continue
                slots = set()
                for b in group:
                    for u in range(m):
                        bit = 1 << u
                        if b & bit or len(parts[kind[b | bit]]) != 1:
                            continue
                        slot = ((b % bit).bit_count(),
                                sum(b >> v & 1 for v in order[:y[u]]))
                        assert slot not in slots
                        slots.add(slot)
                        if len(X[u+1]) == len(Y[y[u]+1]) == 1:
                            assert len(X[u]) >= 2 and len(Y[y[u]]) >= 2
                        pivots += 1
    print(f"Small hosts: {hosts} permutations, {masks} masks, {fibers} types, "
          f"{windows} transfer windows, {pivots} pivot slots")


def scale_checks():
    assert F(3, 16)**2 > F(3, 2*256)
    assert F(3, 16)**2 > F(11, 4*256)
    points = [0, 1, 255, 256, 257, 511, 512, 513, 729, 1024, 3101, 16701]
    count = 0
    for bits in range(1, 1 << len(points)):
        A = [v for i, v in enumerate(points) if bits >> i & 1]
        diffs = {b-a for a, b in combinations(A, 2)}
        gaps = [b-a for a, b in zip(A, A[1:])]
        total = 0
        for R in levels(max(A), 1):
            if any(R <= 2*d <= 4*R for d in diffs):
                assert 2*sum(d for d in gaps if d <= 2*R) >= R
                total += 1
        assert total <= 64*(len(A)-1)
        count += 1
    print(f"Rank-gap scale charging: {count} nonempty subsets")

    checks = 0
    for L in (1, 2, 3, 7):
        for h in range(9):
            r = 1024*L*(1 << h)
            for step in (1, 3, 17):
                # r equally spaced ranks; retain first half at each bisection.
                ds = [((r >> i)-1)*step for i in range(h+1)]
                Rs = levels(ds[0], L)
                snapped = [max(v for v in Rs if v <= d) for d in ds]
                for d, R in zip(ds, snapped):
                    assert R <= d and 8*d < 9*R
                    assert r*r <= 6*R*R*(4**h)
                assert all(a >= 2*b for a, b in zip(snapped, snapped[1:]))
                checks += 1
    print(f"Threshold snapping and separation: {checks} chains")


def split_check():
    # Synthetic local tests, with sign distances [2,3] and spatially
    # varying thresholds. No assumption that these are active scales.
    n = 7
    cases = peak = 0
    for y in permutations(range(n)):
        H = [1 + (u+2*y[u]) % 4 for u in range(n)]
        need = {s: [min([abs(y[u]-y[u+s*d]) for d in (2, 3)
                         if 0 <= u+s*d < n] + [n])
                    for u in range(n)] for s in (-1, 1)}
        for rho in (1, 2, 3):
            I = [range(max(0, u-rho), min(n, u+rho+1)) for u in range(n)]
            L = 2
            bad = [u for u in range(n)
                   if any(needs[u] > H[u] for needs in need.values())
                   and all(sum(needs[t] > H[u] for t in I[u]) < L
                           for needs in need.values())]
            for j in range(n):
                load = [u for u in bad if j in I[u]]
                peak = max(peak, len(load))
                for side in (True, False):
                    group = [u for u in load if (u <= j) == side]
                    if not group:
                        continue
                    v = min(group, key=H.__getitem__)
                    assert all(u in I[v] and
                               any(needs[u] > H[v] for needs in need.values())
                               for u in group)
                    assert len(group) <= 2*(L-1)
                assert len(load) <= 4*(L-1)
                cases += 1
    print(f"Minimum-threshold split: {cases} local tests, peak load {peak}")


def witnesses():
    # Host is increasing except for site z moved to value 1.
    # Both masks omit z. Test their geometry, not the entire type fiber.
    L, R = 2, 512
    mid = R*R
    m = 2*mid
    z = mid+1
    rho = R*R//(1024*L)
    site_interval = range(z-rho, z+rho+1)

    def P(s, j):
        return (R*j+s*min(j, m-j))//(2*R)

    def y(u):
        return 1 if u == z else u + int(u < z)

    def B(s, v):
        # Through-count in value order. Site z is never selected.
        return P(s, v-1 if v <= z else v)

    masks = {}
    for s in (-1, 1):
        assert P(s, z) == P(s, z-1)
        M = [j for j in range(1, m+1) if P(s, j) > P(s, j-1)]
        assert len(M) == mid and z not in M
        assert all(y(a) < y(b) for a, b in zip(M, M[1:]))
        masks[s] = M
    assert P(1, z)-P(-1, z) == R
    assert all(15*R <= 16*(P(1, j)-P(-1, j)) <= 19*R for j in site_interval)
    H = min(m, 4*(L+max(B(1, y(u))-B(-1, y(u)) for u in site_interval)))
    assert H == 4*(L+R)
    matched = 0
    for s in (-1, 1):
        for u in site_interval:
            if P(s, u) == P(s, u-1):
                continue
            v = masks[-s][P(s, u)-1]
            assert 6*R < 4*s*(v-u) < 11*R
            assert abs(y(v)-y(u)) <= H
            assert B(s, y(u)) == B(-s, y(v))
            matched += 1
        missing = [u for u in site_interval
                   if not any(abs(y(u+s*d)-y(u)) <= H
                              for d in range(3*R//2, 11*R//4+1))]
        assert missing == [z]
    print(f"Two increasing witnesses: m={m}, R={R}, H={H}, "
          f"{matched} directed matches; sole missing center {z} in both signs")

    # Separate identity host. Many rank paths with sparse representatives
    # sampled from the consecutive central ranks of this chosen family.
    def rank(t, j):
        return (mid*j + 2*t*min(j, m-j))//(2*mid)

    offsets = list(range(-R//2, R//2+1))
    chosen = offsets[::16*L+1]
    assert all(rank(t, mid) == mid//2+t for t in offsets)
    last = range(mid-16*L+1, mid+1)
    assert all(sum(rank(t, u)-rank(t, u-1) for u in last) >= 4*L
               for t in chosen)
    total = 0
    for u in last:
        used = [rank(t, u) for t in chosen if rank(t, u) > rank(t, u-1)]
        assert len(used) == len(set(used))
        total += len(used)
    print(f"Vertical representatives: {len(offsets)} rank paths, "
          f"{len(chosen)} separated ranks, {total} incidences")


if __name__ == "__main__":
    small_hosts()
    scale_checks()
    split_check()
    witnesses()
