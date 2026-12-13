"""Third search via modular intervals, with scores from path distances.

Python 3.10+, standard library, assertions required. No project code imported.
"""
from math import isqrt

if not __debug__:
    raise SystemExit("Enable assertions.")


def scores(n, copies, i=0):
    """Sum sorted path scores and then leaf distances, without path loss formulas."""
    length = n-1-copies
    center = length//2
    site = center-i
    pairs = length*(length+1)//2
    total = length+1

    def transmission(v):
        return v*(v-length) + pairs + copies*(1+abs(v-site))

    leaf = transmission(site)+n-2

    def segment(origin, direction, lo, hi, base):
        # Positions origin + direction*j have old ranks 2*j + base.
        if hi < lo:
            return 0
        side = 1 if 2*origin+direction*(lo+hi) >= 2*site else -1
        assert side*(origin+direction*lo-site) >= 0
        assert side*(origin+direction*hi-site) >= 0
        linear = direction*(2*origin-length+copies*side)
        constant = origin*(origin-length)+pairs+copies*(1+side*(origin-site))
        # On this segment the transmission is j^2 + linear*j + constant.
        def sums(k):
            first = k*(k+1)//2
            second = first*(2*k+1)//3
            mass = first*linear + second + (k+1)*constant
            moment = first*(first+constant) + second*linear
            return mass, moment

        start, first = sums(lo-1)
        stop, last = sums(hi)
        mass = stop-start
        score = 4*(last-first)+(2*base-total-1)*mass
        above = mass - leaf*(hi-lo+1)
        if lo*(lo+linear)+constant < leaf:
            if hi*(hi+linear)+constant <= leaf:
                above = -above
            else:
                r = (isqrt(linear*linear+4*(leaf-constant))-linear)//2
                assert lo <= r < hi
                above += 2*((r-lo+1)*leaf-(sums(r)[0]-start))
        return score + copies*above

    if copies == 2 and n % 2 == 0:
        return segment(center, -1, 0, center, 1) + segment(center+1, 1, 0, center, 2)
    # Single center followed by alternating old ranks, possibly a final singleton.
    start = transmission(center)
    score = (1-total)*start + copies*abs(start-leaf)
    swap = n % 2 if copies == 1 else 0
    score += segment(center, -1, 1, i, swap)
    score += segment(center, -1, i+1, center, swap)
    score += segment(center, 1, 1, length-center, 1-swap)
    return score


def literal(arms):
    """Build each tree edge by edge and sum all unordered score differences."""
    graph = [[]]
    for arm in arms:
        prev = 0
        for _ in range(arm):
            cur = len(graph)
            graph[prev].append(cur)
            graph.append([prev])
            prev = cur
    transmissions = []
    for source in range(len(graph)):
        layers = [(source, -1, 0)]
        for cur, prev, d in layers:
            layers.extend((v, cur, d+1) for v in graph[cur] if v != prev)
        transmissions.append(sum(d for _, _, d in layers))
    return sum(abs(a-b) for i, a in enumerate(transmissions) for b in transmissions[:i])


def small():
    assert literal((1, 2, 10)) == literal((2, 5, 6)) == 1448
    print("n=14 early outside tie 1448")
    ties = []
    checked = explicit = 0
    for n in range(5, 1024):
        b = scores(n, 2)
        m, e = divmod(n, 2)
        if n <= 90:
            assert b == literal((1, 1, (n-3)//2, (n-2)//2))
        for i in range(m-1):
            t = scores(n, 1, i)
            checked += 1
            if n <= 90:
                assert t == literal((1, m-1-i, m-1+e+i))
                explicit += 1
            if t == b:
                ties.append((n, i, b))
    print("comparisons", checked, "also by literal distances", explicit, "ties", ties)
    assert ties == [(27, 4, 21246), (86, 7, 2267292)]


def ceiling(x, y):
    return -((-x)//y)


def residues(lo, hi, a, b, w, cap):
    """All lo <= j <= hi with (a*j + b) mod w <= cap.

    Normalize the slope to [0,w/2] by reflecting j. Exchange j and the
    quotient until a small last interval can be enumerated, then lift.
    """
    # Original input index is r*j + s*t + offset, t the current quotient.
    r, s, offset = 1, 0, 0
    while True:
        aq, a = divmod(a, w)
        bq, b = divmod(b, w)
        if 2*a > w:
            aq += 1
            a -= w
        r += s*aq
        offset += s*bq
        if a < 0:
            a, r = -a, -r
            lo, hi = -hi, -lo
        if hi < lo:
            return
        if a == 0 or hi-lo < 8:
            for j in range(lo, hi+1):
                t, rem = divmod(a*j+b, w)
                if rem <= cap:
                    yield r*j+s*t+offset
            return
        lower, upper = ceiling(a*lo+b-cap, w), (a*hi+b)//w
        if lower > upper:
            return
        if a <= cap:
            for t in range(lower, upper+1):
                start = max(lo, ceiling(w*t-b, a))
                stop = min(hi, (w*t-b+cap)//a)
                for j in range(start, stop+1):
                    yield r*j+s*t+offset
            return
        # New index t, new quotient -j. The remainder is unchanged.
        r, s = s, -r
        a, w = -w, a
        lo, hi = lower, upper


def test_residues():
    count = 0
    for w in range(3, 31):
        for a in range(-w, w+1):
            for b in (-17, 0, 3, 29):
                for cap in (0, 1, w//4, w-1):
                    ans = sorted(residues(-11, 43, a, b, w, cap))
                    literal_list = [j for j in range(-11, 44) if (a*j+b) % w <= cap]
                    assert ans == literal_list
                    count += 1
    print("modular interval tests", count)


def search():
    W = 1 << 4237
    s, t, u = [isqrt(j*W*W) for j in (2, 3, 6)]
    # Directed upper bounds on alpha*W and 2*beta*W.
    A = ceiling(16*(s+1)-12*t-5*W, 3)
    B = ceiling(228*W-8*s-24*t-96*u, 9)
    visits = retained = wins = ties = 0
    print("h visits retained strict wins ties")
    for h in range(5, 2049):
        M = 1 << h
        cap = 80*(W//M)+16*(2*M+1)
        assert cap < 4*W
        for e in (0, 1):
            # x=2*j+e, z=4*t+e. The congruence is automatic.
            js = list(residues(M//2, M-1, 2*A, B+(A-W)*e, 4*W, cap))
            assert len(js) == len(set(js))
            for j in js:
                x = 2*j+e
                assert M <= x < 2*M
                visits += 1
                v, r = divmod(A*x+B-e*W, 4*W)
                assert r <= cap
                if (r-16*(x+1))*x > 80*W:
                    continue
                n = (x*x+4*v+e)//2
                if n < 1024:
                    continue
                assert n % 2 == e and x <= n-4
                retained += 1
                d = scores(n, 1, j)-scores(n, 2)
                wins += d > 0
                ties += d == 0
        if h % 256 == 0:
            print(h, visits, retained, wins, ties, flush=True)
    assert (retained, wins, ties) == (28575, 8819, 0)


if __name__ == "__main__":
    small()
    test_residues()
    search()
