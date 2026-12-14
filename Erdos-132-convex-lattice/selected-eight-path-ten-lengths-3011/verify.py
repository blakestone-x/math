"""Directed-integer P8 atlas and sharpness witness for 3011. Standard library only."""
from collections import Counter
from functools import lru_cache
from math import factorial, isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

S = 10**8
U = S*S
PI_UP = (22*S+6)//7
TENTH = S//10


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


@lru_cache(maxsize=65536)
def cs(z):
    x, d = series(14, z)
    return x//d, up(*series(16, z))


@lru_cache(maxsize=65536)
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


def contract(l, h, th):
    # e_j are deviations of the lifted bearings from j*tau.
    for _ in range(3):
        for j in range(2, 7):
            l[j] = max(l[j], l[j-2])
        for j in range(4, -1, -1):
            h[j] = min(h[j], h[j+2])
        if any(x > y for x, y in zip(l, h)):
            return False
        for j in range(1, 6):
            a, b = l[j-1], h[j+1]
            p = b-a
            if p < 0:
                return False
            z = root_up(p*(4*th+p))
            l[j] = max(l[j], (a+b-z)//2)
            h[j] = min(h[j], up(a+b+z, 2))
            if l[j] > h[j]:
                return False
    return True


def seam(i, dl, dh, tl, th, l, h):
    a = max(0, tl+l[i]-h[i-1])//2
    b = up(th+h[i]-l[i-1], 2)
    if a > b:
        return None
    assert b < S
    xl, xh = scale(2*dl, 2*dh, sn(a)[0], sn(b)[1])
    if xl > S:
        return None
    xh = min(S, xh)
    ql, qh = shift(dl, dh, xl, xh)
    if 13*qh < S:
        return None
    ql = max(ql, S//13)
    assert 0 < ql <= qh
    g = ((2*i-1)*tl+l[i-1]+l[i])//2
    G = up((2*i-1)*th+h[i-1]+h[i], 2)
    Y = vec(ql, qh, g, G)
    return xl, xh, neg(Y) if i % 2 else Y


def evaluate(i, dl, dh, tl, th, l, h):
    if not contract(l, h, th):
        return "angle"
    data = seam(i, dl, dh, tl, th, l, h)
    if data is None:
        return "seam"
    xl, xh, Y = data
    intervals = [(dl*dl, dh*dh), (U, U), (xl*xl, xh*xh)]
    edges = []
    for j in range(7):
        v = vec(dl, dh, j*tl+l[j], j*th+h[j])
        edges.append(neg(v) if j % 2 else v)
    for j in range(6):
        v = edges[j]
        for k in range(j+1, 7):
            # v encloses P_(k+1) - P_j. All these paths have >=2 edges.
            v = add(v, edges[k])
            intervals.append(lensq(v))
            if j == i:
                intervals.append(lensq(sub(v, Y)))
            if k+1 == i:
                intervals.append(lensq(add(v, Y)))
    if any(a > U for a, b in intervals[1:]):
        return "unit"
    for k in range(1, len(intervals)):
        a, b = intervals[k]
        intervals[k] = a, min(U, b)
    end, num = U//25, 0
    for a, b in sorted(intervals, key=lambda item: item[1]):
        if a > end:
            end = b
            num += 1
            if num == 10:
                return "rank"
    return None


def cover(i):
    counts, depth = Counter(), 0
    for k in range(10750, 10780):
        dl, dh = k*(S//10000), (k+1)*(S//10000)
        tl, th = angle(dl+S, 2*dl)[0], angle(dh+S, 2*dh)[1]
        pl = angle(S, dl)[0]
        assert S//4 < tl < th <= 27*S//100
        W = PI_UP-4*pl-6*tl
        if W < 0:
            counts["jump"] += 1
            continue
        assert W < 51*S//1000
        # Odd offsets: enlarge adjacent even intervals to [0,W].
        z = root_up(W*(4*th+W))
        assert W-z > -20*S//100 and W+z < 30*S//100
        stack = [([0]+[-TENTH, 0]*3, [0]+[15*S//100, W]*3, 0)]
        while stack:
            l, h, d = stack.pop()
            depth = max(depth, d)
            result = evaluate(i, dl, dh, tl, th, l, h)
            if result is not None:
                counts[result] += 1
                continue
            widths = [y-x for x, y in zip(l, h)]
            j = widths.index(max(widths))
            if widths[j] < 2 or d >= 60:
                raise RuntimeError(("unresolved", i, dl, dh, l, h, d))
            mid = (l[j]+h[j])//2
            hi, lo = h.copy(), l.copy()
            hi[j] = lo[j] = mid
            stack.append((lo, h, d+1))
            stack.append((l, hi, d+1))
            counts["split"] += 1
    assert sum(counts.values()) == 30+2*counts["split"]
    print("pivot", i, "boxes", sum(counts.values()), "depth", depth,
          sorted(counts.items()))


def guards():
    assert (1732*S//1000)**2 < 3*U
    assert 1067**2 * 169 < 1000**2*(169+1) + 1732*1000*13
    a = 1078*S//1000
    assert 4*angle(S, a)[0]+6*angle(a+S, 2*a)[0] > PI_UP
    assert shift(a, a, S, S)[1] < 9*S//100
    assert all(8+11*(n+1) > n*(n-1)//2 for n in range(11, 25))
    # Rule out D <= 1.075 using the one actual selected turn, with any span.
    high = 0
    for k in range(10670, 10750):
        dl, dh = k*(S//10000), (k+1)*(S//10000)
        tl, th = angle(dl+S, 2*dl)[0], angle(dh+S, 2*dh)[1]
        W = PI_UP - 4*angle(S, dl)[0] - 6*tl
        assert W >= 0
        turn = th + up(W + root_up(W*(4*th+W)), 2)
        xh = up(dh*turn, S)
        high = max(high, shift(dh, dh, xh, xh)[1])
    assert 13*high < S
    d = 1075*S//1000
    slack = PI_UP - 4*angle(S, d)[0] - 6*angle(d+S, 2*d)[0]
    assert slack < 51*S//1000 and (51*S//1000)*13*a < U
    print("D<=1.075: max upper q times 1e8", high)
    print("1.075 < D < 1.078; q < .09; slack < .051; pair test through n=24")


def witness():
    # Equal turns, true selector 3, exterior edge centered off the circle center.
    d = 5381*S//5000
    tl, th = angle(d+S, 2*d)
    assert 0 < tl < th
    path = [(0, 0, 0, 0)]
    for j in range(7):
        v = vec(d, d, j*tl, j*th)
        path.append(add(path[-1], neg(v) if j % 2 else v))
    x2 = d*(d-S)
    ql, qh = shift(d, d, isqrt(x2), root_up(x2))
    assert 13*ql > S and qh < 9*S//100
    y = sub(path[3], vec(ql, qh, (5*tl)//2, up(5*th, 2)))
    # Z = (D/2, -D/2 sqrt((D-1)/(3D+1))).
    a = isqrt(d*d*(d-S)//(4*(3*d+S)))
    assert d % 2 == 0
    z = (d//2, d//2, -a-1, -a)
    c, C, s, H = vec(S, S, 3*tl, 3*th)
    def point(t):
        u, v = scale(abs(t), abs(t), -H, -s)
        w, r = scale(abs(t), abs(t), c, C)
        return (add if t >= 0 else sub)(z, (u, v, w, r))
    ext = [point(292*S//10000+e*d//2) for e in (-1, 1)]
    # Step 1 is D; step 3 is one. Selector separations 0,1 are q,1.
    def below_unit(v):
        a, b = lensq(v)
        assert U//25 < a <= b < U
    for j in range(8):
        for k in range(j):
            if j-k not in (1, 3):
                below_unit(sub(path[j], path[k]))
        if abs(j-3) > 1:
            below_unit(sub(path[j], y))
    cross = [lensq(sub(v, w)) for v in ext for w in path+[y]]
    assert len(cross) == 18
    assert min(a for a, b in cross) > (34*S//100)**2
    assert max(b for a, b in cross) < (9991*S//10000)**2
    print("sharp witness q bracket times 1e8", ql, qh,
          "and all 18 exterior contacts in (.34,.9991)")


if __name__ == "__main__":
    guards()
    for i in (1, 2, 3):
        cover(i)
    witness()
