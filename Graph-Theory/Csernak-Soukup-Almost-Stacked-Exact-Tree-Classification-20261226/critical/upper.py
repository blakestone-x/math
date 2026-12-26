from functools import cache
from itertools import product

e = [
    (0, 3),
    (0, 5),
    (0, 6),
    (1, 4),
    (1, 7),
    (1, 8),
    (2, 6),
    (2, 8),
    (3, 5),
    (3, 6),
    (4, 7),
    (4, 8),
    (6, 8),
]


def build(n=9, E=e):
    a = [[] for _ in range(n)]
    for x, y in E:
        a[x].append(y)
        a[y].append(x)
    return a


def step(c, i, j):
    d = list(c)
    d[i] -= 2
    d[j] += 1
    return tuple(d)


def solver(adj, term=None):
    @cache
    def find(c):
        if c == term if term else sum(c) == 1:
            return ()
        for i, x in enumerate(c):
            if x >= 2:
                for j in adj[i]:
                    if find(step(c, i, j)) != None:
                        return i, j
        return None

    def play(c):
        if find(c) == None:
            return False
        while find(c):
            i, j = find(c)
            assert c[i] >= 2 and j in adj[i]
            c = step(c, i, j)
        assert c == term if term else sum(c) == 1
        return True

    return play


def plans(s, v, go):
    C = 16 << s
    b = 2 * 4**s
    good = []
    for p in range(1, C + 1):
        for q in range(1, (C - p) // b + 1):
            z = list(v)
            z[5] += p
            z[7] += q
            if go(tuple(z)):
                good.append((2 * (p + q * b), 0, 0))
    for t, u, twins, b1, b2 in [(5, 7, [0, 3], 1, b), (7, 5, [1, 4], b, 1)]:
        for typ in range(3):
            d = list(v)
            if typ == 0:
                cost = 3 * b1  # doubled
            elif typ == 1 and d[t]:
                d[t] = 0
                cost = 4 * b1
            elif typ == 2 and any(d[i] for i in twins):
                cost = 2 * (4 - d[t]) * b1
                d[t] = 0
                for i in twins:
                    d[i] = 0
            else:
                continue
            for p in range(1, C // b2 + 1):
                z = list(d)
                z[u] += p
                if go(tuple(z)):
                    good.append((2 * p * b2 + cost, 3, int(t == 5)))
    return good


def near(s):
    go = solver(build())
    C = 16 << s
    checked = 0
    for v in product(range(2), repeat=9):
        g = plans(s, v, go)
        for a in range(int(s == 0), 7):
            if a == 0 and v[5]:
                continue
            for D in range(-2 - sum(v), 1 - sum(v)):
                for w, k, amin in g:
                    gap = (2 * C - w) * (1 << a) + 2 * (D + k)
                    if a >= amin and gap >= 0 and gap % 6 == 0:
                        if a >= 5:
                            assert w <= 2 * C
                        break
                else:
                    raise AssertionError((s, v, a, D))
                checked += 1
    print("near s", s, "reduced cases", checked)


def allin(r, ports):
    t = tuple(int(i in ports) for i in range(9))
    go = solver(build(), t)
    worst = 0
    for v in product(range(2), repeat=9):
        if v[r] == 1 and r != 5:
            continue
        best = {}
        for p in range(1, 55):
            z = list(v)
            z[r] += p
            if p % 3 not in best and go(tuple(z)):
                best[p % 3] = p
            if len(best) == 3:
                break
        assert len(best) == 3
        worst = max(worst, p + sum(v))
    print("input", r, "output", ports, "worst total", worst)
    return worst


def ends():
    for k in (3, 4):
        win = solver(build(k, [(i, i + 1) for i in range(k - 1)]))
        for v in product(range(2), repeat=k):
            if k == 3 and not any(v):
                continue
            if k == 4 and not ((v[1] and (v[2] or v[3])) or (v[2] and (v[1] or v[0]))):
                continue
            assert any(
                win((v[0] + p,) + v[1:-1] + (v[-1] + q,))
                for p, q in [(1, 1), (1, 2), (2, 1)]
            )
    print("short antipodal paths passed")


if __name__ == "__main__":
    for s in range(3):
        near(s)
    ends()
    assert allin(5, (7,)) <= 54
    for r, cap in [(0, 23), (6, 17), (2, 20)]:
        assert allin(r, (5, 7)) <= cap
    assert allin(0, (7,)) <= 30
    assert allin(6, (7,)) <= 23
    assert allin(2, (7,)) <= 28
