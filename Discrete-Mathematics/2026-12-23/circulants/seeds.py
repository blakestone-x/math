"""Find the seven labels and replay the lift. Python 3.9+, standard library."""
from collections import Counter
from itertools import combinations, product
from random import Random

ORIGINAL = (1, 28, 29, 6, 17, 83, 85)
PRIOR = (79, 56, 52, 62, 49, 27, 45)  # cslib-frontier PR 15698


def rotate(bits, shift, w):
    return ((bits << shift) & ((1 << w) - 1)) | (bits >> (w - shift))


def extend(levels, x, w):
    """Bitsets for sums of 0,1,2,3 signed entries on different indices."""
    return [1] + [levels[k] | rotate(levels[k-1], x, w) |
                  rotate(levels[k-1], w-x, w) for k in range(1, 4)]


def search(w):
    # Normalize one representation of 0 to 1 + b - (b+1).
    # This is a search restriction and need not include every solution.
    for b in sorted(range(2, (w-1)//2), key=lambda j: abs(j-w//6)):
        base = (1, b, b+1)
        choices = [x for x in range(2, (w+1)//2) if x not in base]
        start = [1, 0, 0, 0]
        for x in base:
            start = extend(start, x, w)
        for a, c, e in combinations(choices, 3):
            levels = extend(extend(extend(start, a, w), c, w), e, w)
            for f in choices:
                if f > e and (levels[3] | rotate(levels[2], f, w)
                              | rotate(levels[2], w-f, w)) == (1 << w)-1:
                    return base + (a, c, e, f)
    raise ValueError("Restricted search found no cover")


def replay(w, labels):
    count = Counter()
    rep = {}
    for indices in combinations(range(7), 3):
        for signs in product((-1, 1), repeat=3):
            t = sum(labels[i]*s for i, s in zip(indices, signs)) % w
            rep[t] = indices, signs
            count[t] += 1
    assert len(rep) == w
    print(w, labels, "residue multiplicities", sorted(Counter(count.values()).items()))

    # Independent sample of the polynomial digit and carry identities.
    rng = Random(w)
    for t in (0, 1, 2, 50, 10**11):
        q = 360*t+1
        N = w*q**3
        G = [360**2 + 360*i*q + i*i*q*q for i in range(-3, 4)]
        for u in range(w):
            target = u + w*rng.randrange(q**3)
            support, signs = rep[u]
            direction = [G[i] for i in support]
            signed = sum(labels[i]*s for i, s in zip(support, signs))
            m = (target-signed)//w + 180*t*sum(direction)
            v = -t*(q*q+q+1)
            x = v**3*m % q**3
            a, b, c = [x//q**i % q for i in range(3)]
            I = [i-3 for i in support]

            def solve(X, Y, Z):
                out = []
                for i, j, k in (I, I[1:]+I[:1], I[2:]+I[:2]):
                    den = (i-j)*(i-k)
                    assert 360 % den == 0
                    out.append((360//den)*(j*k*X-(j+k)*Y+Z))
                return out

            raw = solve(a, 360*b, 360**2*c)
            quot = [r//q for r in raw]
            delta = solve(0, sum(quot), sum(i*r for i, r in zip(I, quot)))
            coeff = [r % q + y - 180*t for r, y in zip(raw, delta)]
            assert max(map(abs, coeff)) <= 180*t + 466560000000
            assert (signed + w*sum(r*g for r, g in zip(coeff, direction))) % N == target


if __name__ == "__main__":
    answer = search(171)
    print("First cover found", answer)
    assert answer == ORIGINAL
    replay(171, ORIGINAL)
    replay(168, PRIOR)
