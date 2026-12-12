"""Exact finite diagnostics; no Monte Carlo or limit extrapolation."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial as fac, prod

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")


def constants():
    h = F(3,4)
    z = (4/h)**2/127
    assert z == F(256,1143)
    lo,hi = F(7,24), F(293,1000)
    assert (1-hi)**2 < F(1,2) < (1-lo)**2
    assert 127*384**2 < F(7,6)**128
    assert F(7,6)*z/lo < F(9,10)
    assert z + F(9,10)**512 < F(1,4)
    for r in range(1,513):
        assert 2*comb(2*r,r) <= 4**r
        assert sum(comb(r,d) for d in range(r//128+1))**128 <= 384**r
    print("bootstrap constants, central binomial and near-pure tails: PASS")


def percolation():
    # Compute the left side of (9) at 293/1000 > 1 - 1/sqrt(2).
    # Also count every pair of run numbers directly, not using a graph model.
    total = connected = rooted = 0
    worst = F(0)
    for k in range(1,8):
        adjx = list(zip(range(k-1), range(1,k)))
        den = 1000**(k-1)*4**k
        counts = Counter()
        for sigma in permutations(range(k)):
            adjy = list(zip(sigma,sigma[1:]))
            nb = [0]*k
            for i,j in adjx+adjy:
                nb[i] |= 1<<j
                nb[j] |= 1<<i
            weights = [0]*k
            for bits in range(1,1<<k):
                total += 1
                a = bits.bit_count()
                def runs(edges):
                    return a - sum(bool(bits&(1<<i) and bits&(1<<j)) for i,j in edges)
                v,w = runs(adjx), runs(adjy)
                counts[a,v,w] += 1
                seen = 0
                todo = bits & -bits
                while todo:
                    j = todo & -todo
                    seen |= j
                    todo = (todo|nb[j.bit_length()-1]) & bits & ~seen
                if seen != bits:
                    continue
                connected += 1
                num = 293**(a-1) * 1000**(k-a) * 2**(2*k-v-w)
                for i in range(k):
                    if bits&(1<<i):
                        weights[i] += num
            rooted += k
            assert max(weights) <= den
            worst = max(worst, F(max(weights),den))
        for a in range(1,k+1):
            def blocks(j):
                return comb(a-1,j-1)*comb(k-a+1,j)
            for v,w in product(range(1,a+1),repeat=2):
                assert counts[a,v,w] == fac(a)*fac(k-a)*blocks(v)*blocks(w)
    print("support subsets, connected subsets, root sums:", total, connected, rooted)
    print("largest tested percolation sum (upper rational p):",worst)


def connected(S,orders):
    if not S:
        return False
    C = {next(iter(S))}
    while True:
        old = len(C)
        for O in orders:
            for i,j in zip(O,O[1:]):
                if i in S and j in S and (i in C or j in C):
                    C.update((i,j))
        if old == len(C):
            return C == S


def local(pi,S,A,Y):
    # Y is an ordered list of distinct omitted images for sorted sources in A.
    # Use only gap membership and within-run comparisons for the decision.
    f = dict(zip(sorted(A),Y))
    for key in (int,pi.__getitem__):
        O = sorted(S,key=key)
        gap = {y:sum(key(i)<key(y) for i in O) for y in Y}
        pos = 0
        while pos < len(O):
            if O[pos] not in A:
                pos += 1
                continue
            stop = pos+1
            while stop < len(O) and O[stop] in A:
                stop += 1
            seq = [f[i] for i in O[pos:stop]]
            if any(not pos<=gap[y]<=stop for y in seq):
                return False
            # Label the positions inside each gap by their internal coordinate order.
            codes = [(gap[y],sum(gap[z]==gap[y] and key(z)<key(y) for z in Y)) for y in seq]
            if codes != sorted(codes):
                return False
            pos = stop
    return True


def literal(pi,S,A,Y):
    f = dict(zip(sorted(A),Y))
    for key in (int,pi.__getitem__):
        seq = [key(f.get(i,i)) for i in sorted(S,key=key)]
        if seq != sorted(seq):
            return False
    return True


def occurrence():
    counts = Counter()
    for n in range(1,7):
        labels = set(range(n))
        for pi in permutations(range(n)):
            priorities = list(permutations(range(n))) if n<=5 else [
                tuple(range(n)),tuple(reversed(range(n))),pi,tuple(reversed(pi))]
            for k in range(1,n+1):
                groups = defaultdict(list)
                for X in combinations(range(n),k):
                    groups[tuple(sorted(range(k),key=lambda i:pi[X[i]]))].append(X)
                for group in groups.values():
                    masks = [set(X) for X in group]
                    connected_masks = []
                    for X,S in zip(group,masks):
                        counts['masks'] += 1
                        orders = X,sorted(X,key=pi.__getitem__)
                        possible = []
                        for Z,T in zip(group,masks):
                            if S==T:
                                continue
                            A = {i for i,j in zip(X,Z) if i!=j}
                            s = len(T-S)
                            if connected(A,orders):
                                def run(O):
                                    return sum(i in A and (j==0 or O[j-1] not in A)
                                               for j,i in enumerate(O))
                                assert sum(map(run,orders)) <= s+1
                                possible.append(T)
                                counts['connected maps'] += 1
                        assert bool(possible)==(len(group)>1)
                        connected_masks.append(possible)
                        for a in range(1,min(k,n-k)+1):
                            for A in combinations(X,a):
                                A=set(A)
                                if not connected(A,orders):
                                    continue
                                for Y in permutations(labels-S,a):
                                    assert local(pi,S,A,Y)==literal(pi,S,A,Y)
                                    counts['local tests'] += 1
                    for rank in priorities:
                        def wins(S,T):
                            return min(S^T,key=rank.__getitem__) in T
                        flags = [not any(wins(S,T) for T in allowed)
                                 for S,allowed in zip(masks,connected_masks)]
                        assert sum(flags)==1
                        W=masks[flags.index(True)]
                        assert all(W==T or not wins(W,T) for T in masks)
                        counts['priority classes'] += 1
    print("literal occurrences:",dict(sorted(counts.items())))


def permutations_test():
    # Count every possible coupled insertion history and its exact probability.
    profiles = Counter()
    histories = 0
    for n in range(1,8):
        marginal = Counter()
        for predecessors in product(*(range(j) for j in range(1,n))):
            for coins in product((0,1),repeat=n-1):
                cycle,unif = [0],[0]
                weight = F(1)
                for j,(i,coin) in enumerate(zip(predecessors,coins),1):
                    cycle.append(cycle[i])
                    cycle[i]=j
                    if coin:
                        unif.append(j)
                        weight /= j*(j+1)
                    else:
                        unif.append(unif[i])
                        unif[i]=j
                        weight /= j+1
                assert sum(i!=j for i,j in zip(cycle,unif)) <= 2*sum(coins)
                histories += 1
                profiles[tuple(cycle),sum(coins)] += weight
                marginal[tuple(unif)] += weight
        assert len(marginal)==fac(n)
        assert set(marginal.values())=={F(1,fac(n))}
        for l in range(n):
            a = [w for (cyc,i),w in profiles.items() if i==l and len(cyc)==n]
            assert len(a)==fac(n-1) and len(set(a))==1
    print("coupled permutation insertion histories:", histories)


def type_count():
    # Binary spins and complete radius-one types in both directed generators.
    signatures = raw = 0
    for n in range(1,5):
        counts = Counter()
        for x,y in product(permutations(range(n)),repeat=2):
            for c in product((0,1),repeat=n):
                types=[(c[i],c[x[i]],c[x.index(i)],c[y[i]],c[y.index(i)]) for i in range(n)]
                def edges(perm):
                    return tuple(sorted(Counter((types[i],types[perm[i]]) for i in range(n)).items()))
                counts[tuple(sorted(Counter(types).items())),edges(x),edges(y)] += 1
                raw += 1
        for (v,ex,ey),count in counts.items():
            a=prod(fac(b) for _,b in v)
            b=prod(fac(t) for _,t in ex+ey)
            assert count*b==fac(n)*a**3
            signatures += 1
    print("binary type assignments and exact factorial profiles:", raw, signatures)


if __name__=='__main__':
    constants()
    percolation()
    occurrence()
    permutations_test()
    type_count()
