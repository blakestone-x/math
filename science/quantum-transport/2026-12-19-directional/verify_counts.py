"""Directed-probe bounds using integer and rational arithmetic only. Python 3.11+."""

from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def floor(x):
    return x.numerator // x.denominator


def ceil(x):
    return -floor(-x)


def divup(a, b):
    return -((-a) // b)


def atan_inverse(n, terms):
    return sum(F((-1)**j, n**(2*j+1) * (2*j+1)) for j in range(terms))


S = 10**22
G = 8192       # log-odds grid
H = 1024       # energy grid
K = 12 * G     # log-odds clipping index
SQRT2 = isqrt(2*S*S)


def sqrt_low(x):
    return F(isqrt(floor(x*S*S)), S)


pi0 = 16 * atan_inverse(5, 20) - 4 * atan_inverse(239, 21)
pi1 = 16 * atan_inverse(5, 21) - 4 * atan_inverse(239, 20)
c0 = F(floor(S * pi0**2 / 6), S)
c1 = F(ceil(S * pi1**2 / 6), S)
assert pi0 < pi1 and F(6999, 10000) < sqrt_low(4+2*c0)-2 < sqrt_low(4+2*c1)-2+F(1,S) < F(7, 10)


def make_tables():
    # exp(1/(2G)) with positive Taylor terms and a geometric tail.
    z = F(1, 2*G)
    s = u = F(1)
    for i in range(1, 8):
        u *= z / i
        s += u
    elo = floor(S*s)
    ehi = ceil(S*(s+2*u*z/8))
    low = [S]
    high = [S]
    angle = [0]
    for j in range(1, K+1):
        low.append((low[-1]*elo)//S)
        high.append(divup(high[-1]*ehi, S))
        denominator = high[j] + divup(S*S, low[j])
        angle.append(angle[-1] + S*S//(G*denominator))
    phi = [-x for x in reversed(angle[1:])] + angle
    f_lo = [S**3//(S*S + y*y) for y in high]
    f_hi = [divup(S**3, S*S + y*y) for y in low]
    return high, phi, f_lo, f_hi


HIGH, PHI, F_LO, F_HI = make_tables()


def rectangle(mu0, mu1, t0, t1):
    # Store potential and temperature in units of 1/S.
    # Evaluate (E-mu)/T on a cell [j,j+1]/H.
    return floor(S*mu0), ceil(S*mu1), floor(S*t0), ceil(S*t1)


def odds(j, rect, clip):
    m0, m1, t0, t1 = rect
    a = (j*S-m1*H)*G
    b = ((j+1)*S-m0*H)*G
    x0 = a//(H*(t1 if a >= 0 else t0))
    x1 = divup(b, H*(t0 if b >= 0 else t1))
    if clip:
        return max(-K, min(K, x0)), max(-K, min(K, x1))
    return x0, x1


def cell_lengths(rects):
    cells = []
    for j in range(-26*H, 27*H):
        ends = []
        for idx, r in enumerate(rects):
            a, b = odds(j, r, True)
            ends.append((a, b, 1 if idx < 2 else -1))
        ends.sort()
        # An uncovered gap between endpoint boxes has a known crossing count.
        w = d = 0
        prev = -K
        for a, b, sign in ends:
            if a > prev and w:
                gap = PHI[K+a] - PHI[K+prev]
                d += gap if abs(w) == 1 else gap*SQRT2//S
            prev = max(prev, b)
            w += sign
        assert w == 0
        if d:
            bound = divup(HIGH[max(abs(ends[0][0]), abs(prev))], 2)
            cells.append((d, bound))
    return cells


def lower(p, target):
    m = target - 1
    A = 5 - (p+p*p/4)/c1
    s = sqrt_low(2*A) + F(1, S)
    ds = 2*c1*(s-3)
    q = F(3)
    for iteration in range(1, 13):
        r = sqrt_low(2*A-q*q) + F(1, S)
        t0, t1 = (q-r)/2, (s+r)/2
        rects = [rectangle(0,0,2,2), rectangle(2,2,1,1),
                 rectangle(-F(35,100),-p/2,t0,t1),
                 rectangle(2+p/2,F(235,100),t0,t1)]
        cells = cell_lengths(rects)
        raw = sum(d*d*S//(2*(m+3)*S*S + C*d) for d,C in cells)
        cost = F(raw, S*H)
        if cost > ds:
            return iteration, cost, ds
        q = max(q, 3+cost/(2*c1))
    raise RuntimeError(f"could not eliminate {m} probes")


def original_cost(T, I, t0, t1, n):
    # Uniform interpolation of natural Fermi parameters.
    R = max(abs(T-t0), abs(T-t1))
    factor = (I*I/2+c1*R**2)*T*t1 / n**2
    prev = t0
    total = 0
    for j in range(1,n+1):
        new = t0 + (T-t0)*j/n
        total += ceil(S*factor/(new*prev**2))
        prev = new
    return F(total, S)


def removed(rects, nH, nC):
    savings = [0, 0]
    for j in range(4*H, 15*H):
        a, b, c, d = [odds(j, r, False) for r in rects]
        left = max(a[1], d[1])
        right = min(b[0], c[0])
        for i, (x, y, n) in enumerate(((a, c, nH), (d, b, nC))):
            lo = max(0, y[0]-x[1])
            hi = max(0, y[1]-x[0])
            margin = divup(hi,n)
            l, r = left+margin, right-margin
            if 0 <= l < r <= K and 0 < lo <= hi < G*n:
                diff = max(0,F_LO[l]-F_HI[r])
                savings[i] += lo*(G*n-hi)*diff//(2*(G*n)**2)
    return F(sum(savings), H*S)


def upper(p, nH, nC):
    I = p/2
    t0 = sqrt_low((5 - (p+I*I)/c0)/2)
    t1 = sqrt_low((5 - (p+I*I)/c1)/2) + F(1, S)
    entropy_min = 2*c0*(2*t0-3)
    rects = [rectangle(0,0,2,2), rectangle(2,2,1,1),
             rectangle(-I,-I,t0,t1), rectangle(2+I,2+I,t0,t1)]
    base = original_cost(2, I, t0, t1, nH) + original_cost(1, I, t0, t1, nC)
    saved = removed(rects, nH, nC)
    return nH+nC, base, saved, entropy_min


if __name__ == "__main__":
    rows = [
        (F(69, 100), 72, 51, 61,
         (9064673351, 8957290962, 11808202103, 2998632641, 8957290961)),
        (F(699, 1000), 815, 497, 600,
         (879035941, 877816579, 1210265552, 335807518, 877816578)),
        (F(6999, 10000), 10650, 6380, 7700,
         (68106926, 68020382, 94330557, 26412475, 68020381)),
    ]
    for p, lo, nh, nc, expected in rows:
        iterations, cost, ceiling = lower(p, lo)
        hi, base, saved, floor_s = upper(p, nh, nc)
        certificate = (floor(cost*10**12), ceil(ceiling*10**12),
                       ceil(base*10**12), floor(saved*10**12),
                       floor(floor_s*10**12))
        assert certificate == expected and iterations == 3
        assert cost > ceiling
        assert base - saved < floor_s
        print(f"PASS p={p}  {lo} <= probes <= {hi}  {certificate}")
