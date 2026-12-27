"""Integer checks for the quadratic cube data in rs-associates.tex."""
from itertools import combinations, permutations, product
from math import prod

labels = [125,45,75,10,27,120,34,43,80]
signs = [1,-1,-1,1,-1,1,1,-1,-1]
masses = [1,4,3,1,3,2,12,3,3]
relation = [1,-1,-1,1,-1,-1,-1,2,1]
u = [37,-9,15,-9,-11,-61,-39,25]
a = [-1,-2,-1,-2,-2,-2,4, 2,2,3,4,-1,3,
     2,-2,-3,-1,0, 2,1,-2,2, 1,-2,-6, 2,5,-2]
assert len(a) == 28

def dot(x,y):
    assert len(x) == len(y)
    return sum(w*z for w,z in zip(x,y))

def det(matrix):
    n = len(matrix)
    total = 0
    for p in permutations(range(n)):
        inv = sum(i > j for i,j in combinations(p,2))
        total += (-1)**inv * prod(row[c] for row,c in zip(matrix,p))
    return total

cube = list(product((1,-1), repeat=8))
readings = [dot(a,[x*y for x,y in combinations(s,2)]) for s in cube]
rows = [cube[j] for j in labels]
assert [readings[j] for j in labels] == [24*b for b in signs]
active = {j for j,r in enumerate(readings) if abs(r) > 20}
assert active == set(labels) | {255-j for j in labels}
assert all(prod(cube[j]) == 1 for j in active)
assert sum(masses) == 32 and dot(signs,masses) == 0
assert min(abs(dot(s,u)) for s in cube) == abs(dot(cube[11],u)) == 2
assert all(dot(row,u)*m == 48*t*c
           for row,m,t,c in zip(rows,masses,signs,relation))
assert det(rows[:8]) == -256
assert all(dot(col,relation) == 0 for col in zip(*rows))
M = [[sum(m*t*s[i]*s[j] for m,t,s in zip(masses,signs,rows))
      for j in range(8)] for i in range(8)]
assert all(dot(row,u)==0 for row in M)
assert det([row[:7] for row in M[:7]]) != 0
print("All 256 cube vertices checked. Exactly 18 active signs and gap at least 1/6.")
print("Moment matrix has rank 7 and kernel line with sign gap 2. All integer checks passed.")
