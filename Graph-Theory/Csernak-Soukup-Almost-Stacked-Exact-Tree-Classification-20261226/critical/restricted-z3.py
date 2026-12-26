import z3 as Z

edges = [(0, 3), (1, 4), (6, 8), (2, 6), (2, 8)]
edges += [(i, j) for i in [0, 3] for j in [5, 6]]
edges += [(i, j) for i in [1, 4] for j in [7, 8]]
edges += [(j, i) for i, j in list(edges)]
for goal in [-1, 0, 1, 2, 3, 4, 6, 8]:
    sn = Z.Solver()
    a, b, slack, n = Z.Ints("x y S N")
    sn.add(slack == 16 - a - 2 * b, slack >= 1, a + b <= 15)
    if goal >= 0:
        sn.add(n > 0, slack % 3 == 0)
    else:
        sn.add(n == 0)
    f = {(u, v): Z.Int(f"f{u}{v}") for u, v in edges}
    sn.add(*[x >= 0 for x in f.values()])
    h = [Z.Int(f"h{i}") for i in range(9)]
    for i in range(9):
        ins = sum(x for (u, v), x in f.items() if v == i)
        out = sum(x for (u, v), x in f.items() if u == i)
        sn.add(
            2 * out - ins
            == {5: a, 7: b, 1: 1, 4: 1, 2: 1}.get(i, 0) - (n if i == goal else 0)
        )
        if i == goal:
            sn.add(ins > 0)
        elif goal < 0 and i in [5, 7]:
            continue
        else:
            extra = []
            if i in [5, 7]:
                extra = [Z.And(h[12 - i] > h[i], slack > (3 if i == 5 else 6))]
            sn.add(
                Z.Implies(
                    ins + out > 0,
                    Z.Or(
                        [Z.And(v > 0, h[j] > h[i]) for (u, j), v in f.items() if u == i]
                        + extra
                    ),
                )
            )
    sn.add(
        Z.Or(
            f[7, 1] + f[7, 4] > 0, Z.And(f[8, 1] + f[8, 4] > 0, f[2, 8] + f[6, 8] >= 2)
        )
    )
    if goal < 0:
        sn.add(
            Z.Or(
                [
                    Z.And(
                        sum(v for (i, j), v in f.items() if j == port) > 0,
                        slack > m * c,
                        (slack - m * c) % 3 == 0,
                    )
                    for c, port in [(1, 5), (2, 7)]
                    for m in (1, 2, 3)
                ]
            )
        )
    status = sn.check()
    print(goal, status)
    assert status == Z.unsat
