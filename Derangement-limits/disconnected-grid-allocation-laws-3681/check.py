from collections import Counter
from itertools import product
from math import comb
from fractions import Fraction

sigma = (2, 4, 1, 3)

def weak_compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for rest in weak_compositions(n - i, k - 1):
                yield (i,) + rest

def inflate(sizes, negative):
    perm = []
    for i, s in enumerate(sizes):
        v = sum(sizes[j] for j in range(4) if sigma[j] < sigma[i])
        perm.extend(range(v+s, v, -1) if negative[i] else range(v+1, v+s+1))
    return tuple(perm)

def offsets(sizes, negative):
    k = 0
    for i, s in enumerate(sizes):
        if not s:
            continue
        L = sum(sizes[:i])
        V = sum(sizes[j] for j in range(4) if sigma[j] < sigma[i])
        if negative[i]:
            k += abs(L - V) <= s - 1 and (L + V + s) % 2 == 1
        else:
            k += s if L == V else 0
    return k

def parities(e):
    return [p for p in product(range(2), repeat=4) if sum(p) % 2 == e]

def predicted(e):
    weights = [Fraction(1, 2), Fraction(1, 4), Fraction(1, 4), Fraction(1, 2)]
    pairs = {(0,1): Fraction(1, 6), (0,3): Fraction(1, 4), (2,3): Fraction(1, 6)}
    bits = [(a+c, b+c+d, a+b+c, b+d) for a,b,c,d in parities(e)]
    mean = sum(w*Fraction(sum(z[i]%2 for z in bits),8) for i,w in enumerate(weights))
    p2 = sum(w*Fraction(sum(z[i]%2 and z[j]%2 for z in bits),8) for (i,j),w in pairs.items())
    return (1 - mean + p2, mean - 2*p2, p2)

assert predicted(0) == (Fraction(11,24), Fraction(1,3), Fraction(5,24))
assert predicted(1) == (Fraction(1,3), Fraction(7,12), Fraction(1,12))
for n in range(1,18):
    for negative in product((False, True), repeat=4):
        full = set()
        whole = set()
        for sizes in weak_compositions(n,4):
            pi = inflate(sizes, negative)
            assert sorted(pi) == list(range(1,n+1))
            assert offsets(sizes,negative) == sum(i==v for i,v in enumerate(pi,1))
            whole.add(pi)
            if all(sizes):
                assert pi not in full
                full.add(pi)
        assert len(full) == comb(n-1,3)
        if all(negative):
            assert len(whole) == 1+(n-1)+2*comb(n-1,2)+comb(n-1,3)
print("All 16 signings through n=17; exact count, uniqueness, offsets and parity constants pass.")
for n in (100,101,200,201):
    counts = Counter(offsets(tuple(x+1 for x in t),(True,)*4) for t in weak_compositions(n-4,4))
    print(n, [round(float(Fraction(counts[i],comb(n-1,3))),5) for i in range(3)])
