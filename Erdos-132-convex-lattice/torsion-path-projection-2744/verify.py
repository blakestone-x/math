"""Exact interval certificate for 2744, followed by small diagnostic controls."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

D = F(11, 24)
BOTTOM, TOP = F(47, 48), F(23, 10)
stats, panels = Counter(), Counter()
max_depth = 0


def proof(r, k, tail, side, lo, hi, depth=0):
    # Exact r,k; or fixed r, k a lower bound; or r,k both at least 48.
    global max_depth
    assert 2 <= r <= k and BOTTOM <= lo < hi <= TOP
    assert tail in (0, 1, 2) and side in ("basic", "star", "path")
    assert depth <= 24
    max_depth = max(max_depth, depth)
    x = min(F(1), hi / k)
    g = 1 - x*x/48
    q = F(2*k, (r+1)*(2*k-r))
    J = r*(r+1)//2
    if tail == 2:
        assert r == k == 48
        f = v = F(0)
    elif tail == 1:
        f, v = F(1, r), F(1, J)
    else:
        f = max(F(1, r), F(3*k-2*r, k*k))
        v = ((r+2)*k*k*f + k*k - 2*(r+1)*k + J) * (q/k)**2
    t, p = F(1), g
    if not tail and r == k:
        p = max(p, q*r*(g + lo/k)/2)
    if side != "basic":
        assert not tail and r == k and r in (3, 4)
        assert lo >= F(11, 10) and hi <= (F(67, 50) if r == 3 else F(7, 5))
        if side == "star":
            t += F(1, 5*k)
        else:
            assert (g-x)/(r-1) > 3*x/5
            p = max(p, q*(r*(g+lo/k)/2 + (lo-1)/(r-1)))
    assert 0 <= f <= 1 and 0 <= v <= 1
    threshold = 1 + max(x/9, F(2, 75))
    star = t*lo - D*hi**2*(1-f)/2
    if star > threshold:
        stats["star-union"] += 1
        return
    if not tail and r == k == 2:
        path = p/q - D*hi**2*(1-v)/(2*q*q)
        if path > threshold:
            stats["path-union"] += 1
            return
    a = 1/(lo*t) + D*(1-f)/t**2
    b = q/p + D*hi**2*(1-v)/p**2
    c = q/p + D*hi*(1 - (0 if tail else q*f))/(t*p)
    best = min(a, b)
    if c < best:
        best = (a*b - c*c)/(a + b - 2*c)
    if best*threshold < 1:
        stats["quadratic"] += 1
        return
    mid = (lo+hi)/2
    proof(r, k, tail, side, lo, mid, depth+1)
    proof(r, k, tail, side, mid, hi, depth+1)


def panel(r, k, tail):
    panels[tail] += 1
    if not tail and r == k and r in (3, 4):
        low, high = F(11, 10), F(67, 50) if r == 3 else F(7, 5)
        proof(r, k, tail, "basic", BOTTOM, low)
        proof(r, k, tail, "star", low, high)
        proof(r, k, tail, "path", low, high)
        proof(r, k, tail, "basic", high, TOP)
    else:
        proof(r, k, tail, "basic", BOTTOM, TOP)


def certify():
    assert (1/TOP + D) * F(10, 9) < 1
    for k in range(2, 16):
        for r in range(2, k+1):
            panel(r, k, 0)
    for r in range(2, 48):
        panel(r, max(16, r), 1)
    panel(48, 48, 2)
    assert panels == {0: 105, 1: 46, 2: 1}
    print("u^2 >= 48n: 2(L+1)/n > 1 + max(u/(9n),2/75) when r>=2")
    print("panels: exact=%d fixed-r-tail=%d joint-tail=%d" %
          (panels[0], panels[1], panels[2]))
    print("terminal intervals:", sum(stats.values()), "max depth:", max_depth)
    print("checks:", sorted(stats.items()))


def controls():
    # Symbolic d*alpha + j/7 in turns with irrational alpha: represent by (d,j).
    count = 0
    for a, b in product(range(1, 8), repeat=2):
        rows, cols = [0]*a, [0]*b
        paths, length = 0, a+b-1
        full = {(i-j, (u-v) % 7)
                for i, j, u, v in product(range(a), range(b), range(7), range(7))}
        for rises in combinations(range(length-1), a-1):
            i, j, visited = 0, b-1, set()
            for step in range(length):
                rows[i] += 1
                cols[j] += 1
                visited.add(i-j)
                if step < length-1:
                    if step in rises:
                        i += 1
                    else:
                        j -= 1
            assert (i, j) == (a-1, 0)
            assert len(visited) == length
            assert set(product(visited, range(7))) == full
            paths += 1
        assert all(z*a == length*paths for z in rows)
        assert all(z*b == length*paths for z in cols)
        count += paths
    # On one tag, equal cosines identify j and -j in the zero quotient phase.
    assert max(Counter(min(j, (-j) % 7) for j in range(7)).values()) == 2
    print("diagnostic paths (sharp AP x 7, exact row/column visits):", count)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("run without -O")
    certify()
    controls()
