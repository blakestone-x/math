from collections import Counter
from itertools import combinations

n = 3
mask = (1 << n) - 1
supp = {0, 1, 2, 6, 10, 11, 14, 20, 25, 26, 29,
        34, 36, 39, 43, 50, 53, 55, 58}
m = {v: (2 if v == 0 else 1) for v in supp}
assert len(supp) == 19 and sum(m.values()) == 20

def sign(v):
    a, b = v & mask, v >> n
    return (-1)**((a & b).bit_count() % 2)

def symp(v, w):
    a, b = v & mask, v >> n
    c, d = w & mask, w >> n
    return ((a & d).bit_count() + (b & c).bit_count()) % 2

numerators = [sum(sign(v ^ w) * z for v, z in m.items())
              for w in range(1 << (2*n))]
assert Counter(numerators) == {0: 45, 8: 18, 16: 1}
assert all((v ^ w) not in supp or symp(v, w) == 1
           for v, w in combinations(sorted(supp - {0}), 2))
print("PASS: normalized rational PPT law, no supported isotropic plane through 0")
