from fractions import Fraction
from itertools import product

def collisions(word):
    return sum(1 << i for i, x in enumerate(word) if word.count(x) > 1)

cases = 0
for n in range(1, 7):
    for m in range(1, 5):
        freqs = {}
        for word in product(range(m), repeat=n):
            mask = collisions(word)
            freqs[mask] = freqs.get(mask, 0) + 1
        risk = Fraction(sum(x*y for a,x in freqs.items() for b,y in freqs.items() if a & b), m**(2*n))
        bound = min(1, n*(1-Fraction(m-1,m)**(n-1))**2)
        assert risk <= bound <= min(1, Fraction(n*(n-1)**2,m*m))
        cases += 1
print(f"exact coarse-bin collision bounds: {cases}")

def step_means(n, m):
    den = 2*m*n
    result = []
    for i in range(n):
        lo, hi = 2*m*i, 2*m*(i+1)
        signed = sum((1 if j%2 == 0 else -1)*max(0,min(hi,n*(j+1))-max(lo,n*j)) for j in range(2*m))
        result.append(Fraction(signed*n, den))
    return result

cases = 0
for n in range(1, 25):
    for m in range(1, 25):
        v = step_means(n,m)
        b = sum(x*x for x in v)/n
        assert sum(v) == 0 and max(0, 1-Fraction(2*m,n)) <= b <= 1
        if m%n == 0:
            assert b == 0
        assert sum((1+x*y/2)**2 for x in v for y in v)/n**2 == 1+b*b/4
        cases += 1
print(f"exact grid energies and scale bounds: {cases}")

for t in range(1, 80):
    blocks = [(i*t+j, j*t+i) for i in range(t) for j in range(t)]
    assert set(i for i,j in blocks) == set(j for i,j in blocks) == set(range(t*t))
    assert len({(a//t,b//t) for a,b in blocks}) == t*t
print("block transpose and all coarse-cell occupancies: 79")
