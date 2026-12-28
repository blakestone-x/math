"""Small exact diagnostics for free-points.md. Run with Python 3.10+ and assertions."""

from collections import Counter
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("assertions required")


def arm(mask, other, orders, k, far, tail):
    # Return whether the arm passes, and whether (8) or (9) can pay for it.
    active = [i for i in range(2) if mask >> i & 1]
    common = bool(mask == other and active)
    line = common and len(active) == 1
    if tail and (not line or far):
        return False, False
    first = common and not far and not tail and (
        len(active) == 2 or orders[1-active[0]] < k)
    if first or tail:
        passed = orders[active[0]] == 0
        if first:
            return passed, False
    selected = next((o for o in orders if o >= k), k)
    return (selected == k and (not tail or passed),
            (mask != other or (common and far)))


def order_cases():
    counts = Counter()
    for k in range(1, 5):
        for r, i in product(range(1, k+1), range(2)):
            for lo, other in product(range(k+2), repeat=2):
                y = (lo+r, other)[::1-2*i]
                z = (lo, other+r)[::1-2*i]
                for mx in range(4):
                    sides = []
                    for orders in (y, z):
                        choices = []
                        for m, status in product(range(4), range(3)):
                            passed, charge = arm(mx, m, orders, k, status == 1,
                                                 status == 2)
                            if not passed:
                                continue
                            assert orders[0] <= k
                            weights = [min(k, orders[j]) for j in range(2)
                                       if ((mx | m) >> j) & 1]
                            choices.append((m, max(weights, default=0) if charge else 0))
                        sides.append(choices)
                    for (my, cy), (mz, cz) in product(*sides):
                        assert y[0] != z[0]
                        if mx == 0 and my in (0, 1 << (1-i)) and mz in (0, 1 << i):
                            category = {(False, False): "g", (True, True): "h",
                                        (True, False): "a", (False, True): "b"}
                            counts[category[bool(my), bool(mz)]] += 1
                        else:
                            assert max(cy, cz) >= r
                            counts["l"] += 1
    assert len(counts) == 5
    print("passing changes by type:", sorted(counts.items()))


def lifts():
    total = 0
    p = 5
    for k, r in ((0, 2), (1, 1), (1, 3), (2, 1), (2, 2), (2, 3), (3, 1)):
        m, q = p**k, p**r
        for x, y, unit in product(range(m), range(m), (1, 3, 7)):
            compatible = (x-y) % min(m, q) == 0
            for side in (0, 1):
                outputs = Counter()
                for digit in range(q):
                    a = x + m * (digit if side == 0 else 0)
                    b = y + m * (digit if side == 1 else 0)
                    num = q*a + unit*(b-a)
                    if num % q == 0:
                        outputs[num // q % m] += 1
                assert max(outputs.values(), default=0) <= 1
                assert sum(outputs.values()) == (min(m, q) if compatible else 0)
                total += 1
    print("fixed-label lift laws, varying either input:", total)


def clipping():
    # Each line label gives (inactive, active, weight). Most mass is on
    # the dominant line but the other line has a deterministic first digit.
    p = 5
    laws = []
    for dom, tweak in product(range(2), range(p)):
        row = {(dom, j): F(18 + (j == tweak) - (j == 0), 100) for j in range(p)}
        row[2, tweak] = F(1, 10)
        laws.append(row)
    factor = F(p-1, p)

    def clip(atom):
        return min(1, factor / (1-atom))

    count = 0
    for f, g in product(laws, repeat=2):
        for (i, s) in f:
            mass = 0
            for (j, t), weight in g.items():
                if i == 2 or j == 2 or i == j:
                    mass += weight
                elif s != t:
                    a, b = f[i, t] * F(10, 9), g[j, s] * F(10, 9)
                    mass += weight * clip(a) * clip(b) / factor
            assert 0 <= mass <= 1
            count += 1
    print("clipped rows for mixtures of lines:", count)


def concentration():
    # Chain of Hamming prefixes. Two overlapping covering balls and a small outlier.
    pos = [j for j, m in zip((*range(8), 20), (9, 6, 5, 4, 5, 6, 4, 1, 2))
           for _ in range(m)]
    n = len(pos)
    labels = range(n)
    zeta = F(1, 5)
    near = lambda x, y, r: abs(pos[x]-pos[y]) <= r
    mass = lambda a: F(len(a), n)
    digit = lambda x: (x % 11 == 0, x // 6)
    kernel = [[F(7, 4) if (x-y) % 3 and (x-y) % 7 else 0
               for y in labels] for x in labels]
    assert all(sum(row) == n for row in kernel)
    squared = [[sum(a*b for a, b in zip(row, col))/F(n)
                for col in kernel] for row in kernel]
    moment = max(sum(a**8 for a in row)/F(n) for row in squared)
    small, centers, owner = [], [], {}
    for x in labels:
        ball = [y for y in labels if near(x, y, 2)]
        if mass(ball)**2 < zeta:
            small.append(x)
        else:
            if not any(near(x, c, 4) for c in centers):
                centers.append(x)
            owner[x] = next(c for c in centers if near(x, c, 4))
    assert small and len(centers) == 2 and zeta * len(centers)**2 <= 1
    f2 = sum((sum(kernel[x][y] for x in small if near(x, y, 1))/F(n))**2
             for y in labels)/n
    assert f2**16 <= moment**2 * zeta**7
    bad, total, bound, size = set(), F(0), F(0), 0
    for c in centers:
        ball = [x for x in labels if near(c, x, 6)]
        pins = [x for x in owner if owner[x] == c]
        rare = {x for x in ball if digit(x)[0]}
        assert mass(rare) < zeta <= mass(set(ball)-rare)
        size += len(ball)
        for val in {digit(x) for x in ball}:
            group = {x for x in ball if digit(x) == val}
            assert mass(group) < zeta
            bound += sum(squared[x][y] for x in group for y in group)/n**2
            for x in group.intersection(pins):
                total += sum(kernel[x][y] for y in group)/n**2
        bad.update((x, y) for x in pins for y in ball
                   if x in rare or y in rare or digit(x) == digit(y))
    assert size > n and 0 < total**2 <= bound
    assert bound**8 <= moment * zeta**3
    def depth(x, y):
        a, b = digit(x), digit(y)
        return int(a[0] == b[0]) + int(a == b)

    count = 0
    for x, y, z in product(labels, repeat=3):
        if near(x, y, 1) and near(x, z, 1) and depth(x, y) != depth(x, z):
            assert x in small or (x, y) in bad or (x, z) in bad
            count += 1
    print("covered close triples with unequal first orders:", count)


def four_bounds(g, h, a, b, dy, dz, ty, tz, by, bz, fy, fz):
    return (-dz+tz+max(-g-a, h+b-by-fy), -dy+ty+max(-g-b, h+a-bz-fz),
            max(-g-a, b-a-ty), max(-g-b, a-b-tz))


def comparison():
    witness = four_bounds(0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0)
    assert witness == (0, 0, -1, -1)
    print("one-label and two-label exponents in a balanced bin:", witness)
    # Integer mesh with l=0 and the additive constants suppressed. Take
    # minimal feasible I, H_j and F_j, weakening the desired inequality.
    tested = 0
    worst = -10
    for dy, dz in product(range(3), repeat=2):
        d = max(dy, dz)
        if not d:
            continue
        for g, h, a, b in product(range(4), repeat=4):
            if 100*(h+a) > 151*dy or 100*(h+b) > 151*dz:
                continue
            for ty, tz in product(range(dy+1), range(dz+1)):
                common = max(0, ty+tz-F(g+h+a+b, 2))
                if common > min(ty, tz):
                    continue
                for v in range(h+1):
                    hy = max(0, -((101*dy-150*h+50*v-100*a)//50))
                    hz = max(0, -((101*dz-150*h+50*v-100*b)//50))
                    if hy > dy or hz > dz:
                        continue
                    fy = max(0, hy-dy+common)
                    fz = max(0, hz-dz+common)
                    for by in range(v, h+a+b+1):
                        bz = h+a+b+v-by
                        vals = four_bounds(g, h, a, b, dy, dz, ty, tz, by, bz, fy, fz)
                        worst = max(worst, F(min(vals), d))
                        tested += 1
    assert tested and worst <= -F(1, 50)
    print("comparison mesh cases:", tested, "worst normalized minimum:", worst)


def exponents():
    gamma, beta, eta, band, limit = map(F, (".01", ".0105", ".06", ".27", ".44"))
    saving = eta * F(3, 16)
    assert gamma < beta < saving < F(".2")
    assert saving/2 - F(".00001") > F(".004")
    assert gamma < F(".02") and 2*eta < F(".13") < F(".14") < limit-band
    assert 2*eta+band < F(".8")
    assert limit < min(F(".8")-4*eta, F(".8")-F(".2")-2*eta)
    assert band/2-2*eta == F(".015")
    sigma, ratio, extra = map(F, (".02", "1.51", ".031"))
    assert F(".001") + F(".011") + F(".0001") < F(".015")
    assert -1+2*sigma+ratio/2 <= -2*sigma
    assert (3*sigma+F(".0001"))/2 < extra
    assert -1+F(3, 4)+extra+2*sigma <= -sigma
    assert (F(1, 2)-1/ratio)/2+extra < -sigma
    assert 1-3/ratio+(2-1/ratio)/2 <= -F(".31")
    assert (2-1/ratio)*extra <= F(".042")
    assert -F(".31")/2+F(".042") < -2*sigma
    t = F(1, 5000)
    assert sigma-F(".015") > F(".004") > 10*t/(1-t)
    print("scale, comparison and summation margins: OK")


if __name__ == "__main__":
    order_cases()
    lifts()
    clipping()
    concentration()
    comparison()
    exponents()
