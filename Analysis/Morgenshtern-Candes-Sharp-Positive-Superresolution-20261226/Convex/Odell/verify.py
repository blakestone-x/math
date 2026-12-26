"""Exact finite diagnostics for the real ordinal representation. Python >=3.10."""
from fractions import Fraction as F
from itertools import product
from math import ceil


def clip(x):
    return max(-1, min(1, x))


def test_clipping():
    # All three-way noise choices. Includes both signs and saturation thresholds.
    total = 0
    for m in range(-64, 65):
        r0 = F(m, 64)
        states = {(r0, F(0))}
        for j in range(1, 15):
            new = set()
            for (r, value), noise in product(states, (-1, 0, 1)):
                h = clip(2*r + F(noise, 2**(j+4)))
                t = 2*r - h
                partial = value + h * F(1, 2**j)
                assert abs(t) <= 1
                assert r0 - partial == t * F(1, 2**j)
                if abs(r) > F(3, 4):
                    assert 1-abs(t) == 2*(1-abs(r))
                if j >= 11 and abs(r0) < 1:
                    assert abs(h) <= F(5, 2**(j+4))
                if abs(r0) == 1:
                    assert h == r0   # no decay at the closed endpoint
                total += 1
                new.add((t, partial))
            states = new
    print("distinct-state clipping transitions", total)


def test_marks():
    # q=2 in Section 5.2. Use the first end passing the strict threshold.
    count = marks = 0
    for u in product(range(-3, 4), repeat=5):
        if sum(z*z for z in u) > 25:
            continue
        for delta in (F(1, 2), F(2, 3), F(1, 3)):
            mesh = delta/6
            grid = [int(F(z, 5)/mesh)*mesh for z in u]
            start = 0
            chosen = []
            for end in range(1, 6):
                if sum(z*z for z in u[start:end])*4 > 25*delta**2:
                    start = end
                    chosen.append(end)
                assert len(chosen) <= ceil(4/delta**2)
                cut = max((k for k in chosen if k <= end), default=0)
                picked = grid[:cut] + [0]*(end-cut)
                assert sum((F(z, 5)-v)**2 for z, v in zip(u, picked)) <= delta**2
                assert sum(v*v for v in picked) <= 1
                count += 1
            marks = max(marks, len(chosen))
    print("dual prefix tests", count, "largest number of marks", marks)


if __name__ == "__main__":
    test_clipping()
    test_marks()
