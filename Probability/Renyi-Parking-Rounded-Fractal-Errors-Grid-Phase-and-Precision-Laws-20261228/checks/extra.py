"""Integer-only enclosures for the one-pixel prediction. See extra.md."""

from fractions import Fraction as F
from math import factorial

DEPTH = 8
BITS = 160
Q = 1 << BITS
R = 8 ** DEPTH
B = 504 * 256 ** DEPTH  # common denominator for cumulative moments
CUT = 6                 # first small shell treated as a geometric tail


def ceildiv(a, b):
    return -(-a // b)


def decay(a, b):
    """Enclose Q exp(-a/b) between integers."""
    assert a >= 0 and b > 0
    if a >= BITS * b:
        return 0, 1  # e > 2
    d = b << 16
    # Horner intervals for the degree-20 Taylor polynomial at -a/d.
    lo = hi = Q
    for k in range(20, 0, -1):
        lo, hi = Q - ceildiv(a*hi, d*k), Q - (a*lo // (d*k))
    # 0 <= a/d < 1/256, so the next term has size less than 1/Q.
    lo -= 1
    assert 0 <= lo <= hi <= Q
    for _ in range(16):
        lo, hi = lo*lo // Q, ceildiv(hi*hi, Q)
    return lo, hi


def prefixes(m, a=1, w=1):
    """Center a/R, mass w/4^DEPTH, in strictly increasing order."""
    if not m:
        yield a, w
        return
    yield from prefixes(m-1, 8*a-1, w)
    yield from prefixes(m-1, 8*a, 2*w)
    yield from prefixes(m-1, 8*a+1, w)


def shells():
    f = B // 504
    rows = []
    for a, w in prefixes(DEPTH):
        v = 126*a*a + 1
        df = w*v
        # Mean of 1/X under dF is r/v. Its range is at most s/u.
        r, s, u = 126*a*R, 14*R, 49*a*a-1
        f += df
        rows.append((f, df, r, v, s, u))
    assert len(rows) == 3**DEPTH and 504*f == 128*B
    return rows


def integral(rows, p, q):
    """Enclose Q E[X exp(-p F(X)/q)] using a covariance bound."""
    left = decay(p, 504*q)
    lo = hi = 0
    for f, df, r, v, s, u in rows:
        right = decay(p*f, B*q)
        d0, d1 = max(0, left[0]-right[1]), left[1]-right[0]
        assert 0 <= d0 <= d1
        lo += 4*r*q*d0 // (v*p)
        hi += ceildiv(4*r*q*d1, v*p) + ceildiv(2*df*s*d1, B*u)
        left = right
    return lo, hi


def coefficient(rows, z):
    """Return lower and upper integer bounds for Q C(z)."""
    assert 1 <= z <= 128
    lo, hi = 0, 1  # shells ell <= -3 contribute less than 1/Q
    for ell in range(-2, CUT):
        i, j = max(0, -ell), max(0, ell)
        a, b = integral(rows, z*128**i, 128**j)
        lo += a * 16**i // (2 * 16**j)
        hi += ceildiv(b * 16**i, 2 * 16**j)
    # Small shells, sandwich exp(-v) between 1-v and 1.
    lo += 8*Q // (15*16**CUT)
    hi += ceildiv(8*Q, 15*16**CUT)
    lo -= ceildiv(Q*z*128*2048, 1008*2047*2048**CUT)
    assert 0 < lo <= hi
    return lo, hi


def normalization(z):
    """Enclose Q z^(4/7) by seventh-power comparisons."""
    n = Q**7 * z**4
    lo, hi = Q, 16*Q+1
    while hi-lo > 1:
        m = (lo+hi)//2
        if m**7 <= n:
            lo = m
        else:
            hi = m
    assert lo**7 <= n < hi**7
    return lo, hi


def display(lo, hi, places=11):
    d = 10**places
    def decimal(x):
        return f"{x//d}.{x%d:0{places}d}"
    return f"[{decimal(lo*d//Q)}, {decimal(ceildiv(hi*d, Q))}]"


def harmonic_bounds():
    """Rational inequalities used in the shape proof in extra.md."""
    a, b = F(7, 6), F(56, 55)
    c, d = F(28, 31), F(7, 8)
    f0 = 1 + F(126*49+1, 256)
    f1 = f0 + F(2*(126*64+1), 256)
    assert f0 < 26 and f1 < 89
    assert 26**3 < F(9, 2)**7 and 89**3 < 7**7
    assert F(9,2)*(a-b) + 7*(b-c) + 8*(c-d) < F(7,4)
    assert (F(35,6)+F(7,4))/(F(35,6)-F(7,4)) == F(13,7)
    # Lower bound pi > 3.14 and positive Taylor sums for exp.
    pi0, l2 = F(314,100), F(694,1000)
    assert sum(l2**j/factorial(j) for j in range(6)) > 2
    assert pi0**2/(7*l2) > F(202,100)
    assert sum(F(202,100)**j/factorial(j) for j in range(8)) > F(15,2)
    assert 1 + (F(3,7)*7*l2/(2*pi0))**2 < F(14,13)**2
    r = F(2,15)
    assert 8 < F(17,6)**2 and 27 < F(26,5)**2
    assert F(4,3)**3*r**2 < F(21,100)**2
    assert F(17,6)*r + F(26,5)*r*r/F(79,100) < F(1,2)


def main():
    rows = shells()
    print(f"depth {DEPTH}, {len(rows)} cylinders per shell, {BITS} bits")
    print("  z             C(z)                             H(z) = z^(4/7) C(z)")
    h = {}
    for k in range(8):
        z = 2**k
        a, b = coefficient(rows, z)
        u, v = normalization(z)
        h[z] = (a*u//Q, ceildiv(b*v, Q))
        print(f"{z:3}  {display(a,b)}     {display(*h[z])}")
    assert max(h[1][0], h[128][0]) <= min(h[1][1], h[128][1])
    top = max(h, key=lambda z: h[z][0])
    bottom = min(h, key=lambda z: h[z][1])
    a, b = h[top]
    u, v = h[bottom]
    assert (top, bottom) == (8, 64) and 4*a > 5*v
    print(f"H({top}) / H({bottom}) in {display(a*Q//v, ceildiv(b*Q, u))}")
    harmonic_bounds()
    print("Rational inequalities for the critical-point count passed.")


if __name__ == "__main__":
    main()
