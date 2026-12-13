"""Exact diagnostics for the rank-window rare-distance argument, Python 3."""
from fractions import Fraction as F
from itertools import combinations, product


def ledger():
    a = F(317, 734)
    s = F(75, 734)
    h = F(140, 734)
    eps = F(1, 5000)
    assert a-F(3, 7) == F(17, 5138)
    assert h == 5*(a+s)/14 and (a-s)/2 < h
    assert 0 < s < F(1, 4) < a < F(1, 2)
    assert F(2, 7)+(5-3)*F(5, 14) == 1  # log power of eta
    for z, r, R in [(F(1, 10), F(1, 2), F(3, 5)),
                    (F(1, 5), F(3, 5), F(3, 4))]:
        assert z < F(1, 4) and 2*a-z-1 < 0
        line = (3*(a-z)/2-r, R+a-1-z, -r)
        assert all(x < 0 for x in line)
        assert 2+z-r < 2
        ellipse = []
        for rho in [r, R]:
            W = 2+z-rho
            V = 1+(a+z)/2
            den = 2+z
            ellipse += [(2*V+2*W+rho)/3-den,
                        V/2+7*W/8+rho/8-den+2*eps,
                        V+rho-den, W-den]
        assert all(x < 0 for x in ellipse)
        print("shell", z, "largest exponents: lines", max(line),
              "ellipses", max(ellipse))
    # Full pool, including all terms of the conic incidence inequality.
    assert 2*a-s-1 < 0
    M, V = 1+2*s, 1+a+s
    costs = [a, F(0), 1-M/2, F(2, 3)-M/6, F(10, 21)-M/21+2*eps]
    powers = [V-2+x for x in costs]
    assert powers[3] == 0 and all(x < 0 for i, x in enumerate(powers) if i != 3)
    conic_log = -F(7, 2)+F(10, 3)
    assert conic_log == -F(1, 6)
    print("main conic exponents:", *powers, "critical log:", conic_log)
    # Direct substitution into the three-pin prefactor.
    motion = []
    for z, extra in [(F(1), a), (F(1, 2), a/2), (F(2), F(1)),
                     (F(1), F(1, 6)+F(1, 4))]:
        e = (a-1-s)*z + h*(1+3*z)/4
        motion.append(e+extra)
    assert motion[1] == 0 and all(x < 0 for i, x in enumerate(motion) if i != 1)
    lg = F(3, 8)+F(19, 8)-3-F(5, 2)+F(5, 8)
    assert lg == -F(17, 8)
    print("motion exponents:", *motion, "critical log:", lg)


def distance2(p, q):
    return (p[0]-q[0])**2+(p[1]-q[1])**2


def telescope():
    # Uneven spacings, vertical, horizontal and slanting lines; both parities.
    # The test universe includes anchors and perpendicular-bisector ties.
    inc = span = bound = ties = reverse = single = 0
    for coords in combinations(range(-4, 5), 7):
        for direction in [(1, 0), (0, 1), (1, 1), (1, -2)]:
            for co in (coords, coords+(7,)):
                anchors = [(1+x*direction[0], -1+x*direction[1]) for x in co]
                pts = set(anchors) | set(product(range(-3, 4), repeat=2))
                ranks = {d:i for i, d in enumerate(sorted(
                    {distance2(x, y) for x in pts for y in pts}))}
                for z in pts:
                    word = [ranks[distance2(p, z)] for p in anchors]
                    j = len(word)//2
                    halves = (word[:j], word[j:])
                    good = [r for r in halves if r == sorted(r)
                            or r == sorted(r, reverse=True)]
                    assert good
                    single += (len(good) == 1)
                    for r in good:
                        ties += (len(set(r)) < len(r))
                        reverse += (r[0] > r[-1])
                        widths = [max(r[i:i+3])-min(r[i:i+3])
                                  for i in range(len(r)-2)]
                        assert widths == [abs(r[i+2]-r[i])
                                          for i in range(len(r)-2)]
                        limit = 2*abs(r[-1]-r[0])
                        assert sum(widths) <= limit
                        inc += len(widths)
                        span += sum(widths)
                        bound += limit
    assert ties and reverse and single
    print("monotone half triples:", inc, "total span", span, "<=", bound,
          "tied halves", ties, "decreasing", reverse, "one valid half", single)


def windows():
    # Exhaust every ordered triple in [0,n) whose full span is <= W.
    # Include W itself as a gap, and non-full last blocks.
    counts = tails = tight = 0
    for n in range(1, 25):
        for W in range(1, n+1):
            for rec in product(range(n), repeat=3):
                if max(rec)-min(rec) > W:
                    continue
                block = rec[0]//W
                lo = max(0, (block-1)*W)
                hi = min(n, (block+2)*W)
                assert hi-lo <= 3*W and all(lo <= i < hi for i in rec)
                counts += 1
                tails += (n%W != 0 and block == n//W)
                tight += (max(rec)-min(rec) == W)
    assert tails and tight
    print("rank-window records:", counts, "partial final blocks", tails,
          "exact-width records", tight)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    ledger()
    telescope()
    windows()
