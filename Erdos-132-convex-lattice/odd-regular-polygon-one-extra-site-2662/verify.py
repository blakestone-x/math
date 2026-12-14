"""Exact diagnostics for odd polygons; not a hypothesis of the proof."""
from math import isqrt


def identity(H, v):
    y = 1 + (1 - 2*v)*H
    Q = H*(1 - 2*v + 2*v**2) + 2*(1 - 2*v)
    X = 1 + H - 2*v*Q - 4*v**2
    Y = (Q + 2*v)**2 - 2*(1 + H)
    lhs = (y*X*Y - (y*y - 1)*(X**2 - 2*v**2*y*X + 2*v**4*y**2)
           - 2*X*(X - 2*v**2*y))
    C = (-v*(1 - 2*v)*(4*v**2 - 2*v + 1)*H**3
         + 2*(4*v**4 - 16*v**3 + 10*v**2 - 4*v + 1)*H**2
         + (-20*v**3 + 36*v**2 - 17*v + 6)*H
         + 2*(2*v - 1)*(3*v - 2))
    assert lhs == -2*H*v*(v-1)**2*C
    assert (C - v*H*(H+1)**2) % 2 == 0
    if H % 4 == 0:
        assert (C - 2*v) % 4 == 0


def field(h):
    # Prime congruent to 1 mod h and 3 mod 4. Search is capped.
    p = 2_000_000_000
    p += (1 + 2*h - p) % (4*h)
    for _ in range(1000):
        if all(p % k for k in range(2, isqrt(p)+1)):
            break
        p += 4*h
    else:
        raise AssertionError("prime search failed")
    for b in range(2, 1024):
        w = pow(b, (p-1)//h, p)
        if pow(w, h, p) == 1 and len({pow(w,j,p) for j in range(h)}) == h:
            return p, w
    raise AssertionError("root search failed")


def check(h):
    p, w = field(h)
    m = h//2
    fold = lambda i: min(i % h, (-i) % h)
    t = [(pow(w,i,p)+pow(w,-i,p)) % p for i in range(m+1)]
    assert p % 4 == 3 and len(set(t)) == m+1
    records = {}
    for i,a in enumerate(t):
        for j in range(1,m+1):
            D = (a*a - 4*t[j] + 4) % p
            r = pow(D, (p+1)//4, p)
            if r*r % p != D:
                continue
            for s in {r, -r}:
                x = (a+s)*((p+1)//2) % p
                assert (x*x - a*x + t[j] - 1) % p == 0
                if x not in (0,1,p-1):
                    records.setdefault(x, set()).add((i,j))
    found = {x:c for x,c in records.items() if len(c) >= 2}
    expected = {}
    if h % 3 == 0:
        d = h//3
        for l in range(1,m+1):
            if l == d:
                continue
            x = (-t[l]) % p
            pairs = {(fold(i), fold(2*i)) for i in (l-d,l+d)}
            assert len(pairs) == 2 and all(j > 0 for i,j in pairs)
            expected[x] = pairs
        assert len(expected) == m-1
    assert found == expected
    return p, w, len(found)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    # Both sides of the identity have individual degrees <= 4 and <= 8.
    for H in range(5):
        for v in range(9):
            identity(H, v)
    print("polynomial grid 5 x 9: pass")
    print("h prime root double-match-residues")
    for h in range(5,102,2):
        print(h,*check(h))
