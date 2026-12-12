"""Independent exact checks for Narayana Hankel immanants. Python 3.10+."""
from collections import Counter
from functools import cache
from itertools import combinations_with_replacement, permutations, product
from math import comb, factorial, prod


def require(ok, *info):
    if not ok:
        raise ArithmeticError(*info)


@cache
def perms(k):
    return tuple(permutations(range(k)))


def coeffs(X,I,J):
    return {w: prod(X[i][J[w[a]]] for a,i in enumerate(I)) for w in perms(len(I))}


def convolve(A,B):
    out = Counter()
    for v,a in A.items():
        for u,b in B.items():
            out[tuple(v[x] for x in u)] += a*b
    return out


def rule(k):
    X = [[2,-3],[-1,5],[3,1]]
    Y = [[-1,3,5],[7,4,-2]]
    Z = [[sum(X[i][j]*Y[j][l] for j in range(2)) for l in range(3)] for i in range(3)]
    ranges = list(combinations_with_replacement(range(3),k))
    # Include both repeated and nonrepeated slots.
    picks = sorted(set(ranges[::max(1,len(ranges)//6)] + [ranges[-1]]))
    product_count = prepend_count = 0
    opposite_failed = False
    for I,J in product(picks,repeat=2):
        want = coeffs(Z,I,J)
        got = Counter()
        other = Counter()
        for K in combinations_with_replacement(range(2),k):
            A, B = coeffs(X,I,K), coeffs(Y,K,J)
            a = comb(k,K.count(0))  # k! / product of multiplicity factorials
            for w,m in convolve(B,A).items():
                got[w] += a*m
            for w,m in convolve(A,B).items():
                other[w] += a*m
        require(all(got[w] == factorial(k)*want[w] for w in want), k,I,J)
        opposite_failed |= other != got
        product_count += 1
    if k >= 3:
        require(opposite_failed, "opposite order gave same answers")
    T = [[1,0,0]] + Y
    for I,J in product(ranges,repeat=2):
        want = coeffs(T,I,J)
        a,b = I.count(0), J.count(0)
        if a > b:
            require(not any(want.values()), I, J)
        else:
            S = {v+tuple(range(b,k)): 1 for v in perms(b)}
            G = {tuple(range(a))+tuple(j+a for j in u): x for u,x in
                 coeffs(Y,tuple(i-1 for i in I[a:]),J[a:]).items()}
            got = convolve(S,G)
            require(all(got[w] == factorial(b-a)*want[w] for w in want), k,I,J)
        prepend_count += 1
    return product_count, prepend_count


@cache
def partitions(k,cap):
    if k == 0:
        return ((),)
    return tuple((x,)+p for x in range(1,min(k,cap)+1)
                 for p in partitions(k-x,x))


@cache
def cells(lam):
    return frozenset((i,j) for i,a in enumerate(lam) for j in range(a))


@cache
def irreducible(lam,cyc):
    # Murnaghan--Nakayama, removing each connected skew rim strip.
    if not cyc:
        return int(not lam)
    total = 0
    r = sum(lam)-cyc[0]
    for mu in partitions(r,r):
        if not cells(mu) <= cells(lam):
            continue
        strip = cells(lam)-cells(mu)
        if any((i+1,j) in strip and (i,j+1) in strip and (i+1,j+1) in strip
               for i,j in strip):
            continue
        seen = {min(strip)}
        while True:
            grown = seen | {(x,y) for i,j in seen for x,y in
                     [(i,j+1),(i,j-1),(i+1,j),(i-1,j)] if (x,y) in strip}
            if grown == seen:
                break
            seen = grown
        if seen == strip:
            total += (-1)**(len({x for x,y in strip})-1)*irreducible(mu,cyc[1:])
    return total


@cache
def cycle(w):
    rest = set(w)
    lengths = []
    while rest:
        i = min(rest)
        m = 0
        while i in rest:
            rest.remove(i)
            m += 1
            i = w[i]
        lengths.append(m)
    return tuple(sorted(lengths,reverse=True))


def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c


def add(p,q,s):
    for i,x in enumerate(q):
        p[i] += s*x


def narayana(n):
    return [comb(n,j)**2 for j in range(n+1)]


def moments(N):
    states = [[1]]
    for n in range(N):
        nxt = [[0]*(n+2) for _ in range(n+2)]
        for i,p in enumerate(states):
            add(nxt[i],p,1)
            add(nxt[i],[0]+p,1)
            add(nxt[i+1],p,1)
            if i:
                add(nxt[i-1],[0]+p,1+int(i==1))
        states = nxt
        require(states[0] == narayana(n+1), n+1)


def hankel(I,J):
    k = len(I)
    width = 1+sum(I)+sum(J)
    grouped = {}
    for w in perms(k):
        p = [1]
        for a,i in enumerate(I):
            p = mul(p,narayana(i+J[w[a]]))
        add(grouped.setdefault(cycle(w), [0]*width), p, 1)
    det = [0]*width
    for c,p in grouped.items():
        add(det,p,(-1)**(k-len(c)))
    require(min(det) >= 0, I,J)
    for lam in partitions(k,k):
        dim = irreducible(lam,(1,)*k)
        diff = [-dim*a for a in det]
        for c,p in grouped.items():
            add(diff,p,irreducible(lam,c))
        require(dim > 0 and min(diff) >= 0, I,J,lam,diff)
    return len(partitions(k,k))


if __name__ == "__main__":
    total = [rule(k) for k in range(1,6)]
    print("Product and first-row identity cases", *map(sum, zip(*total)))
    moments(50)
    print("Production moments through n=50 agree with binomial squares.")
    count = 0
    for k in range(1,8):
        cases = [(tuple(range(k)),tuple(1+i+i//2 for i in range(k))),
                 (tuple((i+1)//2 for i in range(k)),tuple((i+2)//3 for i in range(k))),
                 (tuple(i+i//2 for i in range(k)),tuple(i//2 for i in range(k)))]
        for I,J in cases:
            count += hankel(I,J)
    print("Shape/list checks through order seven", count)
