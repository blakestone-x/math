"""Exact transition table and rigorous log densities. Run python3 density.py."""
from collections import defaultdict
from fractions import Fraction as F
from math import ceil, floor, gcd, isqrt

from independent_envelope import certify, log2, plans

if not __debug__:
    raise RuntimeError("Assertions required")


def plan(k):
    n, d = k
    return (3,)*(45-2*n-d)+(4,)*n+(d,)


def label(k):
    return f"4^{k[0]},{k[1]}"


def transitions():
    prev, point = None, F(45)
    for s in range(45, 90):
        rows = plans(s)
        parts = certify(rows, s)
        selected = {plan(k) for part in parts for k in part[2:4]}
        poly = {row[3]: row[:3] for row in rows if row[3] in selected}
        assert poly.keys() == selected
        del rows
        for l, u, p, q, extra in parts:
            assert point == l and (prev is None or prev == p)
            prev, point = q, u
            if p == q:
                assert extra is None
                continue
            a, b, c = (v-w for v, w in zip(poly[plan(p)], poly[plan(q)]))
            # Substitute r=x-s, divide by the signed content.
            b, c = b-2*a*s, c-b*s+a*s*s
            g = gcd(a,b,c) * (1 if a > 0 else -1)
            a, b, c = a//g, b//g, c//g
            disc = b*b-4*a*c
            assert a > 0 and gcd(a,b,c) == 1 and isqrt(disc)**2 < disc
            if extra:
                assert (a,b,c) == (1,-96,768) and extra == (9,13)
            yield p, q, extra, l, u, a, b, c
    assert point == 90


def isolate(l,u,a,b,c):
    def val(x):
        return (a*x+b)*x+c

    assert val(l)*val(u) < 0
    sign = val(l) > 0
    for _ in range(88):
        mid = (l+u)/2
        if (val(mid) > 0) == sign:
            l = mid
        else:
            u = mid
    assert val(l)*val(u) < 0
    return l, u


def natural_bounds(intervals):
    """Enclose B at all endpoints of this profile's winning intervals."""
    squares = [(a*a, b*b, c*c, d*d) for (a,b),(c,d) in intervals]
    low = sum(c-b for a,b,c,d in squares)/3
    high = sum(d-a for a,b,c,d in squares)/3
    vals = []
    for a,b,c,d in squares:
        vals.append((low/b, high/a))
        low, high = low+c-b, high+d-a
        vals.append((low/d, high/c))
    return [(fn(v[0] for v in vals), fn(v[1] for v in vals))
            for fn in (min, max)]


def main():
    changes = list(transitions())
    assert len(changes) == 29 and sum(e is not None for _,_,e,*_ in changes) == 1
    assert changes[0][0] == changes[-1][1]
    print("Phase x, primitive polynomial a*x^2+b*x+c, open isolating interval")
    print("left      right        a        b         c       (l,u)    extra tie")
    # Round intermediate log bounds outwards on a finer grid before summing.
    scale = 10**26
    def log_bounds(l,u):
        return floor(scale*log2(l)[0]), ceil(scale*log2(u)[1])

    low, high = defaultdict(int), defaultdict(int)
    def add(p, start, end):
        assert end[0] > start[1]
        low[p] += end[0]-start[1]
        high[p] += end[1]-start[0]

    spans = defaultdict(list)
    prev = (F(45),F(45))
    last = log_bounds(*prev)
    for p,q,e,l,u,a,b,c in changes:
        print(f"{label(p):9} {label(q):9} {a:4} {b:9} {c:10}   ({l},{u})"
              + (f"    {label(e)}" if e else ""))
        root = isolate(l,u,a,b,c)
        spans[p].append((prev,root))
        prev = root
        current = log_bounds(*root)
        add(p, last, current)
        last = current
    spans[changes[-1][1]].append((prev,(F(90),F(90))))
    add(changes[-1][1], last, log_bounds(F(90),F(90)))
    assert len(low) == 25 and (9,13) not in low
    assert sum(low.values()) < scale < sum(high.values())
    print("\nProfile   logarithmic density (strict lower and upper bounds)")
    profiles = sorted(low, key=lambda k: k[::-1])
    for p in profiles:
        l, u = floor(F(low[p],10**6)), ceil(F(high[p],10**6))
        assert 0 < l < u < 5*10**19 and u-l == 1
        print(f"{label(p):9} 0.{l:020d}  0.{u:020d}")
    print("The 25 exact densities sum to 1. The exceptional profile 4^9,13 has density 0.")

    print("\nProfile   lower natural density [bounds]            upper natural density [bounds]")
    for p in profiles:
        bot, top = natural_bounds(spans[p])
        assert bot[1] < F(low[p],scale) < F(high[p],scale) < top[0]
        def show(z):
            l, u = floor(z[0]*10**16), ceil(z[1]*10**16)
            assert 0 < l < u < 10**16 and u-l == 1
            return f"[0.{l:016d},0.{u:016d}]"
        print(f"{label(p):9} {show(bot)}  {show(top)}")


if __name__ == '__main__':
    main()
