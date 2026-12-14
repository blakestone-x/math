"""Finite diagnostics for the unweighted sparse comparison estimate; assertions required."""
from collections import defaultdict
from itertools import combinations, permutations, product
from math import comb

if not __debug__:
    raise SystemExit("Use assertions (run without -O).")


def fibers():
    hosts = pairs = through = slots = transfer = 0
    near = anchored = 0
    for m in range(2, 7):
        for p in permutations(range(m)):
            hosts += 1
            orders = (list(range(m)), sorted(range(m), key=p.__getitem__))
            groups = defaultdict(list)
            kind = {}
            X = {}
            for b in range(1 << m):
                sel = [v for u, v in enumerate(p) if b >> u & 1]
                a = tuple(sum(w < v for w in sel) for v in sel)
                groups[a].append(b)
                kind[b] = a
                X[b] = []
                for order in orders:
                    counts = [0]
                    for u in order:
                        counts.append(counts[-1]+(b >> u & 1))
                    X[b].append(counts)
            for group in groups.values():
                if len(group) < 2:
                    continue
                R = [[{X[b][o][i] for b in group} for i in range(m+1)]
                     for o in range(2)]
                D = max(max(A)-min(A) for order in R for A in order)
                costs = [sum(len(A)-1 for A in order) for order in R]
                seen = set()
                centers = defaultdict(list)
                for b in group:
                    for z in orders[0]:
                        if b >> z & 1 or len(groups[kind[b | 1 << z]]) != 1:
                            continue
                        rec = X[b][0][z+1], X[b][1][p[z]+1]
                        assert rec not in seen
                        seen.add(rec)
                        centers[z].append(b)
                        if len(R[0][z+1]) == len(R[1][p[z]+1]) == 1:
                            assert len(R[0][z]) > 1 and len(R[1][p[z]]) > 1
                slots += len(seen)
                assert len(seen) <= (2*(D+1)+1)*min(costs)+2*max(costs)
                # Last-label transfer at L=1, for windows satisfying
                # the full-list coverage condition in that orientation.
                for o in range(2):
                    excess = [len(R[o][i])+len(R[o][i+1])-2 for i in range(m)]
                    for g in range(m+1):
                        J = orders[1-o][max(0, g-5):g]
                        if len(J) == 5 and any(not any(b >> u & 1 for u in J)
                                                for b in group):
                            continue
                        paid = sum(excess[orders[o].index(u)] for u in J)
                        assert len(R[1-o][g])-1 <= 2*paid
                        transfer += 1
                matching = {}
                for b, d in combinations(group, 2):
                    pairs += 1
                    A = [u for u in range(m) if b >> u & 1]
                    B = [u for u in range(m) if d >> u & 1]
                    matching[b, d] = dict(zip(A, B))
                    matching[d, b] = dict(zip(B, A))
                    for u, v in zip(A, B):
                        assert X[b][1][p[u]+1] == X[d][1][p[v]+1]
                        for o, i, j in ((0, u, v), (1, p[u], p[v])):
                            left = abs(X[b][o][i+1]-X[d][o][i+1])
                            right = abs(X[d][o][j+1]-X[d][o][i+1])
                            assert left == right <= D
                            through += 1
                # Individual site families, actual pivots. Scaled J=1.
                near_slots = defaultdict(set)
                for z, lst in centers.items():
                    for b in lst:
                        slot = X[b][0][z+1], X[b][1][p[z]+1]
                        for u in range(m):
                            if b >> u & 1 and max(abs(z-u), abs(p[z]-p[u])) <= 1:
                                near += 1
                                for o, i in ((0, u), (1, p[u])):
                                    assert abs(slot[o]-X[b][o][i+1]) <= 1
                                near_slots[u].add(slot)
                    for c in group:
                        # Exact least matching radius for this comparison mask.
                        maps = {b: (matching[b, c] if b != c else
                                    {u: u for u in range(m) if b >> u & 1})
                                for b in lst}
                        h = max(max(abs(u-v), abs(p[u]-p[v]))
                                for M in maps.values() for u, v in M.items())
                        for u in range(m):
                            K = {v for v in range(m)
                                 if max(abs(u-v), abs(p[u]-p[v])) <= h}
                            ranks = {X[b][0][u+1] for b in lst if b >> u & 1}
                            assert ranks <= {X[c][0][v+1] for v in K if c >> v & 1}
                            anchored += 1
                assert all(len(slots_u) <= 9*len(R[0][u+1])
                           for u, slots_u in near_slots.items())
    print(f"Real pivots: {near} near incidences; {anchored} comparison tests")
    print(f"Fibers: {hosts} hosts; {pairs} equal-type pairs; {through} "
          f"matched counts; {slots} pivot slots; {transfer} transfer windows")



def pack(S, d):
    P = []
    for x in S:
        if not P or x >= P[-1]+d:
            P.append(x)
    return P


def packing():
    # Model: start with at least 4b ranks; stop below 2b instead of
    # 4096b and 256b. Use sixteenth units to perturb the ranks.
    sets = trials = delayed = 0
    for bits in range(1 << 14):
        S = [i for i in range(14) if bits >> i & 1]
        if len(S) < 4:
            continue
        sets += 1
        for b in range(1, len(S)//4+1):
            d = 1 << ((len(S)//(4*b)).bit_length()-1)
            start = d
            while True:
                P = pack(S, d)
                drop = len(P)-len(pack(S, 2*d))
                assert len(P) >= 2*b
                if drop*d*d >= b*start*start:
                    break
                d *= 2
            delayed += int(d > start)
            short = [i for i in range(len(P)-1) if P[i+1]-P[i] < 2*d]
            assert len(short) >= drop
            short_set = set(short)
            left = [v for i, v in enumerate(P) if i not in short_set]
            assert len(pack(left, 2*d)) == len(left)
            for sign in (-1, 1):
                Q = [16*x+(-1)**i*sign*d for i, x in enumerate(P)]
                assert all(8*d <= Q[i+1]-Q[i] <= 48*d for i in short)
                # Add intermediate points. Long gaps are not charged.
                V = sorted(set(Q) | {(Q[i+1]+Q[i])//2 for i in short})
                mass = sum(v-u for u, v in zip(V, V[1:]) if v-u <= 64*d)
                assert mass >= 8*d*drop
                trials += 1
    assert delayed
    print(f"Packing models: {sets} rank sets; {trials} perturbations; "
          f"{delayed} delayed scale choices")


def boxes(p):
    n = len(p)
    return [[{v for v in range(n)
              if max(abs(u-v), abs(p[u]-p[v])) <= h}
             for u in range(n)] for h in range(n)]


def census():
    # Scaled eligibility census with variable h, both orders covered by
    # transposition as all permutations of a given length are included.
    cases = varied = 0
    for n in range(2, 7):
        for p in permutations(range(n)):
            K = boxes(p)
            for b in (2, 4):
                E = [{u for u in range(n) if len(row[u]) <= b} for row in K]
                for d in (1, 2, 3):
                    for cap in (2, 3):
                        eligible = {u: [h for h in range(n)
                                        if u in E[h] and
                                        sum(abs(v-u) <= d for v in E[h]) < cap]
                                    for u in range(n)}
                        for i in range(n):
                            Z = [u for u in range(i, min(i+d+1, n))
                                 if eligible[u]]
                            if not Z:
                                continue
                            assert len(Z) < cap
                            radii = [max(eligible[u]) for u in Z]
                            assert set(Z) <= E[min(radii)]
                            varied += int(len(set(radii)) > 1)
                            cases += 1
    # Variable widths cannot all be charged by the narrow census alone.
    p = (0, 1, 3, 2)
    K = boxes(p)
    E = [{u for u in range(4) if len(row[u]) <= 3} for row in K]
    for z, (h, width) in enumerate(zip((2, 1, 2, 2), (4, 1, 4, 16))):
        assert 4*abs(z-1) <= width and z in E[h]
        assert sum(abs(u-z) <= width for u in E[h]) < 4
    assert varied
    print(f"Census models: {cases} windows; {varied} mixed-radius choices")


def cover(K, h):
    kept = []
    union = set()
    for z in sorted(range(len(h)), key=h.__getitem__, reverse=True):
        if z not in union:
            kept.append(K[h[z]][z])
            union.update(kept[-1])
    assert all(z in union for z in range(len(h)))
    assert sum(map(len, kept)) <= 4*len(union)
    overlap = max(sum(u in A for A in kept) for u in union)
    assert overlap <= 4
    return overlap


def covering():
    cases = most = 0
    for n in range(2, 6):
        for p in permutations(range(n)):
            K = boxes(p)
            for h in product(range(n), repeat=n):
                most = max(most, cover(K, h))
                cases += 1
    # Four quadrants with a common covered point (5,5).
    p = list(range(10))
    p[2], p[3], p[5], p[8], p[9] = 2, 8, 5, 3, 9
    h = [0]*10
    h[2], h[3], h[8], h[9] = 3, 3, 3, 4
    assert cover(boxes(p), h) == 4
    print(f"Cover models: {cases} radius vectors, maximum load {most}; "
          "extra four-quadrant load 4")


def arithmetic():
    # Exact binomial check of the weaker 2^(-n/8) one-sided estimate.
    for n in range(1, 401):
        count = sum(comb(n, j) for j in range(n//4+1))
        assert count**8 <= 1 << (7*n)
    for e in range(1, 501):
        m = 1 << e
        L = 128*(1+e)
        assert 3*(m+1)**8*m**100 <= 1 << (2*L)
        assert (1 << 22)*L**5 <= L**10
        assert (1 << 30)*L**2 > 8192*4097*4096*L
        assert (1 << 29)*L**2 > 4096*L
        assert 2*((1 << 24)*L**3) <= ((1 << 14)*L**2-2)*((1 << 12)*L)
        assert 2*(1 << 18)*L**4 < L**10
        # 4096/64 - 10 = 54, summable ratio.
        assert 4096//64-10 == 54 and L**54 > 2
    print("Tail arithmetic: 400 binomial checks; 500 scale checks")


if __name__ == "__main__":
    fibers()
    packing()
    census()
    covering()
    arithmetic()
