"""Finite checks of individual steps of boxes.tex, Python 3.10+, standard library."""
from collections import Counter
from itertools import combinations, product
from math import comb, isqrt


def binomial_check():
    # Different truncations in three groups, including empty products.
    count = 0
    for ts in product(range(13), repeat=3):
        u, e = [], []
        for t, level in zip(ts, (2, 4, 6)):
            u.append(sum((-1)**j * comb(t, j) for j in range(level+1)))
            e.append(comb(t, level+1))
        upper = u[0]*u[1]*u[2]
        lower = upper - sum(e[i]*u[(i+1) % 3]*u[(i+2) % 3] for i in range(3))
        assert lower <= int(not any(ts)) <= upper
        count += 1
    return count


def roots_of_minus_one(limit):
    roots = {}
    for p in range(5, limit+1, 4):
        if any(p % j == 0 for j in range(2, isqrt(p)+1)):
            continue
        roots[p] = next(x for x in range(1, p) if x*x % p == p-1)
    return roots


def gaussian(a, b):
    # Full finite sieve, stronger exclusions than in the asymptotic proof.
    # For row c=0 use Q. For c=iy nonzero fix i -> one root modulo each
    # splitting prime once and for all, even when the row changes.
    roots = roots_of_minus_one((a-1)**2+(b-1)**2)
    keep = set()
    counts = Counter()
    for x, y in product(range(1-a, a), range(1-b, b)):
        if (x, y) == (0, 0):
            continue
        if y and any((x+r*y) % p == 0 for p, r in roots.items()):
            continue
        counts[x*x+y*y] += 1
        keep.add((x, y))
    # Up to four Gaussian units plus two extra real differences.
    assert max(counts.values()) <= 6
    return keep, max(counts.values())


def worst_cut(a, b):
    keep, _ = gaussian(a, b)
    box = list(product(range(a), range(b)))
    size = len(box)//2
    # For fixed pins choose targets of the smallest selected in-degrees.
    worst = size*size
    for pins in combinations(box, size):
        incoming = [sum((x-u, y-v) in keep for x, y in pins) for u, v in box]
        worst = min(worst, sum(sorted(incoming)[:size]))
    return worst


def cubic_check():
    # F=Q(c) for c=k times a nonreal cube root of 2. E is the splitting
    # field. At p=2 mod 3, p>3, there is one rational and one quadratic
    # factor. The three placements of the rational root among the three
    # conjugates describe the primes of E over p. Swapping the two marked
    # roots models complex conjugation on c and its conjugate.
    cases = 0
    for p in range(5, 102, 3):
        if any(p % j == 0 for j in range(2, isqrt(p)+1)):
            continue
        roots = [x for x in range(p) if x**3 % p == 2]
        assert len(roots) == 1
        u = roots[0]
        # Nonreal roots reduce to u*w and u*w^2, w^2+w+1=0.
        assert not any((x*x+x+1) % p == 0 for x in range(p))
        for k in range(-8, 9):
            if not k or k % p == 0:
                continue
            images = [(k*u % p, 0), (0, k*u % p), (-k*u % p, -k*u % p)]
            for first, second in combinations(images, 2):
                preferred = first if first[1] else second
                assert all(((x+preferred[0]) % p, preferred[1]) != (0, 0)
                           for x in range(p))
                cases += 1
    return cases


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O to enable verification.')
    print('Truncated inclusion-exclusion cases', binomial_check())
    print('Cubic residue tests', cubic_check())
    print('a b selected maximum_multiplicity')
    for a, b in [(12, 1), (27, 2), (20, 7), (14, 14), (50, 3)]:
        selected, cap = gaussian(a, b)
        print(a, b, len(selected), cap)
    print('a b min_selected_pairs_at_half_density')
    for a, b in [(6, 2), (4, 3), (4, 4)]:
        print(a, b, worst_cut(a, b))
    print('All finite checks passed. No uniform asymptotic claim is tested.')
