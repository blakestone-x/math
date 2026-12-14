#!/usr/bin/env python3
"""Finite transport diagnostics, independent of asymptotic thresholds."""
from collections import Counter
from functools import lru_cache
from itertools import permutations

if not __debug__:
    raise RuntimeError("Assertions required")


def standard(X):
    rank = {v: i+1 for i, v in enumerate(sorted(X))}
    return tuple(rank[v] for v in X)


def plus(P, h):
    return P[:h] + (len(P)+1,) + P[h:]


class Word:
    def __init__(self, P):
        m = len(P)
        self.P, self.U = P, 1 << m
        self.gaps = range(m+1)
        self.bits = range(self.U)
        # Mask bits indexed by label, invariant under recutting.
        self.ty = []
        self.B = []
        T = {}
        for mask in self.bits:
            X = tuple(i for i in P if mask >> (i-1) & 1)
            a = standard(X)
            self.ty.append(a)
            T.setdefault(a, []).append(mask)
            b = [0]
            for i in P:
                b.append(b[-1]+(mask >> (i-1) & 1))
            self.B.append(b)
        self.T = T
        self.D = len(T)
        self.R = [{a: {self.B[t][g] for t in Y} for a, Y in T.items()}
                  for g in self.gaps]
        self.psi = [sum(len(v)-1 for v in R.values()) for R in self.R]
        self.p = max(self.psi)
        self.G = max(sum(len({(x >> i) & 1 for x in Y}) > 1 for Y in T.values())
                     for i in range(m))
        assert self.G <= 2*self.p
        self.S = {a: {r for r in range(len(a)+1) if plus(a,r) in T} for a in T}
        self.n = Counter({a: len(v) for a,v in self.S.items()})
        assert sum(self.n.values()) == self.D-1
        for k in range(1,m+1):
            # Sum of positive parts checks all families simultaneously.
            assert excess(self.n,k) <= k*self.p+(self.U >> k)


def excess(n,k):
    return sum(max(0,t-k) for t in n.values())


@lru_cache(maxsize=9000)
def word(P):
    return Word(P)


def guard(F):
    for g in F.gaps:
        A = {a for a,v in F.R[g].items() if len(v)>1}
        for z in range(g+1):
            assert len(A) <= sum(len(v)>1 for v in F.R[z].values())+(g-z)*F.G
            assert sum(len(F.R[g][a]) for a in A) <= (1+g-z)*sum(len(F.R[z][a]) for a in A)


def recut(F,g):
    P = F.P
    Q = word(P[g:]+P[:g])
    E = len(set(zip(F.ty,Q.ty)))
    ell = abs(F.D-Q.D)
    assert max(F.D,Q.D) <= E <= F.D+F.p
    assert Q.G <= F.G+2*F.p+ell
    for k in range(1,len(P)+1):
        assert excess(Q.n,k) <= k*(2*F.p+ell)+(F.U>>k)+F.p
    return Q


def insertion(F,h):
    W = word(plus(F.P,h))
    e = {a: len(r-F.S[a]) for a,r in F.R[h].items()}
    om = sum(len(r & F.S[a]) for a,r in F.R[h].items())
    assert W.D == 2*F.D+F.psi[h]-om
    assert W.D == F.D+sum(e.values())
    assert om <= F.psi[h]+sum(t==0 for t in e.values())
    assert W.n == F.n+Counter(e)
    assert W.G <= 2*F.G+F.psi[h]+om
    assert sum(max(0,W.n[a]-F.n[a]-1) for a in W.n) <= F.psi[h]
    assert F.p <= W.p
    return W, sum(max(0,t-1) for t in e.values())


def joint(F,Q,g,h):
    m = len(F.P)
    k,c,v = min((max(m-v+1,abs(h-c)),c,v) for c,v in enumerate(F.P))
    u = 1 << (v-1)
    records = set()
    for t in F.bits:
        a, b = F.ty[t], F.B[t]
        record = (a,b[g],b[h])
        records.add(record)
        # Augment by v, then recover from the short local code.
        added = not (t & u)
        A, bg = F.ty[t | u], F.B[t | u][g]
        top = len(A)-A[F.B[t | u][c]]+1
        offset = b[h]-b[c]
        assert 1 <= top <= k and abs(offset) <= k
        i = A.index(len(A)-top+1)
        a0 = standard(A[:i]+A[i+1:]) if added else A
        assert (a0,bg-int(added and c<g),i+offset) == record
    bad = {a for a in F.T if max(len(F.R[h][a]),len(F.R[g][a]))>1}
    assert len(bad) <= 2*F.p
    assert len(records)-F.D <= 2*k*(2*k+1)*(1+k*(2*k+1))*3*F.p
    x = (h-g) % m
    for gap in ([x] if x else [0,m]):
        # Both ends valid when cut coincides with the insertion edge.
        decode = {}
        for t in F.bits:
            key = (F.ty[t],F.B[t][g],F.B[t][h])
            val = (Q.ty[t],Q.B[t][gap])
            assert decode.setdefault(key,val) == val
        assert Q.D+Q.psi[gap] <= len(records)


counts = Counter()
for m in range(1,6):
    for P in permutations(range(1,m+1)):
        F = word(P)
        counts["parents"] += 1
        guard(F)
        for g in F.gaps:
            Q = recut(F,g)
            counts["recuts"] += 1
            for h in F.gaps:
                joint(F,Q,g,h)
                counts["joint"] += 1
        for h in F.gaps:
            W,t = insertion(F,h)
            counts["insertions"] += 1
            if m <= 4:
                for z in W.gaps:
                    V,u = insertion(W,z)
                    # (10), i=2. q=max(t/U,u/(2U)), hence U_2*q=2 max(2t,u).
                    for j in range(1,m+1):
                        assert excess(V.n,j+2) <= j*F.p+(F.U>>j)+2*max(2*t,u)
                    counts["histories"] += 1

for k in ("parents","recuts","insertions","joint","histories"):
    print(k,counts[k])
print("All finite membership, rank, rotation and extension transfers passed.")
