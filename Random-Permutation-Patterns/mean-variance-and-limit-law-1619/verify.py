"""Exact finite cross-checks for distinct classical patterns in a random host.

Python 3.9+ standard library. Every host and mask through n=7. The
path-profile calculation uses single-order enumeration and squares its
probability; the rectangle calculation integrates simplex monomials.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product
from math import comb, factorial as fac

stats = Counter()


def falling(n,k):
    return fac(n)//fac(n-k)


def compositions(n,s):
    if s == 1:
        yield (n,)
        return
    for d in range(1,n-s+2):
        for rest in compositions(n-d,s-1):
            yield (d,)+rest


@lru_cache(None)
def one_order(f,paths):
    """A fixed labeled map; count compatible total orders, not host words."""
    k = f + sum(paths)
    s = len(paths)
    image = list(range(f))
    start = f
    for j,d in enumerate(paths):
        image.extend(range(start+1,start+d))
        image.append(k+j)
        start += d
    assert len(set(image)) == k
    target = set(image)
    ok = sep = 0
    for order in permutations(range(k+s)):
        if [image[x] for x in order if x < k] != [x for x in order if x in target]:
            continue
        ok += 1
        # Every path must lie in one fixed-point gap in this order.
        gaps = {}
        current = 0
        for x in order:
            if x < f:
                current += 1
            else:
                gaps[x] = current
        assert all(gaps[x] == gaps[image[x]] for x in range(f,k))
        if len({gaps[x] for x in range(k,k+s)}) == s:
            sep += 1
    B = fac(f+s)*3**(sum(paths)+s)
    assert ok <= B
    assert (ok-sep)*(f+s) <= B*s*(s-1)
    if sum(paths) == s:
        assert sep == 2**s*fac(f)*comb(f+1,s)*fac(s)
    stats["path profiles"] += 1
    stats["single orders"] += fac(k+s)
    return F(ok,fac(k+s)), F(sep,fac(k+s))


def from_paths(n,k):
    all_maps = Counter()
    exceptional = F(0)
    for a in range(1,k+1):
        for s in range(1,min(n-k,a)+1):
            number = 0
            for paths in compositions(a,s):
                q,sep = one_order(k-a,paths)
                factor = falling(k,a)*comb(n-k,s)
                number += factor
                all_maps[a,s] += factor*q*q
                exceptional += factor*(q*q - (sep*sep if a == s else 0))
            assert number == falling(k,a)*comb(n-k,s)*comb(a-1,s-1)
    return all_maps,exceptional


@lru_cache(None)
def avoidance(k,h):
    """Exact E[(1-Z)^h]. Exchangeability of A permits fixing sigma=id.

    Split each power of A_i*(B_i+B_{i+1}) into (a,b). The preceding b
    contributes to the exponent of B_i. Integrating A cancels the
    multinomial denominators. The two remaining simplex denominators
    are both rising factorials (k+1)...(k+j).
    """
    if k == 0:
        return F(1)
    states = {(0,0):1}
    for _ in range(k):
        more = Counter()
        for (d,prev),count in states.items():
            for a in range(h-d+1):
                for b in range(h-d-a+1):
                    more[d+a+b,b] += count*comb(a+b,a)*fac(prev+a)
        states = more
    coeff = Counter()
    for (d,prev),count in states.items():
        coeff[d] += count*fac(prev)
    moments = [F(fac(j)*coeff[j], falling(k+j,j)**2) for j in range(h+1)]
    assert moments[0] == 1
    if h:
        assert moments[1] == F(2*k,(k+1)**2)
    if h>=2:
        assert 0 <= moments[2]-moments[1]**2 <= F(12,k**3)
    return sum((-1)**j*comb(h,j)*moments[j] for j in range(h+1))


def literal(n):
    by_k = Counter()
    first_free = Counter()
    exceptional = Counter()
    alts = defaultdict(Counter)
    num = num2 = 0
    offsets = Counter()
    subsets = {M:tuple(i for i in range(n) if M >> i & 1)
               for M in range(1<<n)}
    for p in permutations(range(n)):
        # Rank word encoded by the positions of the increasing values.
        groups = defaultdict(list)
        for X in subsets.values():
            key = tuple(sorted(range(len(X)),key=lambda j:p[X[j]]))
            groups[key].append(X)
        num += len(groups)
        num2 += len(groups)**2

        support = {}
        for i in range(n):
            for j in range(i+1,n):
                lo,hi = sorted((p[i],p[j]))
                offsets[j-i,hi-lo] += 1
                support[i,j] = sum(1<<b for b in range(n)
                                   if i<=b<=j or lo<=p[b]<=hi)
        bit = {X:M for M,X in subsets.items()}
        for key,group in groups.items():
            group.sort()
            k = len(key)
            by_k[k] += 1
            for X in group:
                stats["masks"] += 1
                M = bit[X]
                active = {(i,j) for (i,j),s in support.items()
                          if (M & s) in (1<<i,1<<j)}
                earlier = [(i,j) for i,j in active if M >> j & 1]
                assert len({i for i,j in earlier}) == len(earlier)
                # Independent direct check via the successor rectangle.
                direct = []
                for i in range(n):
                    if M>>i & 1:
                        continue
                    j = next((v for v in X if v>i),None)
                    if j is None:
                        continue
                    if all(not min(p[i],p[j])<p[v]<max(p[i],p[j]) for v in X):
                        direct.append((i,j))
                assert set(direct) == set(earlier)
                if len({j for i,j in earlier}) < len(earlier):
                    stats["multiple proposals for same target"] += 1
                if not earlier:
                    first_free[k] += 1
                else:
                    assert X != group[0]
                active_from_maps = set()
                bad = False
                for Y in group:
                    if Y==X:
                        continue
                    moved = [(x,y) for x,y in zip(X,Y) if x!=y]
                    fixed = [x for x,y in zip(X,Y) if x==y]
                    a,s = len(moved),len(set(X)-set(Y))
                    stats["ordered distinct equal pairs"] += 1
                    alts[k][a,s] += 1
                    if a == 1:
                        active_from_maps.add(tuple(sorted(moved[0])))
                    if (a>s or len({sum(f<x for f in fixed) for x,y in moved})<s
                            or len({sum(p[f]<p[x] for f in fixed) for x,y in moved})<s):
                        exceptional[k] += 1
                        bad = True
                    else:
                        assert all(tuple(sorted(pair)) in active for pair in moved)
                        if Y<X:
                            assert earlier
                assert active_from_maps == active
                if not earlier and X != group[0]:
                    assert bad
                    stats["nonlocal earlier-only misses"] += 1
                if not bad and all(not (support[e]&support[f])
                                   for e in active for f in active if e<f):
                    assert len(group) == 2**len(active)
                    stats["power-of-two checks"] += 1
                    if len(active)>=2:
                        stats["two or more independent toggles"] += 1
    for h,v in product(range(1,n),repeat=2):
        assert offsets[h,v] == 2*(n-h)*(n-v)*fac(n-2)
    for k in range(n+1):
        z = fac(n)*comb(n,k)
        A,B = from_paths(n,k)
        assert all(A[key]*z == alts[k][key] for key in A.keys()|alts[k].keys())
        assert B*z == exceptional[k]
        assert avoidance(k,n-k)*z == first_free[k]
        assert 0 <= first_free[k]-by_k[k] <= exceptional[k]
        stats["exact layer comparisons"] += 1
    mean = F(num,fac(n)*(1<<n))
    var = F(num2,fac(n)*(1<<(2*n))) - mean**2
    print("n",n,"mean density",mean,"variance",var)


if __name__ == "__main__":
    assert __debug__
    for n in range(1,8):
        literal(n)
    assert stats["nonlocal earlier-only misses"]
    assert stats["multiple proposals for same target"]
    assert stats["two or more independent toggles"]
    for name in sorted(stats):
        print(name,stats[name])
