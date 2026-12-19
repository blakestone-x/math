"""Two independent tests of the finite inverse count in allocation.md."""
from fractions import Fraction as F
from math import ceil
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def inverse(x, y):
    h, s = ceil((x-1)/2), ceil((y-1)/2)
    return 1 + 2*h + 6*s - int(x + y <= 2*(h + s))


def minimum(x, y):
    # Slice [0,1] at all jumps of the count for a distinguished
    # and an ordinary change. A minimum is attained at a breakpoint
    # since all ceilings are lower semicontinuous.
    breaks = {F(0), F(1)}
    for w in (x, y):
        for n in range(max(0, int(w/2)-2), int(w/2)+3):
            a = abs(2*n + 1 - w)
            if a < 1:
                breaks.add(a)
    out = []
    for a in breaks:
        h, s = ceil((x+a-1)/2), ceil((y+a-1)/2)
        for w, ordinary in ((x, h), (y, s)):
            special = max(0, ceil((w-a-1)/2))
            out.append(1 + 2*h + 6*s - ordinary + special)
    return min(out)


if __name__ == "__main__":
    rng = Random(1943)
    cases = [(F(i, 8), F(j, 8)) for i in range(1, 97)
             for j in range(1, i+1)]
    for _ in range(4000):
        x = F(rng.randrange(1, 10**10), rng.randrange(1, 10**5))
        y = x * F(rng.randrange(1, 10**4), 10**4)
        cases.append((x, y))
    for x, y in cases:
        assert inverse(x, y) == minimum(x, y)
    print("Two exact counts agree for", len(cases), "demand pairs.")
