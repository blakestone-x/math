"""Exact optimization over angular label graphs in Theorem B.
Standard library only. Run python3 -IB verify.py.
"""
from itertools import product

def profile(loads, edges, caps=None):
    if caps is None:
        caps = [6] * len(edges)
    assert len(edges) == len(caps)
    costs = {}
    count = 0
    for counts in product(*(range(1+c) for c in caps)):
        count += 1
        d = list(loads)
        for (i, j), c in zip(edges, counts):
            d[i] += c
            d[j] += c
        assert all(0 <= x <= 12 for x in d)
        value = sum(x*(12-x) for x in d)
        size = sum(counts)
        costs[size] = min(costs.get(size, value), value)
    assert set(costs) == set(range(sum(caps)+1))
    return costs, count

def path(k):
    return [(i, i+1) for i in range(k)]

def combine(left, right):
    result = {}
    for i, x in left.items():
        for j, y in right.items():
            r = (i+j) % 36
            result[r] = min(result.get(r, x+y), x+y)
    return result

C, c = profile([0]*6, path(5)+[(5, 0)])
Z, z = profile([0]*4, path(3))
H, h = profile([0]*3, [(0,0), (0,1), (1,2), (2,2)], [3,6,6,3])
P, p = profile([3,0,0,0,3], path(4))
J, j = profile([3,0], path(1))
J = {k:v+36 for k,v in J.items()}
print('Assignments C Z H P J:', c, z, h, p, j)
assert C[0] == C[36] == 0
assert min(C[k] for k in range(1,36)) == 22
assert all(C[k] >= 40 for k in range(2,35))
assert min(P.values()) == 54 and min(J.values()) == 63
# For two partial C orbits, a strictly better C assignment with
# the same size mod 36 always exists.
for i in range(1,36):
    for k in range(1,36):
        assert C[(i+k)%36] < C[i]+C[k]
C.pop(36)
A = combine(combine(combine(combine({6:0}, H), P), Z), C)
B = combine(combine(combine({6:0}, H), J), C)
assert len(A) == len(B) == 36
assert all(A[r] < B[r] for r in range(36))
for name, table in [('ordinary T', A), ('T=1', B)]:
    print(name)
    for i in (0,12,24):
        print(i, 'to', i+11, [table[j] for j in range(i,i+12)])
assert max(A.values()) == 100
assert [r for r in range(36) if A[r] == 54] == [6,12,24,30]
print('All 36 ordinary minima are strictly better than T=1.')
