"""Exact finite tests for rare.md. Python 3.10+, no packages."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod


# Work at a fixed encoded vector list. Translations permute the local
# alphabets, so every choice of that list gives the same lower tree.
PRIMES = (29, 17, 13)
T = len(PRIMES)
W = 6
D = 2


def tree(indices, free, other, selectors=T):
    """Each selector activates one index, all remaining selected widths are other."""
    leaves = set()
    for label in range(selectors):
        j = indices[label % len(indices)]
        choices = [free if i == j else range(other if i in indices else 1)
                   for i in range(T)]
        leaves.update((label,) + row for row in product(*choices))
    return leaves


def atom_width(leaves):
    out = []
    for i in range(len(next(iter(leaves)))):
        counts = defaultdict(Counter)
        for row in leaves:
            counts[row[:i]][row[i]] += 1
        atom = max(F(max(hist.values()), sum(hist.values())) for hist in counts.values())
        width = max(map(len, counts.values()))
        out.append((atom, width))
    return out


S = tree(range(T), range(W), 1)


def compare(mask):
    laws = atom_width(mask)
    assert all(v*w <= D for v, w in laws)
    c = F(len(mask & S), len(S))
    ratio = F(len(mask), len(S))
    widths = [min(W, w) for _, w in laws[1:]]
    assert c <= F(sum(widths), T*W)
    assert c/ratio <= F(W, D)*prod(min(1, F(D, w)) for w in widths)
    if c:
        exponent = T*(c*W-D)/(W-D)-1
        assert (ratio/c)**exponent.denominator >= F(W, D)**exponent.numerator
    return c, ratio


def exhaustive():
    # All nonempty subsets of a two-level toy alphabet with four values.
    # Use a two-symbol selector, two labels per free coordinate and binary
    # output coordinates. Check both one-sided overlap inequalities.
    universe = list(product(range(2), repeat=3))
    target = {row for row in universe if row[2-row[0]] == 0}
    checked = 0
    for code in range(1, 1 << len(universe)):
        mask = {row for i, row in enumerate(universe) if code >> i & 1}
        laws = atom_width(mask)[1:]
        if max(v*w for v, w in laws) > F(3, 2):
            continue
        c = F(len(mask & target), len(target))
        b = F(len(mask), len(target))
        widths = [w for _, w in laws]
        assert c <= F(sum(widths), 4)
        assert c/b <= F(4, 3)*prod(min(1, F(3, 2*w)) for w in widths)
        if c:
            exponent = 2*(4*c - 3) - 1
            assert (b/c)**exponent.denominator >= F(4, 3)**exponent.numerator
        checked += 1
    return checked


def run():
    for p in PRIMES:
        assert len({r*r % p for r in range(W)}) == W
        for r in range(W):
            images = {((x+r) % p, (y+r*r) % p) for x, y in product(range(p), repeat=2)}
            assert len(images) == p*p
    assert atom_width(S) == [(F(1, T), T)] + [(F(1), W)]*T
    print("Toy selector count, free width, old bound:", T, W, D)
    print("Free-vector lists factored out:", prod(p*p for p in PRIMES))
    for h in range(1, T+1):
        c, ratio = compare(tree(range(h), range(W), W//D, selectors=h))
        assert c == F(h, T) and ratio == c*(W//D)**(h-1)
        print("Selected indices, overlap, size ratio:", h, c, ratio)
    union = set()
    for start in range(0, W, D):
        mask = tree(range(T), range(start, start+D), 1, selectors=T*W//D)
        assert compare(mask) == (F(D, W), 1)
        union.update(mask)
    assert S <= union
    print("Equal-size masks covering all paths:", W//D)
    print("Exhaustive competing binary trees checked:", exhaustive())

    # At R=2^(100000*k), raising to the denominator clears rational powers.
    # This checks the baseline arithmetic only. No giant primes are required.
    for k in (1, 2, 3):
        R = 1 << (100000*k)
        width = 1 << (101*k)
        cap = 1 << k
        assert width**100000 == R**101 and cap**100000 == R
        assert (width//cap)**1000 == R and 2*width < R
        assert width > cap
    print("Exact scales R=2^(100000*k) for k=1,2,3 verified")


if __name__ == "__main__":
    assert __debug__
    run()
