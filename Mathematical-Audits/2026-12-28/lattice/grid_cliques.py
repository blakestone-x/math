"""Independent all-optimizer regression by exact scarce-length clique enumeration."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb, isqrt


def require(b):
    if not b:
        raise AssertionError("grid check failed")


def hyp(m):
    return any(isqrt(m*m-x*x)**2 == m*m-x*x for x in range(1, m))


def squared(a,b):
    return (a[0]-b[0])**2+(a[1]-b[1])**2


def square(x, y, m):
    return tuple(sorted(product((x,x+m),(y,y+m))))


def check(n):
    m = n-1
    # Count signed displacements restricted to one half-plane.
    gaps = [(x,y) for x in range(n) for y in range(-m,m+1) if x > 0 or y > 0]
    counts = Counter()
    for x,y in gaps:
        counts[x*x+y*y] += (n-x)*(n-abs(y))
    require(sum(counts.values()) == comb(n*n,2))

    def score4(quad):
        # Return 16 times the total overlap.
        mult = Counter(squared(p,q) for p,q in combinations(quad,2))
        return sum(min(n**4*v,16*counts[r]) for r,v in mult.items())

    upper = min(score4(square(0,0,d)) for d in range(1,n))
    # A minimizer cannot use a pair which alone costs more than this upper bound.
    nexts = defaultdict(set)
    for x,y in gaps:
        if min(n**4,16*counts[x*x+y*y]) > upper:
            continue
        for i in range(n-x):
            for j in range(max(0,-y),min(n,n-y)):
                nexts[(i,j)].add((i+x,j+y))

    winners = set()
    for p in list(nexts):
        for q in nexts[p]:
            common = nexts[p] & nexts.get(q,set())
            for r in common:
                for s in common & nexts.get(r,set()):
                    shape = (p,q,r,s)
                    value = score4(shape)
                    if value < upper:
                        winners.clear()
                        upper = value
                    if value == upper:
                        winners.add(shape)
    require(bool(winners))
    if not hyp(m):
        require(winners == {square(0,0,m)} and upper == 16*(2*n+2))
        return 'corners'
    if not hyp(m-1):
        require(winners == {square(x,y,m-1) for x,y in product(range(2),repeat=2)})
        require(upper == 16*(4*n+8))
        return 'inset'
    if not hyp(m-2):
        require(winners == {square(x,y,m-2) for x,y in product(range(3),repeat=2)})
        require(upper == 16*(6*n+18))
        return 'inset two'
    if n == 42:
        tilted = ((0,1),(1,41),(40,0),(41,40))
        reflected = tuple(sorted((41-x,y) for x,y in tilted))
        require(winners == {tilted,reflected})
        require(upper == 16*340 and score4(square(0,0,m)) == 16*350)
    return 'outside'


if __name__ == '__main__':
    print("Exact four-point optimization, 4 through 65", dict(Counter(check(n) for n in range(4,66))))
