"""Analytic strict-gap thresholds, 19 points, two trees with cuts.

Checks necessary integer budgets, not geometric realizability.
"""
from collections import Counter
from fractions import Fraction as F

assert __debug__


def cases():
    # R1 >= R2, and two isolates are required for a cut.
    for R in range(8, 18):
        for R2 in range(2, R//2+1):
            R1 = R-R2
            d = int(R1 >= 3) + int(R2 >= 3)
            e = int(R1 == 3) + int(R2 == 3)
            assert e <= 1 and (R1 >= 5 or R1 == R2 == 4)
            for u in range(18-R):
                if R >= 10 or (R == 9 and u >= 1):
                    kind = "main" if d == 2 else "edge"
                elif R1 == R2 == 4 and u >= 1:
                    kind = "four_four"
                else:
                    continue
                assert R+u >= 9
                if d == 1:
                    assert e == 0 and R2 == 2
                yield kind, R, d, e, u


def check():
    totals = {kind: Counter() for kind in ("main", "four_four", "edge")}
    for kind, R, d, e, u in cases():
        hits = totals[kind]
        hits["sizes"] += 1
        for i in range(18-R-u):
            b = 19-R-u-i
            for r in (1, 2):
                for c in range(2*r, b+1):
                    for j in range(b-c+1):
                        unit = (R-d-2*r) + 4*r + (c-r) + (b-c+j)
                        if unit < 20:
                            continue
                        hits["unit"] += 1
                        assert j >= 1+u+i+d-r
                        assert 2*(u+i) <= 18-R-d-c+r <= 17-R-d
                        assert i <= 3 and 2 <= b <= 10
                        # Relax to the greatest possible internal counts.
                        for q in range(b-c+1):
                            minimum = u+e + q + (b-1) + 3*i + (i == 3)
                            if minimum < 20:
                                continue
                            hits["joint"] += 1
                            v = b-c-q
                            assert 2*R+u+c+v <= 17+i+e+(i == 3)
                            assert kind == "four_four"
                            assert (R, d, e, u, i, c, r, v) == (8,2,0,1,2,2,1,0)
                            if j-v > R-4:
                                continue
                            hits["survivors"] += 1
    for kind, hits in totals.items():
        print(kind, *(f"{k}={hits[k]}" for k in ("sizes", "unit", "joint", "survivors")))
        assert hits["sizes"] and hits["unit"] and not hits["survivors"]
    assert totals["four_four"]["joint"] > 0


if __name__ == "__main__":
    assert F(4, 3) < F(116, 100)**2
    check()
