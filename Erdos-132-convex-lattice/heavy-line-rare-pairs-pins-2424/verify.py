"""Exact diagnostics for the heavy-line, global-gap comparison. No dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product


def exponents():
    for e in (Q(0), Q(1, 16)):
        ell = 2 * e / 3
        kap = e / 3
        mixed = 3 + 2*ell - 2*e
        light = 2 - ell
        off = (1 + mixed) / 2
        rich = max(light, mixed - 1)
        assert max(light, off, rich + kap) == 2 - e/3
        assert 1 - e/3 <= 1 - 2*e/7
    assert Q(1, 8) + Q(7, 8)*Q(1, 8) == Q(15, 64) < Q(1, 4)
    print("exponents and pin-count margin OK")


def ranks():
    # All ordered compositions from two through twelve points. Compare
    # right-step integration against actual integer ranks, counting ties.
    examples = ties = 0
    for n in range(2, 13):
        for mask in range(1 << (n-1)):
            R = [0]+[j for j in range(1, n) if mask >> (j-1) & 1]+[n]
            rows = list(zip(R, R[1:]))
            for k in {Q(1,n), Q(1,4), Q(1,2), Q(n-1,n)}:
                a = (1-k)*n/2
                step = sum((v-u)*max(a-v, 0) for u,v in rows)
                loss = sum((v-u)**2 for u,v in rows)
                assert 2*step >= a*a-loss
                across = same = 0
                for u,v in rows:
                    for w,z in rows:
                        if z-v >= n-a:
                            across += (v-u)*(z-w)
                            ties += z-v == n-a
                    for d in range(1, v-u):
                        if d >= k*n:
                            same += v-u-d
                            ties += d == k*n
                assert across >= step
                assert 2*(same+across) >= a*a - n - 2*k*n*n
                examples += 1
    print("rank and row choices, equality events:", examples, ties)


def pairs(S, threshold, tally):
    P = sorted(S, key=lambda p:(p[1],p[0]))
    n = len(P)
    sizes = Counter(y for x,y in P)
    R = {y:sum(v for z,v in sizes.items() if z <= y) for y in sizes}
    X = {y:{x for x,z in P if z==y} for y in sizes}
    heavy = {y for y,v in sizes.items() if v>=threshold}
    allpairs = Counter()
    M = defaultdict(Counter)
    F = Counter()
    streams = defaultdict(list)
    for i,j in combinations(range(n),2):
        x,a = P[i]
        y,b = P[j]
        g = b-a
        d = (x-y)**2 + g*g
        allpairs[d,g] += 1
        if a in heavy and b in heavy:
            M[d][g] += 1
            streams[d].append((g,a,x,y))
        else:
            F[d] += 1
    mixed = 0
    loss = richloss = other = first = 0
    prim = {}
    for d,c in M.items():
        p = max(c.values())
        g0 = min(g for g in c if c[g]==p)
        prim[d] = (g0,p)
        if sum(v==p for v in c.values())>1:
            tally["ties"] += 1
        h = sum(c.values())
        e = h*h - sum(v*v for v in c.values())
        b = h-p
        assert b*b <= h*b <= e
        mixed += e
        loss += b
        if h+F[d] > n:
            assert n*b <= n*F[d]+2*e
            richloss += b
            if F[d] and b:
                tally["both contamination sources"] += 1
        # Each ordered collision must inject into the shifted-copy test
        # using its own two starting rows, including height zero.
        images = set()
        for (g,a,x,y),(t,b0,u,v) in product(streams[d], repeat=2):
            if g==t:
                continue
            assert x in X[a] and u in X[b0]
            assert y in X[a+g] and v in X[b0+t]
            assert (x-y)**2+g*g == (u-v)**2+t*t
            image = (a,b0,x,u,y,g,v,t)
            assert image not in images
            images.add(image)
        assert len(images)==e
        tally["mixed collisions"] += e
        assert all(cnt<=4 for cnt in Counter(
            p0 for g,a,x,y in streams[d] if g==g0
            for p0 in ((x,a),(y,a+g))).values())
    assert loss*loss <= len(M)*mixed
    assert n*richloss <= n*sum(F.values())+2*mixed
    for i,j in combinations(range(n),2):
        x,a = P[i]
        y,b = P[j]
        g = b-a
        d = (x-y)**2 + g*g
        cap = n-(j-i) if g==0 else 2*(R[a]+n-R[b])
        assert allpairs[d,g] <= cap
        tally["physical pairs"] += 1
    for k in (Q(1,4), Q(1,2)):
        safe = sum(cnt for cnt in allpairs.values() if cnt <= (1-k)*n)
        assert safe >= (1-k)**2*n*n/8-Q(n,2)-k*n*n
        retained = 0
        for d,(g,p) in prim.items():
            if allpairs[d,g]>(1-k)*n:
                continue
            h = sum(M[d].values())
            if h+F[d]>n:
                assert h-p+F[d] > k*n
                assert k*p < h-p+F[d]
                tally["contaminated primary"] += 1
            else:
                retained += p
        assert retained >= safe-sum(F.values())-loss-(richloss+sum(F.values()))/k
    tally["sets and thresholds"] += 1


def test():
    grid = list(product(range(4),range(3)))
    tally = Counter()
    for mask in range(1,1<<len(grid)):
        S = [p for i,p in enumerate(grid) if mask>>i&1]
        if len(S)<2:
            continue
        for t in range(1,max(Counter(y for x,y in S).values())+1):
            pairs(S,t,tally)
    for t in (2,3,4):
        S = [(x,y) for y,w in ((-5,4),(-1,2),(1,5),(2,6),(5,3),(9,4))
             for x in range(-1,w-1)]
        pairs(S,t,tally)
    assert tally["contaminated primary"] and tally["both contamination sources"]
    for key,value in sorted(tally.items()):
        print(key, value)


if __name__=="__main__":
    assert __debug__, "run with assertions enabled"
    exponents()
    ranks()
    test()
