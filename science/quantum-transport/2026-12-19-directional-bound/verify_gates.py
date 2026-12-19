"""Exact certificates for physical return gates. Standard-library Python 3.9+."""

from fractions import Fraction as Q
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Enable assertions")

SCALE = 10**28


def outward(lo, hi):
    """Enclose two rational endpoints on the working grid."""
    return Q((SCALE*lo)//1, SCALE), -Q((-SCALE*hi)//1, SCALE)


def fermi(x):
    """Enclose 1/(1+exp(x)) with rational arithmetic."""
    z = abs(x)/32
    assert 0 <= z <= 3
    term = total = Q(1)
    for k in range(1, 41):
        term *= z/k
        total += term
    lo, hi = outward(total, total + 2*term*z/41)
    for _ in range(5):
        lo, hi = outward(lo*lo, hi*hi)
    l, h = outward(1/(1+hi), 1/(1+lo))
    return (l, h) if x >= 0 else (1-h, 1-l)


def bias_weight(v):
    """Lower bound on K(v)/K_* from a bracket of the maximizing root."""
    left = Q("3.2436373501994747")
    right = Q("3.2436373501994748")
    assert left*(1-2*fermi(left)[0]) < 3 < right*(1-2*fermi(right)[1])
    assert v > 0
    lower = v**3*fermi(v)[0]*(1-fermi(v)[1])
    upper = right**3*fermi(left)[1]*(1-fermi(right)[0])
    return lower/upper


def chord(ratio, v, ell, sa, sb):
    """Outward enclosures of the two return fractions."""
    assert ratio > 1 and ell > 0
    xh = v - ell/(ratio-1)
    h, c = fermi(xh), fermi(xh-ell)
    fa, fb = fermi(xh-sa*ell), fermi(xh-(1-sb)*ell)
    assert c[0] > h[1]
    al = (fa[0]-h[1])/(c[1]-h[0])
    ah = (fa[1]-h[0])/(c[0]-h[1])
    bl = (c[0]-fb[1])/(c[1]-h[0])
    bh = (c[1]-fb[0])/(c[0]-h[1])
    assert 0 < al <= ah < 1 and 0 < bl <= bh < 1
    return al, ah, bl, bh


def moments(x, y, s, i):
    """Compute local unit-gate moments for one probe."""
    dx, dy = x[i]-x[i+1], y[i+1]-y[i]
    assert dx > 0 and dy > 0 and 0 < s < 1
    t, u = (x[i]+x[i+1])/2, (y[i]+y[i+1])/2
    j = (s*t+(1-s)*u)*dx*dy/(dx+dy)
    low = t*j+s*dx**3/12
    high = u*j+(1-s)*dy**3/12
    assert j > 0 and high > low
    return j, low, high, high-low


def product(lo, hi, factor):
    return min(lo*factor, hi*factor), max(lo*factor, hi*factor)


def prove(row):
    ratio, scale = row["ratio"], row["scale"]
    v = Q(row["v"], scale)
    xa, ya, xb, yb, sa, sb, ell = (
        [Q(n, scale) for n in row[key]]
        for key in ("xa", "ya", "xb", "yb", "sa", "sb", "ell")
    )
    m = len(ell)
    assert m == len(sa) == len(sb)
    assert all(len(knots) == m+1 for knots in (xa, ya, xb, yb))
    assert 0 < min(xa[0], xb[0])
    assert max(xa[0], xb[0]) < min(ya[0], yb[0])
    il = (yb[0]**2-xa[0]**2+ya[0]**2-xb[0]**2)/2
    dl = dh = (yb[0]**3-xa[0]**3+ya[0]**3-xb[0]**3)/3
    for i in range(m):
        ja, la, _, wa = moments(xa, ya, sa[i], i)
        jb, _, hb, wb = moments(xb, yb, sb[i], i)
        al, ah, bl, bh = chord(ratio, v, ell[i], sa[i], sb[i])
        rl, rh = min(wa/ah, wb/bh), min(wa/al, wb/bl)
        tal, tah = rl*al/wa, min(Q(1), rh*ah/wa)
        tbl, tbh = rl*bl/wb, min(Q(1), rh*bh/wb)
        assert 0 < tal <= tah <= 1 and 0 < tbl <= tbh <= 1
        il += ((tal*ja + tbl*jb)*SCALE//1)/Q(SCALE)
        lal, lah = product(tal, tah, la)
        hbl, hbh = product(tbl, tbh, hb)
        dl, dh = outward(dl+lal+hbl+rl*(1-bh), dh+lah+hbh+rh*(1-bl))
    assert il > 0 and dh >= dl > 0
    lower = bias_weight(v)*Q(8, 9)*il**3/dh**2
    return ratio, 2+2*m, lower


def main():
    rows = json.loads(Path(__file__).with_name("gates.json").read_text())
    targets = {
        (2, 4): '2.10054281', (2, 66): '2.15050919',
        (4, 12): '2.19571510', (10, 12): '2.26934887',
        (20, 66): '2.34963493', (50, 66): '2.39701985',
        (199, 4): '2.19632462', (199, 66): '2.43059064',
        (19999, 66): '2.44448907',
    }
    for row in rows:
        r, n, c = prove(row)
        target = targets.pop((r,n))
        assert c > Q(target)
        print(f"temperature ratio {r:6d}  probes {n:2d}  certified > {target}")
    assert not targets


if __name__ == "__main__":
    main()
