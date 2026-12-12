"""Finite checks, standard Python 3.9+. No random sampling or external input.
Use python3 -I -B verify.py. The analytic estimate is not inferred from test data.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial as fac, comb, prod

stats = Counter()


def fall(n, j):
    return fac(n) // fac(n-j) if n >= j >= 0 else 0


def H(n, k, s):
    if s > n-k or 2*s > k+1:
        return Q(0)
    pairs = comb(k, s) * fall(n-k, s)
    favorable = 2**s * fac(k-s) * fall(k-s+1, s)
    return pairs * Q(favorable, fac(k+s))**2


def corrections():
    for k in range(1, 41):
        for m in range(1, 31):
            lam = Q(4*m, k)
            for s in range(0, min(k, m)+3):
                R = H(m+k, k, s) * fac(s) / lam**s
                if s <= m and 2*s <= k+1:
                    right = Q(fall(m,s), m**s) * Q(fall(k,s), k**s)
                    right *= Q(k**s, fall(k+s,s))**2
                    right *= Q(fall(k-s+1,s), fall(k,s))**2
                    assert R == right
                assert 0 <= 1-R <= 6*Q(s*s,k) + Q(s*(s-1), 2*m)
                stats["factor comparisons"] += 1


@lru_cache(None)
def canon(a,t,arrows):
    """Canonical active graph by exhaustive domain/outside relabeling."""
    u = a+t
    best = None
    automorphisms = 0
    for left in permutations(range(a)):
        inv = tuple(left.index(j) for j in range(a))
        for right in permutations(range(a,u)):
            rename = left + right
            rep = tuple(tuple(rename[row[i]] for i in inv) for row in arrows)
            if rep == arrows:
                automorphisms += 1
            if best is None or rep < best:
                best = rep
    g = [set() for _ in range(u)]
    for row in arrows:
        for x,y in enumerate(row):
            g[x].add(y)
            g[y].add(x)
    vertices = set(range(u))
    sizes = []
    while vertices:
        z = {next(iter(vertices))}
        while True:
            y = z.union(*(g[v] for v in z))
            if y == z:
                break
            z = y
        assert min(z) < a <= max(z)
        sizes.append(len(z))
        vertices -= z
    assert 1 <= automorphisms <= fac(len(sizes))*prod(sizes)
    return best, automorphisms, tuple(sorted(sizes))


@lru_cache(None)
def words(v,k,h):
    """Words on v ordered slots, including f common-fixed slots.
    Count by canonical colored graph, retaining the one-order shared-gap flag.
    """
    opts = tuple(combinations(range(v),k))
    W = Counter()
    close = Counter()
    guesses = defaultdict(set)
    for X in opts:
        outside = set(range(v))-set(X)
        for Ys in product(opts,repeat=h):
            if not outside.issubset(set().union(*Ys)):
                continue
            keep = [i for i,x in enumerate(X) if all(Y[i]==x for Y in Ys)]
            fixed = [X[i] for i in keep]
            F = set(fixed)
            active = [x for x in X if x not in F] + sorted(outside)
            labels = {x:i for i,x in enumerate(active)}
            f = len(keep); a = k-f; t = v-k
            arrows = tuple(tuple(labels[y] for i,y in enumerate(Y) if i not in keep)
                           for Y in Ys)
            typ, g, sizes = canon(a,t,arrows)
            c = len(sizes)
            key = (f,c,g,typ)
            W[key] += 1
            guesses[a,t].add(typ)
            gaps = {sum(z<x for z in fixed) for x in active}
            assert len(gaps) <= c
            if len(gaps) < c:
                close[key] += 1
    B = 2**(h+1)
    for (a,t),types in guesses.items():
        assert len(types) <= B**(a+t)
    total = separated = 0
    for key,w in W.items():
        f,c,g,typ = key
        u = v-f
        assert w <= B**u * comb(f+c,c)
        assert close[key]*(f+c) <= B**u * comb(f+c,c)*c*(c-1)
        total += fac(f)*g*w*w
        if u == 2*c:
            separated += fac(f)*g*(w-close[key])**2
        stats["colored graph types with fixed count"] += 1
        stats["paired order words"] += w
    return Q(total,fac(v)),Q(separated,fac(v))


def moments(n,k,h):
    total = sep = Q(0)
    for v in range(k,n+1):
        T,S = words(v,k,h)
        total += T*comb(n,v)
        sep += S*comb(n,v)
    return total,sep


def ends(X, Ys, ranks):
    """A direct separated-tuple test via the moving starts and destinations."""
    source = {}
    for Y in Ys:
        for i,y in enumerate(Y):
            if y != X[i]:
                if y in X or source.setdefault(i,y) != y:
                    return False
    if len(source) != len(set(source.values())):
        return False
    rs = {ranks[i] for i in source}
    return all(i+1 not in source for i in source) and all(a+1 not in rs for a in rs)


def masks(n):
    opts = [tuple(combinations(range(n),k)) for k in range(n+1)]
    Htot = Counter()
    total = Counter()
    sep = Counter()
    sizes = Counter()
    hmax = 3 if n<=5 else 2 if n<=6 else 1
    for pi in permutations(range(n)):
        for k,layer in enumerate(opts):
            blocks = defaultdict(list)
            for X in layer:
                vals = [pi[i] for i in X]
                inv = tuple(sorted(vals))
                key = tuple(inv.index(v) for v in vals)
                blocks[key].append(X)
            # Reciprocal size bias returns the uniform distribution on realized types.
            sizes.clear()
            sizes.update(map(len, blocks.values()))
            assert sum(b*u for b,u in sizes.items())==len(layer)
            assert sum(sizes.values())==len(blocks)
            assert len(layer)**3 <= len(blocks)**2 * sum(b**3*u for b,u in sizes.items())
            for ranks,group in blocks.items():
                M = len(group)
                for X in group:
                    stats["host masks"] += 1
                    Hs = Counter()
                    singles = []
                    for Y in group:
                        if ends(X,(Y,),ranks):
                            s = sum(x!=y for x,y in zip(X,Y))
                            Hs[s] += 1
                            Htot[k,s] += 1
                            if s == 1:
                                singles.append(Y)
                    assert Hs[0]==1 and 2**max(Hs)<=M
                    clean = sum(Hs.values())==M and ends(X,singles,ranks)
                    inv = [sum(comb(s,j)*(-1)**(s-j)*a for s,a in Hs.items() if s>=j)
                           for j in range(max(Hs)+1)]
                    assert sum(abs(a)*3**j for j,a in enumerate(inv)) <= M**3
                    if clean:
                        assert M==2**len(singles)
                        assert inv == [0]*len(singles)+[1]
                        stats["clean masks"] += 1
                    elif M & (M-1):
                        stats["non-power multiplicities"] += 1
                    for h in range(1,hmax+1):
                        total[k,h] += M**h
                        if h==1:
                            q=sum(Hs.values())
                        else:
                            q=sum(ends(X,ys,ranks) for ys in product(group,repeat=h))
                            assert M**h-q >= (0 if clean else M**(h-2))
                            if h==2:
                                assert clean == (q==M*M)
                        sep[k,h] += q
                        stats["tuple tests"] += M**h
    for k,layer in enumerate(opts):
        for s in range(k+1):
            assert H(n,k,s)*fac(n)*len(layer)==Htot[k,s]
            stats["separated profile comparisons"] += 1
        for h in range(1,hmax+1):
            T,S=moments(n,k,h)
            assert T*fac(n)==total[k,h] and S*fac(n)==sep[k,h]
            stats["colored moment comparisons"] += 1
    print("n",n,"tuple degrees",hmax,"nonseparated",sum(total.values())-sum(sep.values()))


if __name__=="__main__":
    assert __debug__
    corrections()
    for n in range(1,8):
        masks(n)
    for key,value in sorted(stats.items()):
        print(key,value)
