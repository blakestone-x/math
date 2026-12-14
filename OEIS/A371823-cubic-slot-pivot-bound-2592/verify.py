"""Finite diagnostics for the cubic pivot estimate; assertions required."""
from collections import defaultdict
from itertools import combinations, permutations
from math import isqrt

if not __debug__:
    raise SystemExit("Use assertions (run without -O).")


def fibers():
    hosts = pairs = through = slots = transfer = 0
    met = empty = 0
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
                # Record exact matching maps and the true largest coordinate
                # displacement for a scaled version of K and H.
                radius = 0
                matching = {}
                for b, d in combinations(group, 2):
                    pairs += 1
                    A = [u for u in range(m) if b >> u & 1]
                    B = [u for u in range(m) if d >> u & 1]
                    matching[b, d] = dict(zip(A, B))
                    matching[d, b] = dict(zip(B, A))
                    for u, v in zip(A, B):
                        radius = max(radius, abs(u-v), abs(p[u]-p[v]))
                        assert X[b][1][p[u]+1] == X[d][1][p[v]+1]
                        for o, i, j in ((0, u, v), (1, p[u], p[v])):
                            left = abs(X[b][o][i+1]-X[d][o][i+1])
                            right = abs(X[d][o][j+1]-X[d][o][i+1])
                            assert left == right <= D
                            through += 1
                assert radius >= 1
                capacity = (D+4*radius+1)**2
                for u in range(m):
                    assert sum(len(lst) for z, lst in centers.items()
                               if max(abs(z-u), abs(p[z]-p[u])) <= 2*radius
                               ) <= capacity
                for z, lst in centers.items():
                    K = {u for u in range(m)
                         if max(abs(z-u), abs(p[z]-p[u])) <= radius}
                    H = {u for u in range(m)
                         if max(abs(z-u), abs(p[z]-p[u])) <= 2*radius}
                    hits = [(b, w) for b in group for w in K if b >> w & 1]
                    if hits:
                        met += 1
                        for b, w in hits:
                            for d in lst:
                                u = w if b == d else matching[b, d][w]
                                assert u in H
                                assert X[b][0][w+1] == X[d][0][u+1]
                                assert X[b][1][p[w]+1] == X[d][1][p[u]+1]
                    else:
                        empty += 1
                        assert all(all(not (b >> w & 1) for w in K)
                                   for b in group)
    assert met and empty
    print(f"Neighborhood models: {met} centers met; {empty} centers empty")
    print(f"Fibers: {hosts} hosts; {pairs} equal-type pairs; {through} "
          f"matched counts; {slots} pivot slots; {transfer} transfer windows")


def lists():
    # Small models: real sites, synthetic positive weights and rational
    # radii T_z = weight^2 / q^2. Check all subfamilies at every gap.
    count = mixed = overlap = clipped = 0
    for m in range(2, 7):
        for p in permutations(range(m)):
            for d in (1, 2):
                K = [{u for u in range(m)
                      if max(abs(z-u), abs(p[z]-p[u])) <= d}
                     for z in range(m)]
                weight = [1+((2*z+p[z]) % m) for z in range(m)]
                for q in (1, 2, 4):
                    E = {z for z in range(m) if len(K[z]) < 2*q}
                    layers = defaultdict(list)
                    for z in sorted(E):
                        if len(K[z]) < q:
                            continue
                        N = weight[z]
                        gaps = [i for i in range(m+1)
                                if 4*abs(i-z-1)*q*q <= N*N]
                        if N*N <= m*q*q:
                            assert 4*len(gaps)*q*q >= N*N
                            clipped += int(N*N > 4*min(z+1, m-z-1)*q*q)
                        for i in gaps:
                            layers[i].append(z)
                    for i, active in layers.items():
                        for bits in range(1, 1 << len(active)):
                            Z = [z for j, z in enumerate(active) if bits >> j & 1]
                            ref = max(Z, key=weight.__getitem__)
                            F = {u for u in E
                                 if abs(u-ref)*q*q <= weight[ref]**2}
                            assert set(Z) <= F
                            union = set().union(*(K[z] for z in Z))
                            weighted = sum(len(K[z])*weight[z] for z in Z)
                            terms = [sum(weight[z] for z in Z if u in K[z])
                                     for u in union]
                            assert q*sum(weight[z] for z in Z) <= weighted
                            assert weighted == sum(terms) <= len(union)*max(terms)
                            count += 1
                            mixed += int(len({weight[z] for z in Z}) > 1)
                            overlap += int(len(union) < sum(len(K[z]) for z in Z))
    assert min(count, mixed, overlap, clipped) > 0
    print(f"List models: {count} subfamilies; {mixed} mixed-radius; "
          f"{overlap} overlapping; {clipped} clipped centers")


def scales():
    A = 1 << 18
    assert 1152*144*34**2 < (1 << 28)
    assert 4*512**2*128*34**2 < (1 << 38)
    assert 3+(1 << 23)+(1 << 28)+(1 << 39) < (1 << 40)
    tested = near = far = 0
    for e in range(1, 301):
        m = 1 << e
        L = 128*(e+1)
        limit = min(m, isqrt(4*L*m))
        assert 51*(m+1)**8*m**100 <= 1 << (2*L)
        assert 2*L**2+40*L+3 <= 3*L**2
        assert 16*A*L**2+16*(40*L+1) <= (1 << 23)*L**2
        for D in sorted({limit, 2*A*L**2, L**3}):
            if not (0 < D <= limit):
                continue
            for N in sorted({A*L**2*D+1, D*D, (D+1)**2}):
                if not (A*L**2*D < N <= (D+1)**2):
                    continue
                assert 4*D > A*L**2 and D > L
                assert N > 144*L*D*16*L and N > 2*576*L*D
                q = 1
                while q <= min(m, 16*L):
                    num, den = N*N, (512*q*D)**2*L
                    assert 1024*L*den < num <= m*den
                    assert num*128**2*L <= D*D*den
                    # Cross-multiply the cancellation in the per-gap charge.
                    assert 4*N**3*den == 4*512**2*L*q*q*N*D*D*num
                    for x in (1, m//2, m):
                        floor = num//(4*den)
                        total = min(x, floor)+min(m-x, floor)+1
                        assert 4*total*den >= num
                    near += int(num < D*den)
                    far += int(num > D*den)
                    tested += 1
                    q *= 2
    assert near and far
    print(f"Scale arithmetic: {tested} tests; {near} T<D; "
          f"{tested-near-far} T=D; {far} T>D")


if __name__ == "__main__":
    fibers()
    lists()
    scales()
