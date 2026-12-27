"""Finite combinatorial checks only. The existence arguments are in the manuscript."""
from itertools import product
from fractions import Fraction as F

for length in range(1, 15):
    N = 1 << length
    def D(t):
        return 2*(t % N)-(N-1)
    def sign(t):
        return 1 if t % N == N-1 else -1
    for t in range(N):
        assert D(-1-t) == -D(t)
        assert sign(-2-t) == sign(t)
        assert 1+D(t) == sign(t)*(1+D(-2-t))
print("Reflection, sign and density identities passed through 14 bits")

for B in range(2, 6):
    for m in range(1, 16//B+1):
        # Truncate at m blocks. The missing sign has conditional mean zero.
        n = B*m
        def value(z):
            for i in range(0, n, B):
                if min(z[i:i+B]) == max(z[i:i+B]):
                    return z[i]
            return 0
        vals = {z: value(z) for z in product((-1, 1), repeat=n)}
        p = 1-F(2, 2**B)
        for k in range(n):
            assert F(sum(z[k]*v for z,v in vals.items()), len(vals)) == (1-p)*p**(k//B)
            for z,v in vals.items():
                zz = (*z[:k], -z[k], *z[k+1:])
                assert (v-vals[zz])*z[k] >= 0
print("All monotonicity and bias identities passed for block sizes 2 to 5 through 16 signs")

for m in range(2, 9):
    weights = [F((-1)**j, 2**(j+1)) for j in range(m)]
    for i in range(m):
        vals = [sum(a*b for a,b in zip(weights[i:], z)) for z in product((-1,1),repeat=m-i)]
        b2 = sum(a*a for a in weights[i:])
        assert sum(v*v for v in vals) == len(vals)*b2
        assert sum(v**4 for v in vals) <= 3*len(vals)*b2*b2
        assert 3*(sum(abs(v) for v in vals)/len(vals))**2 >= b2
print("Block sign test and moment bounds passed for signed dyadic weights through 8 sites")
