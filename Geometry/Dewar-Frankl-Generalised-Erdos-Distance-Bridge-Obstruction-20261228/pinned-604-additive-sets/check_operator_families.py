"""Small exact illustrations of operator-families.md, Python 3.10+."""
from collections import Counter, deque
from fractions import Fraction as Q
from itertools import product


def common_field():
    # Basis indexed by squarefree products of sqrt(2), sqrt(3), sqrt(5).
    # Multiplication by one of the three roots permutes basis directions
    # by toggling its bit. Its nonzero rational factors do not affect ranks.
    seen = Counter()
    equality = Counter()
    for subset in range(1, 1 << 8):
        V = {j for j in range(8) if subset & (1 << j)}
        defects = [len({x ^ bit for x in V}-V) for bit in (1, 2, 4)]
        m = sum(bool(z) for z in defects)
        seen[m] += 1
        if m:
            assert all(z == 0 or z >= 2**(3-m) for z in defects)
            assert sum(defects) >= m*2**(3-m) >= 3
            equality[m] += sum(defects) == m*2**(3-m)
        else:
            assert len(V) == 8
    assert set(seen) == {0, 1, 2, 3} and all(equality[m] for m in (1, 2, 3))
    print("field degree 8: (failed generators, spaces, exact lower bound) =",
          [(m, seen[m], equality[m]) for m in range(4)])


def root_products():
    # Distinct pin and target progressions. Only the root has unit step.
    scales = {0: Q(1), 1: Q(17), 2: Q(-101, 7),
              3: Q(1, 19), 4: Q(53, 11), 5: Q(41)}
    n = 20
    sets = {i: {Q(i*i, 13)+s*x for x in range(n)} for i, s in scales.items()}
    # Ordered (target, pin) edges, with a multiplier and its reciprocal.
    edges = [(3, 0, Q(1)), (4, 0, Q(1)), (3, 1, Q(1)),
             (4, 2, Q(1)), (5, 1, Q(1)), (5, 2, Q(3, 2)),
             (3, 2, Q(-2)), (4, 1, Q(4, 3))]
    neighbors = {i: [] for i in scales}
    labels = []
    for t, p, g in edges:
        label = g*scales[p]/scales[t]
        labels.append((t, p, label))
        neighbors[t].append((p, label))
        neighbors[p].append((t, 1/label))
        assert len({x+label*y for x in sets[p] for y in sets[t]}) <= 7*n
    path = {0: Q(1)}
    todo = deque([0])
    while todo:
        i = todo.popleft()
        for j, mu in neighbors[i]:
            if j not in path:
                path[j] = mu*path[i]
                todo.append(j)
    assert path.keys() == sets.keys()
    normalized = set()
    for t, p, label in labels:
        lam = label*path[t]/path[p]
        normalized.add(lam)
        assert len({x+lam*y for x in sets[0] for y in sets[0]}) <= 20*n
    assert len(normalized) > 1
    print("rooted graph: raw distinct labels =", len({e[2] for e in labels}),
          "closed products =", sorted(map(str, normalized)))


def common_lattice():
    # Gaussian integer lattice in the archimedean disk, lambda=(-3+2i)/6.
    # Both lambda and -1-lambda have denominator ideal (6).
    R = 8
    disk = [(a, b) for a, b in product(range(-R, R+1), repeat=2)
            if a*a+b*b <= R*R]
    counts = []
    for u, v in [(-3, 2), (-3, -2)]:
        image = {(6*x+u*a-v*b, 6*y+v*a+u*b)
                 for x, y in disk for a, b in disk}
        # The embedding multiplied by six has disk radius at most
        # R*(6+sqrt(u^2+v^2)); check without floating-point arithmetic.
        for x, y in image:
            lhs = x*x+y*y-R*R*(36+u*u+v*v)
            assert lhs <= 0 or lhs*lhs <= 144*R**4*(u*u+v*v)
        counts.append(len(image))
    print(f"common lattice: |A|={len(disk)}, two sumset sizes={counts}")


if __name__ == "__main__":
    common_field()
    root_products()
    common_lattice()
