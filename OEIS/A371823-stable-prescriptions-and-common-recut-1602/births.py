"""Finite checks of the history inequalities. Python 3.9+ standard library.
Each arc is an ordered pair of endpoints; every row is read clockwise.
The seed has length three. No score assumption is needed for these tests.
"""
from collections import Counter
from itertools import permutations
from random import Random

counts = Counter()


def test(final, large):
    N = len(final)
    rows = {}
    pos = {}
    seen = {}
    births = set()
    Lmax = 5 if large else 3
    for n in range(3, N+1):
        p = [x for x in final if x <= n]
        # Recut at different places. All birth charges ignore these cuts.
        j = (n*n + 3*final[-1] + 5*final[0]) % n
        p = p[j:] + p[:j]
        rows[n] = p
        pos[n] = {x:i for i,x in enumerate(p)}
        seen[n] = {l:{(x,p[(i+l)%n]) for i,x in enumerate(p)}
                   for l in range(1, min(n, Lmax+1))}
        for l in range(1, Lmax+1):
            if n > max(3, 2*l):
                j = p.index(n)
                assert {(n,p[(j+l)%n]), (p[(j-l)%n],n)} == {
                    u for u in seen[n][l] if n in u}
                for x,y in seen[n][l]:
                    if n in (x,y):
                        births.add((n,l,x,y))

    def dist(n, x, y):
        return (pos[n][y]-pos[n][x]) % n

    # Rebuild the split from the history of the two fixed endpoints.
    first = {}
    daughters = {}
    charged = Counter()
    for e in births:
        n,l,x,y = e
        t = n+1
        while t <= N and dist(t,x,y) == l:
            t += 1
        first[e] = t
        if t > N:
            continue
        assert dist(t,x,y) == l+1 and (x,y) in seen[t-1][l]
        a,b = dist(t,x,t), dist(t,t,y)
        assert a+b == l+1 and a > 0 and b > 0
        left,right = (t,a,x,t),(t,b,t,y)
        assert left in births and right in births and left != right
        if l == 1:
            chosen = (left, right)
            assert a == b == 1
        else:
            chosen = (left,) if a <= b else (right,)
            assert chosen[0][1] < l
        daughters[e] = chosen
        for child in chosen:
            charged[l, child] += 1
            assert charged[l, child] <= l
        counts["rapid-or-eventual split checks"] += 1
    counts["births"] += len(births)
    counts["maximum observed charge multiplicity"] = max(
        counts["maximum observed charge multiplicity"],
        max(charged.values(), default=0))

    params = (1,2,5,10) if large else (1,2,3)
    for K in params:
        for l in range(1, Lmax+1):
            # Actual maximal occupancy is tighter than the asymptotic J.
            J = max(sum(abs(x-y)<=K for x,y in seen[n].get(l,()))
                    for n in rows)
            for H in ((1,3,7,11) if large else (1,2)):
                if large:
                    spans = [(a,a+T-1) for T in (1,4,19,37)
                             for a in range(4,N+2-T-H,11)]
                else:
                    spans = [(a,b) for a in range(4,N+1-H)
                             for b in range(a,N+1-H)]
                for a,b in spans:
                    T = b-a+1
                    assert b+H <= N
                    events = {e for e in births if a <= e[0] <= b
                              and l == e[1] and abs(e[2]-e[3]) <= K}
                    slow = {e for e in events if first[e] > e[0]+H}
                    paid = Counter()
                    for n,L,x,y in slow:
                        for s in range(n,n+H):
                            assert (x,y) in seen[s][L]
                            paid[s] += 1
                    assert max(paid.values(),default=0) <= J
                    assert sum(paid.values()) == len(slow)*H <= J*(T+H)
                    allowed = {z for z in births if a <= z[0] <= b+H
                               and abs(z[2]-z[3]) <= K+H
                               and (z[1] == 1 if l == 1 else z[1] < l)}
                    charges = Counter(z for e in events-slow for z in daughters[e])
                    assert charges.keys() <= allowed
                    if l == 1:
                        assert sum(charges.values()) == 2*(len(events)-len(slow))
                        assert max(charges.values(),default=0) <= 1
                        assert 2*H*len(events) <= H*len(allowed)+2*J*(T+H)
                    else:
                        assert sum(charges.values()) == len(events)-len(slow)
                        assert max(charges.values(),default=0) <= l
                        assert H*len(events) <= l*H*len(allowed)+J*(T+H)
                    counts["branching inequalities"] += 1

    for M in range(2, Lmax+2):
        short = {}
        for n in rows:
            short[n] = {(x,y) for l in range(1,M)
                        for x,y in seen[n].get(l,()) if l+abs(x-y) <= M}
        for L in ((2,5,18) if large else (1,2)):
            for a in range(max(4,2*M+2),N+2-L,L):
                old = short[a-1]
                recent = {e for e in births if a <= e[0] < a+L
                          and e[1]+abs(e[2]-e[3]) <= M}
                visible_rows = 0
                old_charges = 0
                for n in range(a,a+L):
                    visible = {(x,y) for x,y in short[n] if pos[n][x]<pos[n][y]}
                    visible_rows += bool(visible)
                    for x,y in visible:
                        t = max(x,y)
                        if t < a:
                            assert (x,y) in old
                            old_charges += 1
                        else:
                            assert (t,dist(t,x,y),x,y) in recent
                assert visible_rows <= old_charges + L*len(recent)
                counts["block covers"] += 1
    counts["histories"] += 1


if __name__ == "__main__":
    assert __debug__
    # Each of the 7! possible final oriented orders on eight labels
    # determines exactly one history of uncut circles by restriction.
    for rest in permutations(range(2,9)):
        test((1,)+rest, False)
    rng = Random(371822)
    for mode in range(10):
        p = [2,1,3]
        for n in range(4,101):
            i = (0 if mode==0 else len(p)//2 if mode==1
                 else p.index(n-1)+1 if mode==2
                 else n//3 if mode==3
                 else (p.index(n-1)+3)%len(p) if mode==4
                 else rng.randrange(len(p)))
            p.insert(i,n)
        test(p, True)
    for key in sorted(counts):
        print(f"{key}: {counts[key]}")
