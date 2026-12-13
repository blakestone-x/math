"""Exact angular arithmetic. No floating-point or nonstandard dependencies."""
from itertools import combinations


def bound(g):
    return 3*g + (g > 0 and g % 2 == 0)


def long_steps(m):
    return m//2 - m//6


for g in range(1, 100001):
    m = bound(g)
    assert m >= 3 and long_steps(m) == g
    assert 6*(m//6 + 1) > m >= 6*(m//6)
print("regular examples", 100000)

for m in range(3, 200002, 2):
    g = long_steps(m)
    assert m <= 3*g+1
    assert (m == 3*g+1) == (m % 6 == 1)
print("odd grid sizes", 100000)

trials = equal = 0
for m in range(3, 17):
    for mask in range(1, 1 << m):
        vertices = [i for i in range(m) if mask & (1 << i)]
        steps, high = set(), set()
        for i, j in combinations(vertices, 2):
            h = min(j-i, m-j+i)
            if 6*h > m:
                steps.add(h)
                high.update((i, j))
        g = len(steps)
        assert len(high) <= bound(g)
        if len(high) == 3*g + 1:
            assert g % 2 == 0
            assert set(vertices) == high
            cycle = vertices[1:] + [vertices[0]+m]
            assert all((j-i)*len(high) == m for i, j in zip(vertices, cycle))
            equal += 1
        trials += 1
print("subsets", trials, "equality cases", equal)
