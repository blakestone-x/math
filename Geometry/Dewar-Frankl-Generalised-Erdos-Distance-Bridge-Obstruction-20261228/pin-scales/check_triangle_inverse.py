"""Exact finite identities for triangle-inverse.md. Run with Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product
from math import gcd


def sub(y, x):
    return (y[0] - x[0], y[1] - x[1])


def squared(x, y):
    a, b = sub(y, x)
    return a*a + b*b


def motion(x, y, u, v, sign):
    # z -> (a+ib) * (Re z + i sign Im z) / q + translation
    dx, dy = sub(y, x)
    dy *= sign
    du, dv = sub(v, u)
    q = dx*dx + dy*dy
    a, b = du*dx + dv*dy, dv*dx - du*dy
    assert q > 0 and a*a + b*b == q*q
    tx = q*u[0] - a*x[0] + b*sign*x[1]
    ty = q*u[1] - b*x[0] - a*sign*x[1]
    d = gcd(a, b, q)
    assert tx % d == ty % d == 0
    return (sign, a//d, b//d, q//d, tx//d, ty//d)


def apply(g, x):
    sign, a, b, q, tx, ty = g
    u = a*x[0] - b*sign*x[1] + tx
    v = b*x[0] + a*sign*x[1] + ty
    if u % q or v % q:
        return None
    return (u//q, v//q)


def check(name, points, exhaustive=False):
    n = len(points)
    P = set(points)
    assert len(P) == n
    edges = list(permutations(points, 2))
    classes = defaultdict(list)
    for edge in edges:
        classes[squared(*edge)].append(edge)
    motions = set()
    for bucket in classes.values():
        for (x, y), (u, v), sign in product(bucket, bucket, (-1, 1)):
            g = motion(x, y, u, v, sign)
            assert apply(g, x) == u and apply(g, y) == v
            motions.add(g)
    maps = {}
    for g in motions:
        image = {x: apply(g, x) for x in points if apply(g, x) in P}
        assert len(image) == len(set(image.values())) >= 2
        if len(image) >= 3:
            maps[g] = image
    if exhaustive:
        families = [set(e for j, e in enumerate(edges) if mask >> j & 1)
                    for mask in range(1, 1 << len(edges))]
    else:
        families = [set(edges)]
        families += [set(es) for es in classes.values()]
        families += [set((x, y) for x, y in edges if x == z) for z in points]
        families += [set((x, y) for x, y in edges
                         if (x[0]+2*x[1]+3*y[0]+5*y[1]) % d != 0)
                     for d in range(2, 10)]
        families = [U for U in families if U]
    for U in families:
        records, collinear = Counter(), Counter()
        for x, y in U:
            for z in P - {x, y}:
                record = squared(x, y), squared(y, z), squared(z, x)
                records[record] += 1
                dx, dy = sub(y, x)
                ex, ey = sub(z, x)
                if dx*ey == dy*ex:
                    collinear[record] += 1
        energy = sum(a*a for a in records.values())
        assert sum(records.values()) == len(U)*(n-2)
        assert energy * len(records) >= (len(U)*(n-2))**2
        total = 0
        buckets = defaultdict(set)
        for g, f in maps.items():
            count = 0
            for x, y in U:
                if x in f and y in f and (f[x], f[y]) in U:
                    count += 1
                    images = buckets[(g[:4], x, y)]
                    assert (f[x], f[y]) not in images
                    images.add((f[x], f[y]))
            total += count*(len(f)-2)
        assert total == energy + sum(a*a for a in collinear.values())
        assert energy <= total <= 2*energy
        for images in buckets.values():
            assert len({sub(v, u) for u, v in images}) == 1
    print(f"{name}: n={n}, motions with >=3 matches={len(maps)}, "
          f"directed families={len(families)}")
    return len(families)


def main():
    total = 0
    total += check("three collinear plus one", [(0,0),(1,0),(2,0),(0,1)], True)
    total += check("square", list(product(range(2), repeat=2)), True)
    total += check("grid", list(product(range(3), repeat=2)))
    total += check("line", [(j,0) for j in range(8)])
    total += check("circle", [(x,y) for x in range(-5,6) for y in range(-5,6)
                              if x*x+y*y == 25])
    total += check("asymmetric", [(0,0),(2,1),(3,7),(4,2),(5,9),(3,-3),(0,4)])
    assert 6 - 9 == -3   # u_g cutoff after counting the rich motions
    assert Fraction(1,5) - Fraction(1,16) > Fraction(1,16)
    print(f"Passed all {total} tests of restricted triangle energy and common linear parts.")
    print("These are finite identities. No asymptotic or arithmetic theorem is certified.")


if __name__ == "__main__":
    main()
