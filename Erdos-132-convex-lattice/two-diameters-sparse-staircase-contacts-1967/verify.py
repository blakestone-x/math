"""Finite staircase and exact arithmetic checks. Python 3 standard library."""
from fractions import Fraction as F
from itertools import product
from collections import Counter


def words():
    count = bends = long = 0
    for length in range(13):
        for steps in product((0, 1), repeat=length):
            cells = [(1, 1)]
            for u in steps:
                a, b = cells[-1]
                cells.append((a+1-u, b+u))
            s, t = cells[-1]
            hubs = sum(n > 1 for c in zip(*cells)
                       for n in Counter(c).values())
            changes = sum(i != j for i, j in zip(steps, steps[1:]))
            assert hubs == changes + bool(steps)
            # Add all four actual boundary marks.
            outer = {(1, 0), (s, t+1), (0, 1), (s+1, t)}
            all_marks = outer | set(cells)
            assert len(all_marks) == len(cells)+4
            # For any leaf the two neighbors share its partner.
            for side in (0, 1):
                pairs = [(i, j) if side == 0 else (j, i)
                         for i, j in all_marks]
                for i in range(1, (s if side == 0 else t)+1):
                    neigh = [j for a, j in pairs if a == i and
                             1 <= j <= (t if side == 0 else s)]
                    if len(neigh) == 1:
                        j = neigh[0]
                        assert (i-1, j) in pairs and (i+1, j) in pairs
            # Literal mutual borders between the two cut lists.
            mutual = {(i, j) for i in range(1, s+1)
                      for j in range(1, t+1) if (i, j) not in cells
                      and ((i-1, j) in cells or (i+1, j) in cells)
                      and ((i, j-1) in cells or (i, j+1) in cells)}
            assert len(mutual) == changes
            bends += changes
            if steps:
                extra = [(1, 0) if steps[0] == 0 else (0, 1)] + cells
                extra.append((s, t+1) if steps[-1] == 0 else (s+1, t))
                turns = []
                for k, ((i, j), (x, y), (a, b)) in enumerate(
                        zip(extra, extra[1:], extra[2:])):
                    if (a-i, b-j) != (1, 1):
                        continue
                    opposite = (i+a-x, j+b-y)
                    assert opposite not in all_marks
                    assert 1 <= opposite[0] <= s or 1 <= opposite[1] <= t
                    turns.append(k)
                assert len(turns) == changes+2
                if hubs >= 4:
                    assert turns[4] > turns[2]+1 and turns[2] > turns[0]+1
                    long += 1
            count += 1
    print("literal step words:", count)
    print("mutual missing cells:", bends)
    print("words with three disjoint bend tests:", long)


def arithmetic():
    assert 4*3 < F(7, 2)**2  # 2 sqrt(3) - 3 < 1/2
    tests = 0
    for i, j in product(range(1, 81), repeat=2):
        x, y = F(i, 81), F(j, 81)
        h2 = 1-(x-y)**2/4
        D2 = h2+(x+y)**2/4
        assert D2 == 1+x*y
        assert 2*h2-D2 == 1-(x*x+y*y)/2 > 0
        tests += 1
    print("opposite-leg identities:", tests)


if __name__ == "__main__":
    words()
    arithmetic()
