"""Finite checks for ear-lower.md. Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, factorial, prod


r = Counter(x*x+y*y for x,y in product(range(-71,72),repeat=2) if x or y)
D = [r[i]//4 for i in range(5001)]


def convolution():
    # At alpha=1, h(p^a)=2 for split p and a>=1.
    h = [0, 1] + [0]*(len(D)-2)
    for n in range(2, len(D)):
        p = next(i for i in range(2, n+1) if n % i == 0)
        a = n
        while a % p == 0:
            a //= p
        h[n] = 2*h[a] if p % 4 == 1 else 0
    conv = [0]*len(D)
    for i in range(1, len(D)):
        for j in range(1, (len(D)-1)//i+1):
            conv[i*j] += h[i]*D[j]
    assert conv == [v*v for v in D]
    print("convolution through", len(D)-1, "sum of D^2", sum(conv))


def ideals():
    # Primes 13,17. Test all four choices of conjugates for their product.
    norms = (13, 17)
    coords = list(product(range(192), repeat=2))
    min_ratio = Q(1)
    for sign, other in product((1, -1), repeat=2):
        a, b = 12-2*sign*other, 3*other+8*sign
        assert a*a + b*b == 221

        def key(x, y):
            return ((a*x+b*y) % 221, (a*y-b*x) % 221)

        pop = Counter(key(x,y) for x,y in coords)
        assert len(pop) == 221
        sub = [Counter((key(x,y), x % p, y % p) for x,y in coords) for p in norms]
        # Distinct points cannot agree modulo 221 on both coordinates.
        for x,y in coords:
            I = key(x, y)
            bad = sum(C[I,x % p,y % p] for p,C in zip(norms,sub)) - 1
            min_ratio = min(min_ratio, Q(pop[I]-bad, pop[I]))
    assert min_ratio >= Q(3,4)
    for x,y in product(range(-45,46), repeat=2):
        if not (x or y):
            continue
        count = 1
        for p,a,b in ((13,3,2),(17,4,1)):
            allowed = 0
            if x % p or y % p:
                for t in (b,-b):
                    allowed += (a*x+t*y) % p == (a*y-t*x) % p == 0
            count *= 1+allowed
        assert count <= D[x*x+y*y]
    print("ideal cosets mod norm 221, minimum allowed fraction", min_ratio)


P = list(product(range(3), repeat=2))
n = len(P)
sites = range(n)
d2 = [[(x-u)**2 + (y-v)**2 for u,v in P] for x,y in P]
W = [[D[t] for t in row] for row in d2]


def covers():
    # B is uniform off the diagonal. Test permanent, cycle tail and cuts.
    cycles = Counter()
    images = Counter()
    total = 0
    for p in permutations(sites):
        if any(p[i] == i for i in sites):
            continue
        value = prod(W[i][p[i]] for i in sites)
        total += value
        seen = set()
        order = []
        num = 0
        for start in sites:
            if start in seen:
                continue
            i = start
            num += 1
            while i not in seen:
                seen.add(i)
                order.append(i)
                i = p[i]
            assert i == start
        images[tuple(order)] += 1
        cost = prod(W[i][j] for i,j in zip(order,order[1:]))
        assert value <= cost * 2**num
        cycles[num] += 1
    assert max(images.values()) <= 2**(n-1)
    permanent = Q(sum(cycles.values()), (n-1)**n)
    assert permanent >= Q(factorial(n), n**n)
    for num in range(1,n+1):
        assert sum(v for s,v in cycles.items() if s >= num) <= comb(n,num)*(n-1)**(n-num)
    print("permanent of B", permanent, "permanent of W", total)
    print("derangements by cycles", sorted(cycles.items()), "max cut preimages", max(images.values()))


def walk_test(k, cycle):
    pairs = list(product(sites,repeat=2))
    # The rank split works for arbitrary weights. Test 1,3/4 for D=1,2
    # as rational surrogates, with each transition scaled by four.
    edges = [[(j, 5-D[d2[x][y]]) for j,(y,yy) in enumerate(pairs)
              if d2[x][y] and d2[x][y] == d2[xx][yy]] for x,xx in pairs]
    steps = k-2 if cycle else k-1
    good = bad = union = 0
    masks = {}
    for a in sites if cycle else (None,):
        f = [int(d2[a][x] == d2[a][y] > 0 if cycle else x == y) for x,y in pairs]
        powers = [f]
        for _ in range(steps):
            powers.append([sum(w*powers[-1][j] for j,w in row) for row in edges])
        top = [set(sorted(range(n*n), key=lambda j: -vec[j])[:8]) for vec in powers]
        S = [top[i] | top[steps-i] for i in range(steps+1)]
        masks[a] = S
        for i in range(steps+1):
            union += sum(x*y for j,(x,y) in enumerate(zip(powers[i],powers[steps-i]))
                         if j not in S[i])
        z = [v if i in S[0] else 0 for i,v in enumerate(f)]
        y = list(z)
        for t in range(1,steps+1):
            z = [sum(z[j] for j,w in row) if i in S[t] else 0 for i,row in enumerate(edges)]
            y = [sum(w*y[j] for j,w in row) if i in S[t] else 0 for i,row in enumerate(edges)]
        good += sum(v*w for v,w in zip(f,z))
        bad += sum(v*(w-u) for v,w,u in zip(f,powers[-1],y))
    assert 0 <= bad <= union
    by_record = defaultdict(list)
    paths = Counter()
    weighted = 0
    for x in permutations(sites,k):
        lengths = tuple(d2[a][b] for a,b in zip(x,x[1:]))
        weighted += prod(D[t] for t in lengths)
        paths[lengths] += 1
        key = (x[0], lengths, d2[x[0]][x[-1]] if cycle else x[-1])
        by_record[key].append(x)
    # Cauchy on unpinned records with the actual range of lengths.
    assert weighted**2 <= sum(z*z for z in paths.values()) * sum(D[t]**2 for t in range(1,9))**(k-1)
    raw = sum(len(v)**2 for v in by_record.values())
    assert n*n*raw >= sum(z*z for z in paths.values())
    actual_good = actual_bad = 0
    for (a, lengths, _), drawings in by_record.items():
        S = masks[a if cycle else None]
        offset = int(cycle)
        weight = prod(5-D[t] for t in lengths[offset:])
        for x,y in product(drawings, repeat=2):
            if all(x[i+offset]*n+y[i+offset] in mask for i,mask in enumerate(S)):
                actual_good += 1
            else:
                actual_bad += weight
    assert actual_good <= good and actual_bad <= bad
    print("cycle" if cycle else "path", k, "U", weighted, "matching pairs", raw,
          "good", actual_good, "/", good, "bad scaled", actual_bad, "/", bad, "/", union)


if __name__ == "__main__":
    convolution()
    ideals()
    covers()
    for k, cycle in product((4,5), (False,True)):
        walk_test(k,cycle)
    print("All finite checks passed.")
