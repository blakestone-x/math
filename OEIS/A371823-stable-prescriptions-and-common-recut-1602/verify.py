"""Finite consistency checks for stable prescriptions and the recut implication.

No large-scale inequality is inferred from enumeration. Python 3.9+ stdlib.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from random import Random

cnt = Counter()


def pattern(word):
    rank = {x: i + 1 for i, x in enumerate(sorted(word))}
    return tuple(rank[x] for x in word)


def patterns(p):
    return [pattern([x for i, x in enumerate(p) if mask >> i & 1])
            for mask in range(1 << len(p))]


def check_word(p, big=False):
    m = len(p)
    typ = patterns(p)
    occ = defaultdict(list)
    pref = []
    for mask, a in enumerate(typ):
        occ[a].append(mask)
        w = [0]
        for i in range(m):
            w.append(w[-1] + (mask >> i & 1))
        pref.append(w)

    # Old extensions by erasure, compared with literal insertions.
    S = {a: set() for a in occ}
    for a in occ:
        if a:
            r = a.index(len(a))
            S[a[:r] + a[r + 1:]].add(r)
    assert sum(map(len, S.values())) == len(occ) - 1
    R = {a: [{pref[M][g] for M in sets} for g in range(m + 1)]
         for a, sets in occ.items()}
    E = {a: [len(r - S[a]) for r in R[a]] for a in occ}
    for g in range(m + 1):
        q = p[:g] + (m + 1,) + p[g:]
        assert len(set(patterns(q))) == len(occ) + sum(e[g] for e in E.values())
        cnt["insertion comparisons"] += 1

    for a, sets in occ.items():
        # Finite incidence inequality behind (7). One occurrence per rank
        # at anchor v. Use measured maximal rank visits and rank deviations.
        if len(sets) < 2:
            continue
        for v in sorted({0, m // 2, m}):
            chosen = {pref[M][v]: M for M in sets}
            for I in [range(m + 1), range(1, m // 2 + 1),
                      range(m // 2, m + 1)]:
                if not I:
                    continue
                total = sum(E[a][h] for h in I)
                visits = {M: max(Counter(pref[M][h] for h in I).values())
                          for M in chosen.values()}
                twice_error = max(abs(2 * (pref[M][h] - r) - (h - v))
                                  for r, M in chosen.items() for h in I)
                assert (twice_error + 1) * total >= sum(
                    len(I) - b * len(S[a]) for b in visits.values())
                cnt["incidence inequalities"] += 1
                x, y = chosen[min(chosen)], chosen[max(chosen)]
                if all(pref[x][h] != pref[y][h] for h in I):
                    assert total >= 2*len(I) - (visits[x] + visits[y])*len(S[a])
                    cnt["separated comparisons"] += 1

    # Every pair on a support of size <=4 gives the indicated rank choices
    # on every exterior mask, regardless of any other collisions.
    for i, j in combinations(range(m), 2):
        if j - i + abs(p[j] - p[i]) > 4:
            continue
        lo, hi = sorted([p[i], p[j]])
        support = sum(1 << h for h, x in enumerate(p)
                      if i <= h <= j or lo <= x <= hi)
        for X in range(1 << m):
            if X & support:
                continue
            left, right = X | (1 << i), X | (1 << j)
            a = typ[left]
            assert a == typ[right] and all(
                pref[left][g] == pref[right][g] + 1 and len(R[a][g]) >= 2
                for g in range(i + 1, j + 1))
            cnt["support switches"] += 1

    # Toggle each bit both ways. Check exact reconstruction and the
    # larger-to-smaller rank comparison underlying (10), without picking
    # privileged pattern representatives.
    for v, z in enumerate(p):
        below = sum(1 << i for i, x in enumerate(p) if x < z)
        bit = 1 << v
        for forced in (0, 1):
            seen = defaultdict(dict)
            for X, old in enumerate(typ):
                Y = X | bit if forced else X & ~bit
                a = typ[Y]
                r, s = pref[Y][v], pref_value(Y & below)
                if bool(X & bit) == bool(forced):
                    recovered = a
                elif forced:
                    assert a[r] == s + 1
                    recovered = pattern(a[:r] + a[r + 1:])
                else:
                    b = tuple(x + (x > s) for x in a)
                    recovered = b[:r] + (s + 1,) + b[r:]
                assert old == recovered and r in R[a][v]
                seen[a][s] = Y
                cnt["two-rank reconstructions"] += 1
            for a, vals in seen.items():
                l = len(vals)
                if l < 2:
                    continue
                Y0, Y1 = vals[min(vals)], vals[max(vals)]
                selected = sorted([x for i, x in enumerate(p)
                                   if x < z and Y1 >> i & 1], reverse=True)
                # Use the shortest actual band for a stronger direct test.
                band_lo = selected[l-2]
                fixed = {h for i, x in enumerate(p) if band_lo <= x < z
                         for h in (i, i+1)}
                changed = {h for h in fixed if pref[Y0][h] != pref[Y1][h]}
                assert 2*len(changed) >= l-1
                for x in selected[:l-1]:
                    i = p.index(x)
                    assert changed.intersection((i, i+1))
                assert all(len(R[a][h]) > 1 for h in changed)
                cnt["value-rank witnesses"] += 1
                cnt["largest value-rank count"] = max(
                    cnt["largest value-rank count"], l)
    cnt["additional hosts" if big else "exhaustive hosts"] += 1


def pref_value(bits):
    return bin(bits).count("1")


def deletion_test(p, k):
    # For any newest-label cutoff satisfying the recut hypothesis, the
    # stated injectivity must hold. Test the smallest such cutoff; every
    # larger one only refines the grouping by recent deletion choices.
    n = len(p)
    old = min([n] + [max(p[i], p[j])-1 for i, j in combinations(range(n), 2)
                    if j-i + abs(p[i]-p[j]) <= 2*k])
    seen = set()
    for removed in combinations(p, k):
        a = pattern([x for x in p if x not in removed])
        key = (a, tuple(x for x in removed if x > old))
        assert key not in seen
        seen.add(key)
        cnt["deletion records"] += 1
    cnt["deletion tests"] += 1


def old_arcs(p, M, old):
    # Keys are the surviving endpoints, values are the directed arc edges.
    n = len(p)
    return {(x, p[(i+d) % n]):
            {(p[(i+r) % n], p[(i+r+1) % n]) for r in range(d)}
            for i, x in enumerate(p) if x <= old
            for d in range(1, M) if p[(i+d) % n] <= old
            and d + abs(x-p[(i+d) % n]) <= M}


def pull_forward(p):
    n = len(p)
    M = 3
    old = old_arcs(p, M, n)
    for i in range(n):
        q = p[:i] + (n+1,) + p[i:]
        split = p[i-1], p[i]
        arcs = old_arcs(q, M, n)
        assert arcs.keys() <= old.keys()
        for key, edges in arcs.items():
            parent = old[key]
            descendants = (parent - {split}) | (
                {(p[i-1], n+1), (n+1, p[i])} if split in parent else set())
            assert descendants == edges
            cnt["tracked arcs"] += 1
        if len(arcs) >= 2:
            common = set.intersection(*(old[key] for key in arcs))
            new = set.intersection(*arcs.values())
            if common:
                assert new
                cnt["nontrivial common cuts"] += 1


if __name__ == "__main__":
    assert __debug__
    for n in range(1, 7):
        for p in permutations(range(1, n+1)):
            check_word(p)
    rng = Random(371823)
    for n in (9, 12, 14):
        p = tuple(range(1, n+1))
        for word in (p, p[::-1], p[::2]+p[1::2], tuple(rng.sample(p, n))):
            check_word(word, big=True)
    for p in permutations(range(1, 8)):
        for k in (1, 2, 3):
            deletion_test(p, k)
        pull_forward(p)
    for key in sorted(cnt):
        print(f"{key}: {cnt[key]}")
