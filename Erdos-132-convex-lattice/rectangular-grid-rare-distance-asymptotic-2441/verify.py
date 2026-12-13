"""Finite diagnostics only; integer/rational arithmetic, no fitted constants."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt


def pair_counts(m, n):
    G = list(product(range(m), range(n)))
    return Counter((x-a)**2+(y-b)**2 for (x,y),(a,b) in combinations(G,2))


def representations(X):
    R = defaultdict(list)
    M = isqrt(X)
    for x, y in product(range(-M,M+1), repeat=2):
        s = x*x+y*y
        if 0 < s <= X:
            R[s].append((x,y))
    return R


def orbit_count(s):
    """Gaussian-prime-factor formula; zero when not representable."""
    n, p, r = s, 2, 1
    while p*p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if p % 4 == 1:
            r *= e+1
        if p % 4 == 3 and e % 2:
            return 0
        p += 1
    if n % 4 == 3:
        return 0
    if n > 1 and n % 4 == 1:
        r *= 2
    return r


def harmonic(Z, s, k):
    """Signed normalized mean e^(4ik theta) over Z; imaginary sum vanishes."""
    if not Z:
        return F(0)
    re = im = 0
    for x,y in Z:
        a,b = 1,0
        for _ in range(4*k):
            a,b = a*x-b*y, a*y+b*x
        re += a
        im += b
    assert im == 0
    return F(re, len(Z)*s**(2*k))


X = 4096
R = representations(X)
r = {s:orbit_count(s) for s in range(1,X+1)}
assert all(len(R[s]) == 4*r[s] for s in range(1,X+1))
print("Gaussian orbit counts", X, "representable", sum(v > 0 for v in r.values()))

multiplicative = split_tests = 0
A = {}
for k in (1,2,3,4):
    A[k] = {s:harmonic(R[s],s,k) for s in range(1,X+1)}
    assert all(abs(v) <= 1 for v in A[k].values())
    for i in range(1,X+1):
        for j in range(1,X//i+1):
            if gcd(i,j) == 1:
                assert r[i*j] == r[i]*r[j]
                assert A[k][i*j] == A[k][i]*A[k][j]
                multiplicative += 1
for p in range(5,X+1,4):
    if all(p % d for d in range(2,isqrt(p)+1)):
        for k in (1,2):
            assert A[2*k][p] == 2*A[k][p]**2-1
            assert 4*abs(A[k][p]) <= 3+A[2*k][p]
            split_tests += 1
print("coprime harmonic products", multiplicative, "split-prime guards", split_tests)

boxes = labels = positive = zero = 0
for m,n in product(range(2,17), repeat=2):
    N = m*n
    X0 = m*m+n*n
    H = pair_counts(m,n)
    assert sum(H.values()) == N*(N-1)//2
    for s in range(1,X0+1):
        mass = sum(max(m-abs(x),0)*max(n-abs(y),0) for x,y in R[s])
        assert mass == 2*H[s]
        if r[s]:
            average = F(mass,4*r[s]*N)
            assert 2*r[s]*average == F(H[s],N)
            labels += 1
            positive += H[s] > 0
            zero += H[s] == 0
    # Exact discrete layer-cake comparison, accounting for threshold ties.
    rare = [v for v in H.values() if v <= N]
    assert sum(rare) == sum(sum(v > j for v in rare) for j in range(N))
    boxes += 1
print("integer rectangles", boxes, "representable squared lengths", labels,
      "realized", positive, "not realized", zero)

# The leading corner polynomial is (v-lo)*(hi-v). Its integral is width^3/6.
corners = 0
for m,n in product(range(1,31), repeat=2):
    b = F(n,m)
    B = b+1/b
    assert (m*m+n*n)/B == m*n
    for u in (F(1,100),F(1,1000)):
        lo,hi = -u/(2*b), b*u/2
        width = hi-lo
        assert width == B*u/2
        assert (u/2+b*lo) == 0 and (u/2-hi/b) == 0
        def antiderivative(v):
            return -v**3/3+(hi+lo)*v*v/2-lo*hi*v
        integral = antiderivative(hi)-antiderivative(lo)
        assert integral == width**3/6
        # pi times the leading normalized multiplicity divided by r:
        # factor 2 for unordered Gaussian orbit size, 4 quadrants over 2*pi.
        assert 4*integral == B**3*u**3/12
        corners += 1
print("rational corner checks", corners)

# All exponents compared by rational cubes; a^3=1/16.
assert F(3,8)**3 < F(1,16) < F(2,5)**3
assert F(1,32) < F(1,16)
assert 1-F(3,8) < F(4,5) < 1
assert 2-F(3,8) < F(7,4)
assert 2*F(4,5) < 2
assert 1-1/(1+F(1,3)) == F(1,4)
print("exponent and layer-cake guards passed")
