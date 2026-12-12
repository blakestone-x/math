#!/usr/bin/env python3
"""Independent coefficient and digit checks for nested constant terms."""
from collections import defaultdict
from functools import lru_cache
from math import comb


def forms(t):
    return ((2,), (2, 3), (0,), (0, 1), (0, 1, 2, 3) + tuple(range(4, t+4)),
            *( (0, 2, 3) + tuple(range(4, 4+j)) for j in range(1, t+1) ))


def literal_coefficient(t, n, exponents):
    # Multiply the (1+sum x_j) factors individually, trimming only
    # when a coordinate already exceeds the target exponent.
    poly = {(0,)*(t+4): 1}
    for factor in forms(t):
        for _ in range(n):
            nxt = defaultdict(int, poly)
            for x, c in poly.items():
                for j in factor:
                    if x[j] < exponents[j]:
                        nxt[x[:j] + (x[j]+1,) + x[j+1:]] += c
            poly = nxt
    return poly.get(tuple(exponents), 0)


@lru_cache(maxsize=None)
def kernel(n):
    weights = [comb(n, j)**2 * comb(n+j, n) for j in range(n+1)]
    diagonal = [comb(x, n) for x in range(2*n+1)]
    return [sum(weights[j] * diagonal[i+j] for j in range(n-i, n+1))
            for i in range(n+1)]


@lru_cache(maxsize=None)
def B(t, n):
    return sum(comb(n,i)**2 * comb(n+i,n)**t * Ki
               for i, Ki in enumerate(kernel(n)))


def mul_sub(a, b, p, modulus):
    out = [0]*(len(a)+p*(len(b)-1))
    for j, bj in enumerate(b):
        for i, ai in enumerate(a):
            out[i+p*j] = (out[i+p*j]+ai*bj) % modulus
    return out


def main():
    checked = 0
    for t in range(5):
        for n in range(5 if t <= 3 else 4):
            assert literal_coefficient(t, n, (n,)*(t+4)) == B(t, n)
            checked += 1
    print(f"{checked} literal multivariate coefficients equal the double sums")
    for n in range(31):
        for i, Ki in enumerate(kernel(n)):
            assert sum(comb(i,h) * comb(n+h,n)**2 * comb(2*n-i,n-h)
                       for h in range(i+1)) == Ki
    print("496 inner Whipple identities checked with integer arithmetic")
    checks = 0
    for t in range(8):
        for i in range(t+4):
            for sign in (-1, 1):
                target = [1]*(t+4)
                target[i] += sign
                assert literal_coefficient(t, 1, target) > 0
                checks += 1
    print(f"{checks} signed coordinate-unit support assertions checked")
    count = 0
    for t in range(7):
        for p in (2, 3, 5, 7, 11, 13, 17):
            for n in range(106):
                assert (B(t,n) - B(t,n%p)*B(t,n//p))%p == 0
                count += 1
    print(f"{count} exact Lucas cases checked")
    count = 0
    for t in range(5):
        for p,s in ((2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(3,3),(5,1),(5,2)):
            values = [B(t,n) for n in range(p**(s+1))]
            modulus = p**s
            left = mul_sub(values, values[:p**(s-1)], p, modulus)
            right = mul_sub(values[:p**s], values[:p**s], p, modulus)
            assert left == right
            count += 1
    print(f"{count} whole Dwork polynomial congruences checked")
    for t in range(4):
        print(f"B_{t}(0..3) =", tuple(B(t,n) for n in range(4)))


if __name__ == "__main__":
    main()
