"""Finite examples for cube-root.md. All counts use the standard library."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import factorial, log


def supports():
    primes = (2, 3, 5, 7)
    tests = 0
    for j, h in ((1, 2), (2, 2), (3, 1)):
        # Surviving unordered supports, their ordered slot representations,
        # and distinct restricted-growth patterns after removing prime names.
        m = 2*h*j
        def ordered_count(rows):
            counts = Counter()
            patterns = set()
            for blocks in product(rows, repeat=2*h):
                flat = sum(blocks, ())
                multiplicity = Counter(flat)
                if min(multiplicity.values()) >= 2:
                    counts[len(multiplicity)] += 1
                    names = {}
                    patterns.add(tuple(names.setdefault(p, len(names)) for p in flat))
            return counts, patterns
        sets, _ = ordered_count(combinations(primes, j))
        slots, patterns = ordered_count(permutations(primes, j))
        for k in slots:
            assert slots[k] == sets[k]*factorial(j)**(2*h)
            n = sum(max(u)+1 == k for u in patterns)
            assert slots[k] == n*factorial(4)//factorial(4-k)
            assert n*factorial(k) <= k**m
            tests += n
    print("surviving slot patterns", tests)


def local_kernel(a, b):
    p = len(a)
    scale = Q(p-1, p)

    def clip(v):
        return min(1, scale/(1-v)) if v < 1 else 1

    kernel = [[int(i != j)*clip(b[i])*clip(a[j])/scale
               for j in range(p)] for i in range(p)]
    assert all(sum(b[j]*row[j] for j in range(p)) <= 1 for row in kernel)
    assert all(sum(a[i]*kernel[i][j] for i in range(p)) <= 1 for j in range(p))
    return kernel


def centered():
    # Conditional, not necessarily identical, laws on the two inputs.
    a = list(map(Q, ("1/5", "1/5", "1/4", "1/5", "3/20")))
    b = a[2:]+a[:2]
    kernel = local_kernel(a, b)
    ones = [1]*5
    def excess(f, g):
        return sum(a[i]*b[j]*(kernel[i][j]-1)*f[i]*g[j]
                   for i, j in product(range(5), repeat=2))

    loss = -excess(ones, ones)
    row = max(sum(b[j]*abs(k-1) for j, k in enumerate(r)) for r in kernel)
    col = max(sum(a[i]*abs(kernel[i][j]-1) for i in range(5)) for j in range(5))
    tested = 0
    for i, j, t, u in product(range(5), range(5), range(5), range(5)):
        f = [1+Q(t, 4)*(int(i == k)/a[k]-1) for k in range(5)]
        g = [1+Q(u, 4)*(int(j == k)/b[k]-1) for k in range(5)]
        df, dg = [v-1 for v in f], [v-1 for v in g]
        fx = sum(v*abs(z) for v, z in zip(a, df))
        gy = sum(v*abs(z) for v, z in zip(b, dg))
        assert excess(f, g) <= loss + excess(df, dg)
        assert excess(df, dg) <= Q(2, 5)*fx*gy + row*fx + col*gy
        tested += 1
    print("conditional kernel comparisons", tested, "mean deficit", loss)


def refinement():
    # A coarse label c hides the piece i. The intermediate data reveal the
    # high digit j. Only at the fine stage do we see the low digit k.
    masses = {(c, i, j, k): (1 + (c+2*i+4*j+3*k) % 6) *
              (1 + 14*(j == c) + 80*(i == k == j))
              for c, i, j, k in product(range(3), range(2), range(5), range(4))}
    def marginal(depth):
        out = Counter()
        for x, v in masses.items():
            out[x[:depth]] += v
        return out

    label, coarse, mid = (marginal(d) for d in (1, 2, 3))
    total = sum(masses.values())
    joint_kl = high_kl = low_kl = 0
    kept_joint, kept_low = Counter(), Counter()
    removed = Counter()
    for x, v in masses.items():
        joint_lr = Q(20*v, coarse[x[:2]])
        high_lr = Q(5*mid[x[:3]], coarse[x[:2]])
        low_lr = Q(4*v, mid[x[:3]])
        assert joint_lr == high_lr*low_lr
        joint_kl += v*log(joint_lr)/total
        high_kl += v*log(high_lr)/total
        low_kl += v*log(low_lr)/total
        if joint_lr > 7 or low_lr > 2:
            removed[joint_lr > 7, low_lr > 2] += v
            continue
        c, _, j, k = x
        kept_joint[c, j, k] += v
        kept_low[c, k] += v
    assert abs(joint_kl - high_kl - low_kl) < 1e-10
    assert all(20*v <= 7*label[c,] for (c, j, k), v in kept_joint.items())
    assert all(4*v <= 2*label[c,] for (c, k), v in kept_low.items())
    assert sum(removed.values()) + sum(kept_low.values()) == total
    assert len(removed) >= 2 and kept_joint
    print("joint, high, low entropy increments", *(f"{x:.6f}" for x in
          (joint_kl, high_kl, low_kl)))
    print("trimming counts by likelihood cut", sorted(removed.items()))


if __name__ == "__main__":
    supports()
    centered()
    refinement()
