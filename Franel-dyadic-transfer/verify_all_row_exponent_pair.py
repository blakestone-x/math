"""Optional independent modular checks of the all-row exponent-pair law."""
import random
from math import comb

def expected_midpoint(q, e):
    return 1 << (3*q - 3 + e)

def row(q):
    length = 1 << q
    return [comb(length-1, j) for j in range(length//2)]

def verify(q, s, e, d, bins):
    r = s+(d<<e)
    midpoint = expected_midpoint(q,e)
    modulus = 2*midpoint
    residue = (2*sum(pow(b,r,modulus)-pow(b,s,modulus) for b in bins)) % modulus
    assert residue == midpoint, (q,s,e,d,residue,midpoint)

def main():
    rng = random.Random(20261208)
    count = 0
    for q in range(2, 12):
        bins = row(q)
        cases = [(1,1,1),(3,2,3),(21,13,9),(2**45+1,72,2**19+1)]
        cases += [(2*rng.randrange(1<<25)+1,rng.randrange(1,100),2*rng.randrange(1<<20)+1)
                  for _ in range(22)]
        for s,e,d in cases:
            verify(q,s,e,d,bins)
            count += 1
    print(f"{count} independent exact midpoint checks passed, q=2..11.")

if __name__ == "__main__":
    main()
