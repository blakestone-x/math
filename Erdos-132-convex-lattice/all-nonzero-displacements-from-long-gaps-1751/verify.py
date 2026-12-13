"""Exact diagnostics for transferring fixed displacement bounds; Python 3.9+."""
from collections import Counter, defaultdict
from itertools import permutations, product

statistics = Counter()


def vec(p, q):
    return p[0] - q[0], p[1] - q[1]


def sq(p):
    return p[0]**2 + p[1]**2


def check(P, g):
    m = len(P)
    assert g >= 1 and m == len(set(P)) > 0
    rank = {x: i for i, x in enumerate(sorted({sq(vec(p,q)) for p in P for q in P}))}
    D = len(rank)
    R = [[rank[sq(vec(p,q))] for q in P] for p in P]
    for j in range(g,m-g):
        for i in range(j-g+1):
            for k in range(j+g,m):
                assert R[i][k] >= max(R[i][j], R[j][k])
                statistics['ordered triples'] += 1
    all_pairs = Counter()
    long_pairs = Counter()
    short = defaultdict(list)
    for i,j in permutations(range(m),2):
        d = vec(P[j], P[i])
        all_pairs[d] += 1
        if abs(i-j) >= g:
            long_pairs[d] += 1
        else:
            short[d].append((i,j))
    H = max([1] + list(long_pairs.values()))
    for d, r0 in all_pairs.items():
        assert max(0,r0-H-8*g)**2*m <= 28**2*D**2*g*H
        statistics['nonzero vectors'] += 1
    for d, pairs in short.items():
        r = len(pairs)
        assert r + long_pairs[d] == all_pairs[d]
        assert r == len(set(i for i,j in pairs))
        if len(set(i < j for i,j in pairs)) > 1:
            statistics['vectors with both order directions'] += 1
        frequencies = Counter()
        lifts = defaultdict(set)
        total = narrow = used = 0
        for k in range(m):
            groups = defaultdict(list)
            for i,j in pairs:
                if abs(k-i) < 2*g:
                    continue
                assert abs(k-j) >= g and (i < k) == (j < k)
                a,b = rec = R[i][k], R[j][k]
                groups[i < k, i % (3*g)].append((abs(i-k),min(a,b),max(a,b)))
                frequencies[rec] += 1
                lifts[rec].add(vec(P[i],P[k]))
                total += abs(a-b)
                used += 1
                narrow += (r*abs(a-b) <= 24*g*D)
            for group in groups.values():
                group.sort()
                assert sum(b-a for _,a,b in group) < D
                for (_,a,b),(_,c,e) in zip(group, group[1:]):
                    assert b <= c
                    statistics['adjacent interval comparisons'] += 1
        assert total <= 6*g*D*m
        assert all(z <= 2*H for z in frequencies.values())
        assert all(len(x)<=2 for x in lifts.values())
        statistics['two-vector lifts'] += sum(len(x)==2 for x in lifts.values())
        statistics['ordered test records'] += used
        if m >= 8*g:
            assert 2*used >= r*m and 4*narrow >= r*m
            assert narrow*r <= 2*H*D*(48*g*D+r)
            assert r*r*m <= 8*H*D*r + 384*g*H*D*D
            statistics['quadratic checks'] += 1
    statistics['pools'] += 1


def main():
    assert __debug__
    check([(0,0)],1)
    # Fixed-size clouds, translated along an arc and internally permuted.
    clouds = [[(0,0),(0,1)], list(product(range(2),repeat=2)),
              [(0,0),(0,1),(0,-1),(1,0),(-1,0)],
              list(product(range(3),range(2)))]
    for cloud in clouds:
        s = len(cloud)
        for profile in (0,1,2):
            for height in (0,1):
                P = []
                for i in range(20):
                    j = i % s
                    block = cloud[j:]+cloud[:j] if profile==2 else cloud
                    if profile and i%2:
                        block = block[::-1]
                    P += [(1000*i+x, height*i*i+y) for x,y in block]
                check(P, 2*s)
    # Vacuous and small-gap extremes, and every internal order of four sites.
    for g in (1,2,3,20):
        check([(i,0) for i in range(41)],g)
    for q in permutations(list(product(range(2), repeat=2))):
        check([(100*i+x,y) for i in range(4) for x,y in q],4)
    for key, count in sorted(statistics.items()):
        print(key, count)
    assert statistics['two-vector lifts'] and statistics['vectors with both order directions']


if __name__ == '__main__':
    main()
