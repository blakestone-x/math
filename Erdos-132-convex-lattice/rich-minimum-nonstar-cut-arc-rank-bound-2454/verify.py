"""Exact local rank-word verification.  No numerical geometry."""
from collections import Counter
from itertools import combinations, product


def close(sides, spans):
    # Source vertices 0,...,6 go to 1,...,7.
    def known(i, j):
        i, j = sorted((i, j))
        assert 0 <= i < j <= 6
        if j-i == 1:
            return sides[i] == sides[i+1]
        if j-i == 2:
            return spans[i] == spans[i+1]
        # Each interval contains a rank-three two-step chord.
        return 3 in spans[i:j-1] and 3 in spans[i+1:j]

    for a, z in combinations(range(7), 2):
        if not known(a, z):
            continue
        fixed = {a, z}
        history = [(a, z)]
        while True:
            more = {i for i in range(7) if i not in fixed and
                    sum(known(i, j) for j in fixed) >= 2}
            if not more:
                break
            history.append(tuple(sorted(more)))
            fixed.update(more)
        if len(fixed) == 7:
            return history
    return None


def classify(sides, spans):
    # sides[i] is rank at (i,i+1), spans[i] at (i,i+2).
    if any(r <= max(x, y) for r, x, y in zip(spans, sides, sides[1:])):
        return "nesting"
    b = spans.count(2)
    if b == 6:
        return "six B"
    short = [r == 3 and x == y == 1
             for r, x, y in zip(spans, sides, sides[1:])]
    e = 6 - sum(short) - b
    if any(x == y == 2 for x, y in zip(spans, spans[1:])):
        if 2*b + 3*e >= 12:
            return "turn sum"
        if b >= 3 and any(short[i] and spans[j] == 2
                          for i in range(6) for j in range(6)
                          if abs(i-j) == 1):
            return "BB and short"
    assert close(sides, spans) is not None, (sides, spans)
    return "isometry"


counts = Counter()
for sides in product((1, 2), repeat=7):
    for spans in product((2, 3), repeat=6):
        counts[classify(sides, spans)] += 1
print("total", sum(counts.values()))
for key in sorted(counts):
    print(key, counts[key])
assert sum(counts.values()) == 8192

periodic = close((2, 1, 1, 2, 1, 1, 2), (3, 2, 3, 3, 2, 3))
assert periodic == [(0, 4), (5,), (1, 2), (6,), (3,)]
print("periodic", periodic)

offsets = [w for w in product((0, 1), repeat=4)
           if w == tuple(sorted(w)) and max(map(w.count, (0, 1))) <= 2]
assert offsets == [(0, 0, 1, 1)]
# L=8: differences on consecutive equal offsets at j=3,5
angles = [(2*(8-j-1), 2*(j+d)+1)
          for j, d in ((3, offsets[0][0]), (5, offsets[0][2]))]
assert angles == [(8, 7), (4, 13)]
assert 8+7 < 4+13
print("L=8", offsets[0], angles)

for n in (19, 20, 21, 22, 23, 24):
    Kmax = 1 + (n*(n-1)//2-3)//(n+1)
    cap = max(2*8-2, 2*Kmax-4)
    print("n Kmax exposed-cap", n, Kmax, cap)
