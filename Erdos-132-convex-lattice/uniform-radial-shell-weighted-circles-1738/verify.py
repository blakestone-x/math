"""Exact orientation-pruning and opposite-circle diagnostics."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product


def ledger():
    a, gamma, eps = F(4501, 10000), F(123, 250), F(1, 50000)
    for z, lo, hi in [(F(1, 20), gamma, F(57, 100)),
                      (F(21, 100), F(57, 100), F(3, 4))]:
        assert 0 < z < F(1, 4) and 0 < z < lo < hi
        assert a < lo and a < 1
        H = (a-z)/2        # power bound for eta
        D = a-z-1          # power bound for eta/r
        early = [2*a-z-1, H+a-1, D+a, hi+D]
        assert max(early) < 0
        circles, ellipses = [], []
        for rho in (lo, hi):
            K = 1-rho
            # Worst powers via eta <= n^H and eta/r <= n^D.
            # Both can be saturated at r exponent H-D.
            r = H-D
            assert 0 < r < 1 and 2*r+K < 3
            W, R = 2*r+K, rho+H
            f = H-2*r-1
            C = [3*f+2+2*W+R, 11*f+33*eps+6+9*W+2*R, f+1+R, f+W]
            assert C == [3*(a-z)-1-rho, 33*eps+17*(a-z)/2-7*rho,
                         rho+2*(a-z)-2, H-rho]
            circles.extend(C)
            M, V = 1+z, 1+(a+z)/2
            G = M+K
            assert G < 2
            e = [(2*V+2*G+rho)/3-(M+1),
                 V/2+7*G/8+rho/8+2*eps-(M+1), V+rho-(M+1), G-(M+1)]
            assert e == [(a-rho)/3,(2+2*a+z-6*rho)/8+2*eps,
                         rho-1+(a-z)/2,-rho]
            ellipses.extend(e)
        assert max(circles) < 0 and max(ellipses) < 0
        print("part exponent", z, "maxima: pruning/equal centers", max(early),
              "circle tests", max(circles), "ellipse tests", max(ellipses))


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def mul(x, y):
    return x[0]*y[0]-x[1]*y[1], x[1]*y[0]+x[0]*y[1]


def norm(x):
    return x[0]**2+x[1]**2


def conj(x):
    return x[0], -x[1]


def radial():
    # Four shells; eight rational directions including both signs.
    # Each index has an actual preimage of zero in P.  The calculation
    # tests finite counts, not the asymptotic hypotheses on this example.
    dirs = [(1,0), (-1,0), (0,1), (0,-1)]
    dirs += [(F(3*x, 5), F(4*y, 5)) for x, y in product([-1, 1], repeat=2)]
    v = (F(3, 7), F(-2, 3))
    radii = (1,2,3,4)
    P = sorted({add(v, mul(u, (t, 0))) for u in dirs for t in radii})
    idx = {p:j for j,p in enumerate(P)}
    m = len(P)
    frames, per_U = [], defaultdict(list)
    for j, u in enumerate(dirs):
        for w in (-4,-3,-2,-1,1,2,3,4)[:8-j%4]:
            per_U[u].append(len(frames))
            frames.append((u, (w,0)))
    r = len(frames)

    def image(i, p):
        u, w = frames[i]
        return add(mul(u, sub(p, v)), w)

    def back(i, x):
        u, w = frames[i]
        return add(v, mul(conj(u), sub(x, w)))

    D = []
    for i, (u,w) in enumerate(frames):
        assert norm(u) == 1 and image(i, v) == w
        assert back(i, (0,0)) in idx
        D.append({image(i,p) for j,p in enumerate(P) if (i+2*j)%7})
    Uall = set.union(*D)
    full = sum(map(len, D))
    assert len(frames) == len(set(frames)) and len(per_U) == 8
    # Check the two separate off-diagonal charges after normalizing
    # by N_U. Test all thresholds and every nonempty orientation subset.
    examples = 0
    opposite = Counter()
    for gap in [2,4,8,14,30]:
        long_cap = max(Counter(sub(p,t) for p in P for t in P
                               if abs(idx[p]-idx[t]) >= gap).values())
        short_count = sum(0 < abs(idx[p]-idx[t]) < gap for p in P for t in P)
        one = []
        for u, J in per_U.items():
            N = len(J)
            M = sum(len(D[i]) for i in J)
            near, far = Counter(), 0
            for i, j in product(J, repeat=2):
                if i == j:
                    continue
                for x in D[i] & D[j]:
                    p,t = back(i,x), back(j,x)
                    assert mul(u,sub(p,t)) == sub(frames[j][1],frames[i][1])
                    assert p != t
                    if abs(idx[p]-idx[t]) < gap:
                        near[p,t] += 1
                    else:
                        far += 1
            assert max(near.values(), default=0) <= N
            assert far <= N*(N-1)*long_cap
            assert M**2 <= len(Uall)*(M+sum(near.values())+far)
            for pair,count in near.items():
                opposite[gap,pair] += F(count,N)
            one.append((N, F(M*M,N), F(sum(near.values()),N), F(far,N)))
        for mask in range(1,1<<len(one)):
            terms = [row for i,row in enumerate(one) if mask>>i&1]
            rr, left, ss, ll = [sum(col) for col in zip(*terms)]
            assert ss <= 2*short_count and ll <= long_cap*rr
            assert left <= len(Uall)*(m*len(terms)+2*short_count+long_cap*rr)
            examples += 1
    assert 1 < max(opposite.values()) <= 2
    print("orientation counts", [len(ls) for ls in per_U.values()],
          "subset/gap tests", examples, "max two-sign charge", max(opposite.values()))

    # Heterogeneous orientation pruning and full opposite-circle weights.
    labels = [w for u,w in frames]
    equal = distinct = pairs = 0
    checks = 0
    peak = 0
    for cap in [5,6,7,8]:
        J = [i for i,(u,w) in enumerate(frames) if len(per_U[u]) <= cap]
        cweight = Counter()
        wmax = max(Counter(labels[i] for i in J).values())
        same = diff = 0
        for i,j in product(J, repeat=2):
            common = D[i]&D[j]
            if labels[i] == labels[j]:
                same += len(common)
                continue
            diff += len(common)
            b = back(i,labels[j])
            assert b != v
            for x in common:
                p = back(i,x)
                radius = norm(sub(p,b))
                assert radius == norm(sub(x,labels[j])) and radius in [t*t for t in radii]
                checks += 1
            for t in radii:
                cweight[b,t*t] += 1
            pairs += 1
        assert same <= len(J)*wmax*m
        assert (same+diff)*len(Uall) >= sum(len(D[i]) for i in J)**2
        assert max(cweight.values()) <= 2*cap*wmax
        pulled = sum(c*sum(norm(sub(p,b)) == t2 for p in P)
                     for (b,t2), c in cweight.items())
        assert diff <= pulled
        peak = max(peak, max(cweight.values()))
        equal += same
        distinct += diff
    assert full and equal and distinct and peak > 1
    print("retained-index tests: equal-center overlaps", equal,
          "unequal-center pairs", pairs, "pulled-back overlaps", checks,
          "peak weight", peak)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    ledger()
    radial()
