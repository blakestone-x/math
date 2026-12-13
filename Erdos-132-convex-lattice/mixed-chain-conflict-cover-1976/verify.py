"""Auxiliary finite crossing and scalar checks; not the geometric proof."""
from itertools import combinations


def compatible(e, f):
    a, b = e
    x, y = f
    return bool(set(e) & set(f)) or a < x < b < y or x < a < y < b


def generate(E, pool):
    if not pool:
        yield E
        return
    e = pool[0]
    yield from generate(E, pool[1:])
    yield from generate(E + (e,), [f for f in pool[1:] if compatible(e, f)])


def test(v):
    vertices = set(range(v))
    forests = cycles = pivots = 0
    for E in generate((), list(combinations(range(v), 2))):
        if set().union(*E) != vertices:
            continue
        d = len(E)
        oriented = [(x, y) for x, y in E] + [(y, x+v) for x, y in E]
        rows = sorted(oriented)
        rows += [(x+v, y+v) for x, y in rows]
        assert all(rows[i+d] == (y, x+v) for i, (x, y) in enumerate(rows[:d]))
        steps = [(x-a, y-b) for (a, b), (x, y) in zip(rows, rows[1:])]
        assert set(steps) <= {(1, 0), (0, 1), (1, 1)}
        if (1, 1) in steps:
            forests += 1
            for t in range(d):
                if steps[t] != (1, 1):
                    continue
                x, y = rows[t+1]
                H = {i % v for i in range(x, y)}
                assert all((a in H) != (b in H) for a, b in E)
            continue
        cycles += 1
        assert d == v
        mates = [{y for e in E if x in e for y in e if y != x} for x in range(v)]
        core = {x for x in range(v) if len(mates[x]) >= 2}
        assert all(len(mates[x] & core) == 2 for x in core)
        assert all(mates[x] <= core for x in vertices-core)
        for p in core:
            order = [(p+s) % v for s in range(1, v)]
            f = [s for s, x in enumerate(order) if x in mates[p]]
            for u, t in zip(f, f[1:]):
                assert t == u+1
                H = set(order[:t])
                assert all((a in H) != (b in H) for a, b in E if p not in (a, b))
                pivots += 1
    print("v", v, "forests", forests, "cycles", cycles, "pivot splits", pivots)


for v in range(2, 10):
    test(v)

for h in range(3, 1000):
    for a in range(h, 2*h):
        assert 2*a+5*h-2-2*((a-h+2)//3) < 17*((h+1)//2)
for J in range(1000):
    for n in range(17*J+62, 17*J+66):
        u = (n-J)//2
        s = (n-1)//2-u+1
        assert s <= J//2+1 and u >= 16*s+15
print("scalar checks passed")
