"""Integer-only certificate of the weighted alphabet inequality, Python 3."""
from fractions import Fraction

m, n = 1855, 1457
k = m - n
B = 80
L = 10**12
u = Fraction(483, 1000)
M = sorted({4*i + 5*j for i in range(B//4+1) for j in range(B//5+1)
            if 4*i + 5*j <= B})
sums = sorted({a+b for a in M for b in M})


def root_floor(v, numerator, denominator):
    """Floor of L * v**(numerator/denominator), by integer comparisons."""
    target = (L**denominator * v.numerator**numerator) // v.denominator**numerator
    lo, hi = 0, L
    while hi**denominator <= target:
        hi *= 2
    while lo + 1 < hi:
        mid = (lo+hi)//2
        if mid**denominator <= target:
            lo = mid
        else:
            hi = mid
    if not (lo**denominator <= target < (lo+1)**denominator):
        raise ArithmeticError("bad root bracket")
    return lo


x = Fraction(root_floor(u, k, n), L)      # x <= u**(rho-1)
y = Fraction(root_floor(u, k, m)+1, L)    # y >= u**((rho-1)/rho)
weights = {a: int(L * u**(2*a)) for a in M}
lower = 0
for d in range(B+1):
    g = Fraction(sum(weights[a] for a in M if a+d in weights), L)
    r = root_floor(g, k, n)
    lower += int((2 if d else 1)*x**d*r)
upper = sum(int(L*y**s)+1 for s in sums)
print("alphabet, sum labels:", len(M), len(sums))
print("lower, upper, scale:", lower, upper, L)
if not lower**n * L**k > upper**m:
    raise ArithmeticError("insufficient strict margin")
print("PASS: C3e >", Fraction(m, n), "and C3a >", 2-Fraction(n, m))
