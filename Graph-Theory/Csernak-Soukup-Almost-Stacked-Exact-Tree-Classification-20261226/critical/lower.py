def options(budget, costs):
    if not costs:
        yield ()
        return
    for i in range(1 + budget // costs[0]):
        for t in options(budget - i * costs[0], costs[1:]):
            yield (i,) + t


def reach(arcs, goal):
    for _ in range(7):
        goal = goal | {a for a, b in arcs if b in goal}
    return all(a in goal and b in goal for a, b in arcs)


def test():
    valid = set()
    for data in options(23, [12, 12, 8, 6, 6, 4, 4, 4, 3, 3, 2, 2, 2]):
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
                2 * (e[i] + a[i] + r[i]) - b[i] - r[1 - i] + nh * (i == 0)
                for i in [0, 1]
            ]
            p = [2 * q[i] + 2 * d[i] + t[i] + nt * (i == 0) - e[i] for i in [0, 1]]
            if min(d + p) < 0:
                continue
            x, y = [2 * p[i] - q[i] for i in [0, 1]]
            if max(2 * x + y, 2 * y + x) > 23 or n and (x - y) % 3:
                continue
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
            goal = {6} if n2 else {2} if nt else {4} if nh else {0, 1}
            if n and not reach(arcs | {(0, 1), (1, 0)}, goal) and not reach(arcs, goal):
                continue
            if not n and not reach(arcs, goal):
                continue
            assert min(x, y) == 5 or (not n and min(x, y) == 7)
            assert max(x, y) == 8
            assert n == 0 or not reach(arcs, goal)
            valid.add((str(goal), x, y, reach(arcs, goal)))
    for row in sorted(valid):
        print(*row)


test()
