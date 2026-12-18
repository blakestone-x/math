# Exact bounded certificate for even Gutkin irreducibility, 4 <= n <= 100000.
# Dependencies: exact L^n mod n^2; 3628 unitary and endpoint evaluator;
# 3637 two-sided window. Logarithms seed a rigorously checked exponent only.
from math import log

LIMIT = 100_000
spf = list(range(LIMIT + 1))
for i in range(2, LIMIT + 1):
    if spf[i] == i:
        for j in range(i*i, LIMIT + 1, i):
            if spf[j] == j:
                spf[j] = i

def divisors(x, unitary=False):
    out = [1]
    while x > 1:
        p = spf[x]
        a = 0
        while x % p == 0:
            x //= p
            a += 1
        powers = [p**a] if unitary else [p**j for j in range(1,a+1)]
        out += [d*q for q in powers for d in out]
    return out

indices = leads = degrees_constants = 0
for n in range(4,LIMIT+1,2):
    candidates = [L for L in divisors(n-1,True)
                  if L>1 and L*L<n and pow(L,n,n*n)==1]
    indices += bool(candidates)
    leads += len(candidates)
    for L in candidates:
        A = L**n
        d0 = int(n*log(L)/log(n))
        t = n**d0
        while t > A:
            d0 -= 1
            t //= n
        while n*t <= A:
            d0 += 1
            t *= n
        assert t <= A < n*t
        u = pow(L,n-1,n+1)
        Cs = divisors(n//2)
        for d in range(max(2,d0-4),min(n-4,d0+1)+1):
            if d % 2: continue
            rhs = pow(2,d,n+1)
            for C in Cs:
                degrees_constants += 1
                assert C*u % (n+1) != rhs, (n,L,d,C)

assert (indices,leads,degrees_constants) == (247,254,19896)
print("247 candidate indices, 254 leads, 19,896 degree/value checks; none survive.")
