"""Exact checks on inert masks, including partial singularities."""

from collections import Counter
from itertools import product
from math import isqrt
from random import Random


def rotate(point, rot, base):
    x, y = point
    a, b = rot
    return ((a*x-b*y) % base, (a*y+b*x) % base)


def main():
    rand = Random(17021)
    totals = Counter()
    for m in (3, 7, 9, 21, 27):
        g = list(product(range(m), repeat=2))
        zero = (0, 0)
        for rot in [(1, 0), (0, 1), (-1, 0), (1, 3), (1, 7), (1, 9)]:
            if len({rotate(t, rot, m) for t in g}) != len(g):
                continue
            diff = 1-rot[0], -rot[1]
            kernel = sum(rotate(t, diff, m) == zero for t in g)
            assert isqrt(kernel)**2 == kernel
            for p in (5, 13):
                whole = set(product(range(p), repeat=2))
                for typ in range(3):
                    sec = {}
                    for t in rand.sample(g, min(len(g), 17)):
                        draw = rand.randrange(4)
                        if draw == 0:
                            sec[t] = {zero}
                        elif draw == 1 and typ == 0:
                            sec[t] = {z for z in whole if 0 in z}
                        elif draw == 2 and typ == 1:
                            sec[t] = whole
                        else:
                            sec[t] = set(rand.sample(sorted(whole), rand.randrange(1, 2*p)))
                    f = Counter({t: len(v) for t,v in sec.items()})
                    rows = {t: [Counter(w[i] for w in v) for i in (0,1)]
                            for t,v in sec.items()}
                    mass = sum(f.values())
                    discrepancy = sum(f[a]*f[t] for a,t in product(f, repeat=2)
                                      if f[t]**2 >= p*f[a]**2)
                    for i in (0, 1):
                        good = tail = 0
                        for a in sec:
                            dx, dy = rotate(a, diff, m)
                            perm = {}
                            for t in sec:
                                tx, ty = rotate(t, rot, m)
                                perm[t] = ((tx+dx) % m, (ty+dy) % m)
                            assert len(set(perm.values())) == len(perm)
                            heavy = {t for t in sec if f[t]**2 >= p*f[a]**2}
                            for w in sec[a]:
                                retained = 0
                                for t, u in perm.items():
                                    if u not in sec:
                                        continue
                                    n = rows[t][i][w[i]]*rows[u][1-i][w[1-i]]
                                    if t in heavy and u in heavy:
                                        retained += n
                                    else:
                                        tail += n
                                assert 2*retained <= (p+4)*sum(f[t] for t in heavy)
                                good += retained
                        assert 2*good <= (p+4)*discrepancy
                        assert tail**2 <= 4*p*mass**4
                        assert good+tail <= kernel*mass**2
                        totals["cases"] += 1
                        totals["partial_kernel"] += 1 < kernel < len(g)
                        totals["nonzero_discrepancy"] += discrepancy > 0
                        totals["nonzero_retained"] += good > 0
    assert all(totals.values()) and totals["partial_kernel"] > 0
    for key, value in totals.items():
        print(key, value)
    print("Permutation, endpoint and kernel checks passed.")


if __name__ == "__main__":
    main()
