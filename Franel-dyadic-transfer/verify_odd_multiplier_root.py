"""Independent direct modular Franel checks for the odd-multiplier root."""
from functools import lru_cache
from math import comb
from random import Random

@lru_cache(None)
def half_row(q):
    n = 2**q - 1
    return [comb(n, j) for j in range((n + 1)//2)]

@lru_cache(None)
def value(q, d, k):
    m = 2**q - 3*q + 2
    e = 2**q - 1
    modulus = 1 << (e+k)
    r = 1+(d<<m)
    z = 2*sum(pow(a, r, modulus) for a in half_row(q)) % modulus
    assert z % (1<<e) == 0
    return z >> e

def main():
    rng = Random(20261208)
    checks = 0
    for q in range(3, 9):
        d = 1
        assert value(q,d,1) == 0
        for k in range(1,10):
            a,b = d,d+(1<<k)
            za,zb = value(q,a,k+1),value(q,b,k+1)
            assert {za,zb} == {0,1<<k}
            d = a if za == 0 else b
            checks += 1
        assert d%8 == 5
        for _ in range(20):
            a,b = 2*rng.randrange(512)+1,2*rng.randrange(512)+1
            k = rng.randrange(1,11)
            assert (value(q,a,k) == 0) == (a%(1<<k) == d%(1<<k))
            assert (value(q,a,k) == value(q,b,k)) == (a%(1<<k) == b%(1<<k))
            checks += 2
        print(f"q={q}: d* mod 1024 = {d}")
    print(f"{checks} independent root-lift, distance, and isometry checks passed.")

if __name__ == "__main__":
    main()
