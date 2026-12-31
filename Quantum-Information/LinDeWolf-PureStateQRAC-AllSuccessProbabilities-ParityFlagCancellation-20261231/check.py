"""Exact finite checks of the combinatorial labels and parameter arithmetic."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict

# Coherent omitted-coordinate vector, up to a common normalization.
parity_coefficients = 0
for L in range(2, 11):
    coeff = defaultdict(int)
    for r in product((-1, 1), repeat=L):
        parity = (-1) ** r.count(-1)
        for i in range(L):
            coeff[(i, r[:i] + r[i+1:])] += parity
    assert len(coeff) == L * 2**(L-1)
    assert all(v == 0 for v in coeff.values())
    parity_coefficients += len(coeff)

# Explicit greedy parallel-edge packing.
pairs = 0
for k in range(3, 17):
    d = 2**(k//2)
    if 2**(k-1) < k*d:
        continue
    occupied = set()
    for j in range(k):
        selected = 0
        for x in range(2**k):
            if x & (1<<j):
                continue
            y = x | (1<<j)
            if x not in occupied and y not in occupied:
                occupied.update((x,y))
                selected += 1
                if selected == d//2:
                    break
        assert selected == d//2
    assert len(occupied)==k*d
    pairs += k*d//2

def ceil(x):
    return -(-x.numerator // x.denominator)

print("parity coefficients", parity_coefficients)
print("packed disjoint designated pairs", pairs)
print("p, k, L, n, m")
# Verify t<b^2 by squaring the positive inequality w/sqrt(k)<w-b(1-b).
for p in map(F, ["0.51","0.6","0.75","0.85","0.95","0.99"]):
    b = 2*p-1
    w = (b*(1-b)+min(b,1-b))/2
    f = 1-w
    a = (b-w)/f
    L = max(2,ceil(f/(f-b)))
    Lp = max(2,ceil(1/(1-b)))
    k = max(16, int((w/(w-b*(1-b)))**2)+1,16*Lp**2)
    n = k+L
    N = n//Lp
    d = 2**(k//2)
    D = k*d*L*2**(L-1)+d+Lp*2**(n-N)
    m = (D-1).bit_length()
    assert 2**(k-1)>=k*d
    assert f*(1-F(1,L)) >= b
    assert 0<a<1 and f*a+w==b
    assert w*w < k*(w-b*(1-b))**2 and m<n
    print(p,k,L,n,m)
print("PASS")
