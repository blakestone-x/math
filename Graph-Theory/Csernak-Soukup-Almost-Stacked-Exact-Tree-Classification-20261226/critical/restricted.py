"""Exhaustive integer accounting for the restricted loser of size M-1.

Use Python 3.10 or later. The variable names follow hand.md, with n2, nh
and nt for w, U and V. Side 0 has port 5 and side 1 has port 7.
"""

from collections import Counter


def options(budget, costs):
    if not costs:
        yield ()
        return
    for i in range(1 + budget // costs[0]):
        for t in options(budget - i * costs[0], costs[1:]):
            yield (i,) + t


def reach(arcs, goal, extra=()):
    allowed = arcs | set(extra)
    for _ in range(7):
        goal = goal | {a for a, b in allowed if b in goal}
    return all(a in goal and b in goal for a, b in arcs)


def test(side):
    counts = Counter()
    for data in options(27, [12, 12, 8, 6, 6, 4, 4, 4, 3, 3, 2, 2, 2]):
        counts["budget"] += 1
        b = data[0:2]
        n2 = data[2]
        e = data[3:5]
        r = data[5:7]
        nh = data[7]
        q = data[8:10]
        t = data[10:12]
        nt = data[12]
        n = nt + nh + n2
        if sum(v > 0 for v in [nt, nh, n2]) >= 2:
            continue
        A = 2 * sum(b) + n2 - 1
        if n2 and A < 1:
            continue
        for a0 in range(A + 1):
            a = [a0, A - a0]
            d = [
                2 * (e[i] + a[i] + r[i]) - b[i] - r[1 - i] + nh * (i == side)
                for i in [0, 1]
            ]
            p = [
                2 * q[i] + 2 * d[i] + t[i] + nt * (i == side) - e[i] - 2 * (i == 1)
                for i in [0, 1]
            ]
            if min(d + p) < 0:
                continue
            counts["nonnegative"] += 1
            if not p[1] and (not e[1] or b[1] + r[0] < 2):
                continue
            counts["activation"] += 1
            x, y = [2 * p[i] - q[i] for i in [0, 1]]
            slack = 16 - x - 2 * y
            if slack < 1 or (n and slack % 3):
                continue
            counts["weight"] += 1
            arcs = set()
            for i in range(2):
                for m, u, v in [
                    (p, i, 2 + i),
                    (q, 2 + i, i),
                    (d, 2 + i, 4 + i),
                    (e, 4 + i, 2 + i),
                    (a, 4 + i, 6),
                    (b, 6, 4 + i),
                    (r, 4 + i, 5 - i),
                    (t, 2 + i, 2 + i),
                ]:
                    if m[i]:
                        arcs.add((u, v))
            if n:
                goal = {6} if n2 else {2 + side} if nt else {4 + side}
                extra = {(i, 1 - i) for i in range(2) if slack > 3 * (i + 1)}
                if not reach(arcs, goal, extra):
                    continue
            else:
                if not reach(arcs, {0, 1}):
                    continue
                counts["path access"] += 1
                possible = False
                for i in (0, 1):
                    c = i + 1
                    residue = next(m for m in (1, 2, 3) if (c * m - slack) % 3 == 0)
                    if q[i] and slack > c * residue:
                        possible = True
                if not possible:
                    continue
            raise AssertionError((side, data, a, d, p, x, y))
    print("final side", side, dict(counts), "survivors 0")


if __name__ == "__main__":
    test(0)
    test(1)
