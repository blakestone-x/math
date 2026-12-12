"""Finite checks; the asymptotic argument is analytic, not an extrapolation."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, combinations
from random import Random


def pattern(word):
    pos = {x: j+1 for j, x in enumerate(sorted(word))}
    return tuple(pos[x] for x in word)


def language(p):
    return {pattern([p[i] for i in range(len(p)) if mask >> i & 1])
            for mask in range(1 << len(p))}


counts = Counter()


def check(p):
    m = len(p)
    occ = defaultdict(list)
    for mask in range(1 << m):
        a = pattern([p[i] for i in range(m) if mask >> i & 1])
        occ[a].append(tuple((mask % (1 << g)).bit_count() for g in range(m+1)))
    D = len(occ)
    S = defaultdict(set)
    for a in occ:
        if a:
            j = a.index(len(a))
            S[a[:j]+a[j+1:]].add(j)
    assert sum(len(S[a]) for a in occ) == D-1
    R = {a: [{v[g] for v in vv} for g in range(m+1)] for a, vv in occ.items()}
    E = {a: [len(r-S[a]) for r in RR] for a, RR in R.items()}
    amb = [sum(len(R[a][g]) > 1 for a in occ) for g in range(m+1)]
    for g in range(m+1):
        child = p[:g] + (m+1,) + p[g:]
        dc = len(language(child))
        assert dc == D + sum(E[a][g] for a in occ)
        dist = min(abs(i-g) + (i >= g) + m+1-p[i] for i in range(m))
        if dist <= m+1:
            assert dc <= D + (1 << m) - (1 << (m+1-dist))
        counts["children"] += 1
    for i, j in combinations(range(m), 2):
        s = sum(i <= h <= j or min(p[i], p[j]) <= p[h] <= max(p[i], p[j])
                for h in range(m))
        assert s <= j-i+abs(p[i]-p[j])
        for g in range(i+1, j+1):
            assert D <= (1 << m) - (1 << (m+1-s)) + amb[g]
            counts["support gaps"] += 1

    # Direct local version of (4), using measured separation and rank dwell.
    for a, vv in occ.items():
        if not S[a] or len(vv) < 2:
            continue
        for x, y in combinations(vv, 2):
            for L in range(2, min(m+1, 4)+1):
                for j in range(m+2-L):
                    I = range(j, j+L)
                    if not any(abs(x[h]-y[h]) >= L and
                               (x[h] in S[a] or y[h] in S[a]) for h in I):
                        continue
                    bx = max(Counter(x[h] for h in I).values())
                    by = max(Counter(y[h] for h in I).values())
                    assert all(x[h] != y[h] for h in I)
                    assert sum(E[a][h] for h in I) >= 2*L-(bx+by)*len(S[a])
                    counts["local intervals"] += 1
    counts["words"] += 1


def history(p, x, start, R):
    # Restriction to labels <= z gives the circle at z's birth, up to cut.
    n = len(p)
    T = n-start+1
    zpos = {z: i for i,z in enumerate(p)}
    sides = {1: [], -1: []}
    for z in range(start+1, n+1):
        old = [q for q in p if q <= z]
        for direction in (1, -1):
            dist = direction * (old.index(z)-old.index(x)) % z
            if dist <= R:
                coord = direction * (zpos[z]-zpos[x]) % n
                assert 0 < coord <= R+T
                sides[direction].append((coord, z))
                break
    pairs, total, lost = 0, 0, 0
    Z = 0
    for seq in sides.values():
        Z += len(seq)
        chains = [[] for _ in range(R)]
        lengths = []
        for j, (coord,z) in enumerate(seq):
            length = 1 + max([lengths[k] for k in range(j) if seq[k][0] < coord] or [0])
            lengths.append(length)
            assert length <= R
            chain = chains[length-1]
            assert not chain or chain[-1][0] > coord
            chain.append((coord,z))
        for chain in chains:
            skipped = 0
            for (r,z), (u,w) in zip(chain[::2], chain[1::2]):
                assert r > u and z < w
                total += r-u+w-z
                if abs(zpos[w]-zpos[z]) == r-u:
                    pairs += 1
                else:
                    skipped += 1
            assert skipped <= 1
            lost += skipped
    assert lost <= 2*R and pairs >= F(Z,2)-3*R and total <= 2*R*(2*T+R)
    counts["chains paired"] += pairs
    counts["histories"] += 1


def descendant(p, start, M):
    n = len(p)
    old = [q for q in p if q <= start]
    # Track every old short arc containing the old cut which is still short.
    for x in old:
        for y in old:
            if old.index(x) <= old.index(y):
                continue
            j, k = p.index(x), p.index(y)
            if (k-j) % n + abs(x-y) <= M:
                assert j > k
                counts["inherited arcs"] += 1


for n in range(1, 7):
    for p in permutations(range(1, n+1)):
        check(p)
        for start in range(1, n):
            descendant(p, start, 4)
            for x in range(1, start+1):
                for R in range(1, 4):
                    history(p, x, start, R)

rng = Random(371823)
for n in (100, 180):
    for r in (1, 3, 7):
        for _ in range(20):
            p = [1]
            for z in range(2, n+1):
                j = rng.choice([-1, 1]) * rng.randint(1, min(r, z-1))
                p.insert(j if j > 0 else z+j, z)
            cut = rng.randrange(len(p))
            history(p[cut:]+p[:cut], 1, 1, r)
assert counts["local intervals"] and counts["inherited arcs"]
assert counts["words"] == 873
for key, value in sorted(counts.items()):
    print(f"PASS {key}: {value}")
