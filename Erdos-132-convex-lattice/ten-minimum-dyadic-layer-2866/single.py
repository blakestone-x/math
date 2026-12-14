"""Singleton boards over F_16: all clique sizes from 21 upward."""
from collections import Counter
from itertools import combinations


def mul(a,b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        a <<= 1
        if a & 16:
            a ^= 19
        b >>= 1
    return z


def palettes(k):
    seen = set()
    for tail in combinations(range(2,16),k-1):
        C = frozenset((1,)+tail)
        if C in seen:
            continue
        yield C
        for _ in range(4):
            for a in range(1,16):
                seen.add(frozenset(mul(a,x) for x in C))
            C = frozenset(mul(x,x) for x in C)


def bound(pool, adj):
    order = []
    j = 0
    while pool:
        j += 1
        free = pool
        while free:
            bit = free & -free
            i = bit.bit_length()-1
            order.append((i,j))
            pool ^= bit
            free ^= bit
            free &= ~adj[i]
    return order


def cliques(Q, split, C, hits):
    allowed = C | {0} if split else C
    samples = range(17,32) if split else range(1,16)
    assert {Q[e] for e in samples}==set(range(1,16))

    def pool(e):
        return [u for u in range(256) if u not in (0,e)
                and Q[u] in allowed and Q[u^e] in allowed]

    e = min((z for z in samples if Q[z] in C),key=lambda z:len(pool(z)))
    V = pool(e)
    A = [sum(1<<j for j,v in enumerate(V) if u!=v and Q[u^v] in allowed)
         for u in V]
    sites = [0,e]
    nodes = 0

    def visit(P):
        nonlocal nodes
        nodes += 1
        order = bound(P,A)
        while order:
            i,k = order.pop()
            if len(sites)+k<21:
                return
            sites.append(V[i])
            n = len(sites)
            if n>=21:
                if not split or len(C)!=9:
                    raise AssertionError(("unexpected clique",split,C,sites))
                counts = Counter(Q[x^y] for x,y in combinations(sites,2))
                rare = sum(counts[c]<=n for c in allowed)
                hits[tuple(sorted(C)),n,rare] += 1
                assert rare>=2
            if P & A[i]:
                visit(P & A[i])
            sites.pop()
            P ^= 1<<i

    visit((1<<len(V))-1)
    return nodes


def run(split):
    Q = []
    for x in range(256):
        a,b = x&15, x>>4
        Q.append(mul(a,b) if split else
                 mul(a,a) ^ mul(a,b) ^ mul(8,mul(b,b)))
    assert Q.count(0)==(31 if split else 1)
    hits = Counter()
    for k in range(1,10 if split else 11):
        n = [cliques(Q,split,C,hits) for C in palettes(k)]
        print("split" if split else "norm",k,len(n),sum(n))
    for (C,n,r),count in sorted(hits.items()):
        print("palette",C,"order",n,"small colors",r,"cliques",count)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    for a in range(1,16):
        assert {mul(a,b) for b in range(16)}==set(range(16))
    run(False)
    run(True)
