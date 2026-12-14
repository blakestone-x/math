"""Exact finite sanity checks for the seven-block support argument, Python 3.9+."""
from itertools import combinations
from math import comb


def orbit(A):
    return {tuple(sorted((a+i) % 7 for a in A)) for i in range(7)}


# Four points on a line would put their seven translates on seven distinct
# lines. At least two of the lines would share two points.
four_sets = 0
for A in combinations(range(7), 4):
    B = tuple(orbit(A))
    assert len(B) == 7
    assert any(len(set(U) & set(V)) >= 2 for U, V in combinations(B, 2))
    four_sets += 1
assert four_sets == 35 and 7*comb(4, 2) > comb(7, 2)
print("Cyclic four-point orbits checked:", four_sets)

delta = [0, 0, 0, 0, 1, 1, 2, 3]
bounds = [2*k-2*delta[k+1] for k in range(2, 7)]
assert bounds == [4, 4, 6, 6, 6]
print("One deleted block, k=2..6, rank lower bounds:", bounds)
assert all(7*(q-3) > q for q in (5, 6, 7))
assert [(q,r) for q in (5, 6, 7) for r in range(4)
        if q-r <= 2] == [(5, 3)]
two_delete = [2*k-2*int(k+2 == 7) for k in range(1, 6)]
assert min(two_delete) > 0
print("One defect, two deleted blocks, k=1..5:", two_delete)

# Integral coordinates for the hyperplane sum_i ((i+1)x_i+y_i)=0.
# Use block 0, its y-coordinate as pivot. Each generator has a unique
# free coordinate and any two use at most three blocks together.
normal = [v for i in range(7) for v in (i+1, 1)]
gens = []
for a in range(14):
    if a == 1:
        continue
    v = [0]*14
    v[a], v[1] = 1, -normal[a]
    assert sum(x*y for x,y in zip(v, normal)) == 0
    assert [j for j,x in enumerate(v) if x and j != 1] == [a]
    gens.append(v)
counts = [len({j//2 for j,(x,y) in enumerate(zip(v,w)) if x or y})
          for v in gens for w in gens]
assert len(counts) == 169 and max(counts) == 3
print("Hyperplane generator pairings:", len(counts), "maximum blocks:", max(counts))
