"""Exact sign tests for the limiting particle and heat matrix."""
from fractions import Fraction as Q
from itertools import combinations, permutations

if not __debug__:
    raise RuntimeError("Enable assertions")


def circuits():
    for size in (2, 3, 4):
        for group in combinations(range(4), size):
            for rest in permutations(group[1:]):
                yield (group[0],)+rest


def connected(pair):
    reached = {2, 3}
    for _ in range(2):
        for path in pair:
            if reached.intersection(path):
                reached.update(path)
    return len(reached) == 4


def matrix(pair, seed):
    # Probe labels 0,1 and lead labels 2,3. Uniform positive mass
    # on an interval, with a nonnegative second-moment remainder.
    rows = [[Q(0) for _ in range(4)] for _ in range(4)]
    for n, path in enumerate(pair):
        mass = Q(seed+1+n, seed+4)
        center = Q(3*path[-1]-5*path[0]+seed, 3)
        variance = Q(1, 12*(seed+n+1)**2)
        moments = mass, mass*center, mass*(center**2+variance+n)
        for i, j in zip(path, path[-1:]+path[:-1]):
            if i < 2:
                for a in range(2):
                    for b in range(2):
                        val = moments[a+b]
                        rows[2*a+i][2*b+i] += val
                        if j < 2:
                            rows[2*a+i][2*b+j] -= val
    return rows


def eliminate(m, pivot):
    assert m[pivot][pivot] > 0
    remaining = [k for k in range(len(m)) if k != pivot]
    return [[m[i][j]-m[i][pivot]*m[pivot][j]/m[pivot][pivot]
             for j in remaining] for i in remaining]


def verify(m):
    s = [[m[i][j]+m[j][i] for j in range(len(m))] for i in range(len(m))]
    while s:
        s = eliminate(s, 0)
    if len(m) == 1:
        return 1
    return 1+sum(verify(eliminate(m, i)) for i in range(len(m)))


paths = list(circuits())
cases = checks = asymmetric = 0
for pair in combinations(paths, 2):
    if not connected(pair):
        continue
    for seed in (0, 1, 4, 15):
        m = matrix(pair, seed)
        asymmetric += any(m[i][j] != m[j][i] for i in range(4) for j in range(i))
        cases += 1
        checks += verify(m)
print("simple directed cycles", len(paths))
print("grounded examples", cases, "asymmetric", asymmetric)
print("positive symmetric parts including ordered Schur eliminations", checks)
assert 0 < asymmetric < cases and checks == 41*cases
