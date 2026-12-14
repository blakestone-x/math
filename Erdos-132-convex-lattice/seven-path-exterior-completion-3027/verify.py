"""Directed-integer P7 exterior completion and sharp witness for 3027. Standard library only."""
from collections import Counter
from sys import argv
from functools import lru_cache
from math import factorial, isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

S = 10**8
U = S*S
PI_UP = (22*S+6)//7



def up(a, b):
    assert b > 0
    return -((-a)//b)


def root_up(n):
    r = isqrt(n)
    return r + (r*r != n)


# Taylor polynomial of degree n for sine (odd n) or cosine (even n).
# Input z represents z/S. Return numerator and denominator for S*P_n(z/S).
coeff = {n: [(-1)**(j//2)*(factorial(n)//factorial(j))*S**(n-j)
             for j in range(n, -1, -2)] for n in (14, 15, 16, 17)}
denom = {n: factorial(n)*S**(n-1) for n in coeff}


def series(n, z):
    assert 0 <= z <= 2*S
    v = 0
    for c in coeff[n]:
        v = v*(z*z)+c
    return (v*z if n % 2 else v), denom[n]


@lru_cache(maxsize=131072)
def cs(z):
    x, d = series(14, z)
    return x//d, up(*series(16, z))


@lru_cache(maxsize=131072)
def sn(z):
    x, d = series(15, z)
    return x//d, up(*series(17, z))


@lru_cache(maxsize=1024)
def angle(p, q):
    # acos(p/q), bracketed by directed cosines on [0,1].
    assert cs(0)[0]*q > p*S > cs(S)[1]*q
    a, b = 0, S
    while a+1 < b:
        z = (a+b)//2
        if cs(z)[0]*q > p*S:
            a = z
        else:
            b = z
    c, d = 0, S
    while c+1 < d:
        z = (c+d)//2
        if cs(z)[1]*q < p*S:
            d = z
        else:
            c = z
    assert cs(a)[0]*q > p*S > cs(d)[1]*q and a < d
    return a, d


def scale(l, h, a, b):
    # [l,h] nonnegative times signed [a,b], all at scale S.
    assert 0 <= l <= h and a <= b
    return min(l*a, h*a)//S, up(max(l*b, h*b), S)


def neg(v):
    a, b, c, d = v
    return -b, -a, -d, -c


def add(v, w):
    return v[0]+w[0], v[1]+w[1], v[2]+w[2], v[3]+w[3]


def sub(v, w):
    return add(v, neg(w))


def vec(l, h, a, b):
    # Radius [l,h] and bearing [a,b], positive sines on [0,2] except at 0.
    assert 0 <= a <= b <= 2*S
    c0, c1 = cs(b)[0], cs(a)[1]
    s0 = min(sn(a)[0], sn(b)[0])
    s1 = sn(b)[1] if c0 >= 0 else sn(a)[1] if c1 <= 0 else S
    return (*scale(l, h, c0, c1), *scale(l, h, s0, s1))


def lensq(v):
    a, b, c, d = v
    assert a <= b and c <= d
    return (max(a, -b, 0)**2 + max(c, -d, 0)**2,
            max(-a, b)**2 + max(-c, d)**2)


def shift(dl, dh, xl, xh):
    assert 0 <= xl <= xh <= S < dl <= dh
    return ((isqrt(4*dl*dl-xl*xl) - root_up(4*U-xl*xl))//2,
            up(root_up(4*dh*dh-xh*xh) - isqrt(4*U-xh*xh), 2))


def initial():
    dl, dh = 1067*S//1000, 1097*S//1000
    assert 1732**2 < 3*1000**2
    assert 1067**2 * 169 < 1000**2*(169+1) + 1732*1000*13
    tl = angle(dl+S, 2*dl)[0]
    th = angle(dh+S, 2*dh)[0]
    assert 4*angle(S, dh)[0] + isqrt(24*th*th) > PI_UP
    a, b = 5*S//100, 91*S//100
    assert 2*dl*sn(b//2)[0] > (2*S-dl)*S
    assert a*b < tl*tl
    assert PI_UP - 4*angle(S, dl)[0] < 2*S
    assert shift(dh, dh, S, S)[1]*2 < S
    assert all(7 + 11*(n+1) > n*(n-1)//2 for n in range(11, 25))
    return [dl] + [a]*5, [dh] + [b]*5


@lru_cache(maxsize=16384)
def basecost(dl):
    tl = angle(dl+S, 2*dl)[0]
    t2 = tl*tl
    W = PI_UP - 4*angle(S, dl)[0]
    return W, tl, t2, (0, 0, 2*tl, isqrt(8*t2), 4*tl, isqrt(24*t2))


def contract(l, h):
    W, tl, t2, cost = basecost(l[0])
    if W < cost[5]:
        return False

    def low(a, b):
        if a > b:
            return 0
        return max(sum(l[a:b+1]), cost[b-a+1])

    for _ in range(3):
        if sum(l[1:]) > W:
            return False
        for k in range(1, 6):
            left = low(1, k-1)
            h[k] = min(h[k], W-left-low(k+1, 5))
            if h[k] < l[k]:
                return False
            if k == 5:
                continue
            m = W-left-low(k+2, 5)
            if m < 2*tl:
                return False
            top = up(m + root_up(m*m-4*t2), 2)
            h[k] = min(h[k], top, m-l[k+1])
            h[k+1] = min(h[k+1], top, m-l[k])
            if h[k] < l[k] or h[k+1] < l[k+1]:
                return False
            l[k] = max(l[k], t2//h[k+1])
            l[k+1] = max(l[k+1], t2//h[k])
            if h[k] < l[k] or h[k+1] < l[k+1]:
                return False
    return sum(l[1:]) <= W


def exterior(l, h, q, threshold, bands, W):
    """Bound the diameter of the entire possible locus for an exterior point."""
    dl, dh = l[0], h[0]
    assert len(bands) == 9 and bands[-1] == (dl*dl, dh*dh)
    assert all(hi <= U for lo, hi in bands[:-1])
    options = [(0, threshold)] + bands[:-1]
    sites = [(0, 0, 0, 0)]
    shifts = []
    lo = hi = 0
    for k in range(6):
        if k in q:
            v = vec(*q[k], lo+l[k]//2, min(W, hi+up(h[k], 2)))
            shifts.append((sub if k % 2 else add)(sites[k], v))
        if k:
            lo += l[k]
            hi += h[k]
        v = vec(dl, dh, lo, min(W, hi))
        sites.append((sub if k % 2 else add)(sites[k], v))
    sites.extend(shifts)
    assert len(sites) == 9

    def possible(cell):
        for p in sites:
            a, b = lensq(sub(cell, p))
            if not any(a <= top and b >= low for low, top in options):
                return False
        return True

    cells = [(dl-S, S, -S, S)]
    for level in range(1, 9):
        new = []
        for a, b, c, d in cells:
            x, y = (a+b)//2, (c+d)//2
            for box in ((a, x, c, y), (a, x, y, d), (x, b, c, y), (x, b, y, d)):
                if possible(box):
                    new.append(box)
        if len(new) > 256:
            return None
        cells = new
        # Includes both endpoints in the same cell, and shared boundaries.
        if all(lensq(sub(p, r))[1] < dl*dl for p in cells for r in cells):
            return "ext" + str(level)
    return None


def evaluate(i, j, l, h, depth):
    if not contract(l, h):
        return "angle"
    dl, dh = l[0], h[0]
    W = basecost(dl)[0]
    xl, xh = [0]*6, [0]*6
    for k in range(1, 6):
        a, b = scale(2*dl, 2*dh, sn(l[k]//2)[0], sn(up(h[k], 2))[1])
        xl[k], xh[k] = a, b
        assert 0 < a <= b <= S
        if xl[k] > 2*S-dl:
            return "span"
    q = {r: shift(dl, dh, xl[r], xh[r]) for r in (i, j)}
    cap = max(q[i][1], q[j][1])
    if cap*13 < S:
        return "shift"
    threshold = 4*cap*cap
    ranks = [(dl*dl, dh*dh), (U, U)]

    def put(a, b):
        if a > U or b < 0:
            return False
        assert a <= b
        ranks.append((max(0, a), min(b, U)))
        return True

    for k in range(1, 6):
        a, b = xl[k], xh[k]
        if not put(a*a, b*b):
            return "unit"
        if k <= 4:
            # Three consecutive edges; subtract H at upper and lower turns.
            c = cs((h[k]+h[k+1])//2)[1]
            C = cs(up(l[k]+l[k+1], 2))[0]
            A = dl*dl - up(2*b*xh[k+1]*c, S)
            B = dh*dh - (2*a*xl[k+1]*C)//S
            if not put(A, B):
                return "unit"
        if k <= 3:
            # Four edges, as two two-edge chords.
            g, G = xl[k+2], xh[k+2]
            c = cs(up(h[k]+h[k+2], 2)+h[k+1])[0]
            C = cs((l[k]+l[k+2])//2+l[k+1])[1]
            A = a*a+g*g + (2*min(a*g*c, b*G*c))//S
            B = b*b+G*G + up(2*max(a*g*C, b*G*C), S)
            if not put(A, B):
                return "unit"

    def chord(a, b, ya=False, yb=False):
        # Rotate into the frame of the central lifted bearing phi_c.
        c = (a+b-1)//2
        result = (dl, dh, 0, 0)
        if c % 2:
            result = neg(result)
        t = T = 0
        for k in range(c-1, a-1, -1):
            t += l[k+1]
            T += h[k+1]
            x, X, y, Y = vec(dl, dh, t, min(T, W))
            result = (sub if k % 2 else add)(result, (x, X, -Y, -y))
        if ya:
            x, X, y, Y = vec(*q[a], t+l[a]//2, min(T+up(h[a], 2), W))
            result = (add if a % 2 else sub)(result, (x, X, -Y, -y))
        t = T = 0
        for k in range(c+1, b):
            t += l[k]
            T += h[k]
            v = vec(dl, dh, t, min(T, W))
            result = (sub if k % 2 else add)(result, v)
        if yb:
            v = vec(*q[b], t+l[b]//2, min(T+up(h[b], 2), W))
            result = (sub if b % 2 else add)(result, v)
        return put(*lensq(result))

    for r in (i, j):
        ml, mh = q[r]
        for sign in (-1, 1):
            k = r+sign
            if not 1 <= k <= 5:
                continue
            a, b = xl[k], xh[k]
            s = sn((l[r]+l[k])//2)[0]
            t = sn(up(h[r]+h[k], 2))[1]
            if not put(a*a+ml*ml-up(2*mh*b*t, S),
                       b*b+mh*mh-(2*ml*a*s)//S):
                return "unit"

    def pack():
        end, bands = threshold, []
        for a, b in sorted(ranks, key=lambda x: x[1]):
            if a > end:
                end = b
                bands.append((a, b))
                if len(bands) == 10:
                    break
        return bands

    if len(pack()) == 10:
        return "early"
    if not chord(0, 5) or not chord(1, 6) or not chord(0, 6):
        return "unit"
    for r in (i, j):
        for x in range(r-3, -1, -1):
            if not chord(x, r, yb=True):
                return "unit"
        for x in range(r+3, 7):
            if not chord(r, x, ya=True):
                return "unit"
    if not chord(i, j, True, True):
        return "unit"
    bands = pack()
    if len(bands) == 10:
        return "rank"
    if len(bands) == 9 and depth >= 42:
        return exterior(l, h, q, threshold, bands, W)
    return None


def cover(i, j):
    counts, depth = Counter(), 0
    stack = [(*initial(), 0)]
    while stack:
        l, h, d = stack.pop()
        depth = max(depth, d)
        result = evaluate(i, j, l, h, d)
        if result is not None:
            counts[result] += 1
            continue
        widths = [y-x for x, y in zip(l, h)]
        weights = [20*w for w in widths]
        weights[0] = 140*widths[0]
        weights[i] = 29*widths[i]
        k = weights.index(max(weights))
        if widths[k] < 2 or d >= 96:
            raise RuntimeError(("unresolved", i, j, l, h, d))
        mid = (l[k]+h[k])//2
        hi, lo = h.copy(), l.copy()
        hi[k] = lo[k] = mid
        stack.append((lo, h, d+1))
        stack.append((l, hi, d+1))
        counts["split"] += 1
    assert sum(counts.values()) == 1 + 2*counts["split"]
    print("mask", i, j, "boxes", sum(counts.values()), "depth", depth,
          sorted(counts.items()), flush=True)


def witness():
    # z = 2 cos(pi/11). F_k = cos((2k+1)*pi/22) / cos(pi/22).
    def F(z):
        a, b = 1, z-S
        for _ in range(2, 6):
            a, b = b, z*b-U*a
        return b
    zl, zu = 191898*S//100000, 191899*S//100000
    assert F(zl) < 0 < F(zu) and 2*U < zl*zl
    dl, dh = U//(zu-S), up(U, zl-S)
    xl = dl*isqrt(S*(2*S-zu))//S
    xh = up(dh*root_up(S*(2*S-zl)), S)
    ql, qh = shift(dl, dh, xl, xh)
    assert 13*ql > S
    pl = S-up(qh*root_up(S*(2*S+zu)), dl)
    ph = S-ql*isqrt(S*(2*S+zl))//dh
    assert 0 < pl <= ph < S
    A = {1: (dl, dh), 2: (xl, xh), 3: (S, S),
         4: (zl*xl//S, up(zu*xh, S)), 5: (zl-dh, zu-dl)}
    B = {k: (isqrt(ql*ql+pl*a*a//S), root_up(qh*qh+up(ph*b*b, S)))
         for k, (a, b) in A.items() if k >= 2}
    C = (pl*xl//S, up(ph*xh, S))
    high = sorted(list(A.values()) + list(B.values()) + [C])
    assert len(high) == 10 and high[0][0] > 2*qh
    assert all(a <= b for a, b in high)
    assert all(p[1] < r[0] for p, r in zip(high, high[1:]))
    assert high[-2] == (S, S) and high[-1] == (dl, dh)

    def sep(a, b):
        return min((a-b) % 11, (b-a) % 11)
    home = set(range(7))
    ext = {8, 9}
    assert all(sep(a, b) >= 2 for a in home for b in ext)
    assert {sep(a, b) for a in home for b in home if a != b} == set(range(1, 6))
    assert {sep(a, b) for a in (2, 4) for b in home} == set(range(5))
    assert {sep(a, b) for a in (2, 4) for b in home | ext} == set(range(6))
    print("witness q bracket times 1e8", ql, qh,
          "local high 9; including exterior high 10, B5", B[5], flush=True)


masks = [(2, 4), (2, 3), (1, 5), (1, 4), (1, 3), (1, 2)]
if __name__ == "__main__":
    assert set(masks) | {(6-j, 6-i) for i, j in masks} == {
        (i, j) for i in range(1, 6) for j in range(i+1, 6)}
    if len(argv) == 1:
        witness()
        for i, j in masks:
            cover(i, j)
    elif argv[1:] == ["witness"]:
        witness()
    else:
        i, j = map(int, argv[1:])
        assert (i, j) in masks
        cover(i, j)
