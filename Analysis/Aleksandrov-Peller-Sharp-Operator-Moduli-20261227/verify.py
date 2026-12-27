"""Finite checks of the binary spectrum test and exact mixed-difference certificates."""
from fractions import Fraction as Q
from math import comb
from itertools import product
from functools import cache


def entry(n, x, y):
    # All matrices here are scaled by 2**n. Index 0 is the most significant bit.
    return sum((-1)**(j+1) * ((2**(j+1) if (x ^ y) >> (n-j-1) == 0 else 0)
                               - (2**j if (x ^ y) >> (n-j) == 0 else 0))
               for j in range(n))


def tree(n):
    N = 2**n
    K = [[entry(n, x, y) for y in range(N)] for x in range(N)]
    assert all(sum(r) == 0 for r in K)
    for i, row in enumerate(K):
        for j, col in enumerate(K):
            assert sum(x*y for x, y in zip(row, col)) == N*(N*(i == j)-1)
    bits = list(product((0, 1), repeat=n))
    radii = [32**(n-j-1) for j in range(n)]
    x = [sum(a*b for a,b in zip(t,radii)) for t in bits]
    assert min(b-a for a,b in zip(x,x[1:])) == 1
    least = []
    for coefficients in [radii] + [[int(k == j) for k in range(n)] for j in range(n)]:
        y = [sum((-1)**j * t[j] * c for j,c in enumerate(coefficients)) for t in bits]
        size = sum(Q(c,r) for c,r in zip(coefficients,radii))
        rows = [sum(Q(K[i][j]*(y[i]-y[j]), N*(x[i]-x[j])) for j in range(N) if i != j)
                for i in range(N)]
        # The coordinate basis tests imply the bound for the full nonnegative cone.
        assert min(rows) >= (Q(31,64)-Q(1,30))*size
        least.append(min(rows)/size)
    return min(least)


def step(p, x, y, a, b):
    return {(x+j*a, y+j*b): (-1)**(p-j)*comb(p,j) for j in range(p+1)}


def add(v, c, w):
    for k,u in w.items():
        v[k] = v.get(k,0) + c*u
        if not v[k]:
            del v[k]


def certificate(p):
    # Preserve the coordinates of each elementary difference used during elimination.
    @cache
    def reduce_point(x,y):
        if max(x,y) < p:
            return {(x,y): Q(1)}, {}
        t = (x-p,y,1,0) if x>=p else (x,y-p,0,1)
        v,c = {},{t: Q(1)}
        for k,r in step(p,*t).items():
            if k == (x,y):
                continue
            u,d = reduce_point(*k)
            add(v,-r,u)
            add(c,-r,d)
        return v,c

    pivots = {}
    def insert(w, label):
        v,c = {}, {label:Q(1)} if label else {}
        for point,t in w.items():
            u,d = reduce_point(*point)
            add(v,t,u)
            add(c,-t,d)
        while v:
            i = min(v)
            if i not in pivots:
                if label is None:
                    raise ValueError("missing pivot")
                sc = Q(1)/v[i]
                pivots[i] = ({k:a*sc for k,a in v.items()},{k:a*sc for k,a in c.items()})
                return
            t = -v[i]
            u,d = pivots[i]
            add(v,t,u)
            add(c,t,d)
        return {k:-a for k,a in c.items()}

    for a in range(1,p):
        for x in range(p-1):
            t = (x,a*x,1,a)
            insert(step(p,*t),t)
    mixed = step(p-1,1,0,0,1)
    add(mixed,-1,step(p-1,0,0,0,1))
    cert = insert(mixed,None)
    # Reconstruct the full signed measure on grid points without any reduction.
    measured = {}
    for (x,y,a,b),t in cert.items():
        assert (a,b) == (0,1) or (a == 1 and 0 <= b < p)
        assert min(x,y) >= 0 and max(x+p*a,y+p*b) <= 2*p*p
        add(measured,t,step(p,x,y,a,b))
    assert measured == mixed
    return len(cert),sum(map(abs,cert.values()))


if __name__ == "__main__":
    for n in range(1,8):
        m = tree(n)
        print("depth", n, "matrix size", 2**n, "normalized lower bound at least", int(1000*m), "/ 1000")
    for p in range(1,7):
        k,c = certificate(p)
        print("order", p, "pure differences", k, "sum of absolute coefficients", c)
