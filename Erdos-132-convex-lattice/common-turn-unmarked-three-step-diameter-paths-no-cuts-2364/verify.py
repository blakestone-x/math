"""Outward dyadic interval certificate. Run python3 verify.py (no -O)."""
from math import isqrt

assert __debug__
W = 1 << 80


class I:
    """An interval [a/W,b/W] with integer endpoints."""
    __slots__ = ('a', 'b')

    def __init__(self, a, b):
        assert a <= b
        self.a, self.b = a, b

    def __add__(self, other):
        return I(self.a + other.a, self.b + other.b)

    def __sub__(self, other):
        return I(self.a - other.b, self.b - other.a)

    def __mul__(self, other):
        z = (self.a * other.a, self.a * other.b,
             self.b * other.a, self.b * other.b)
        return I(min(z) // W, -((-max(z)) // W))

    def recip(self):
        assert self.a > 0
        return I(W * W // self.b, -((-W * W) // self.a))

    def sqrt(self):
        # Only applied to quantities real in any admissible model.
        assert self.b >= 0
        return I(isqrt(max(0, self.a) * W), isqrt(self.b * W) + 1)


zero, one, two, half = I(0, 0), I(W, W), I(2*W, 2*W), I(W//2, W//2)


def sq(x):
    return x*x


def test(L, a, b):
    """Zero = bisect; 1 = outside parameter domain; 2 = <2 arc types."""
    s = I(a, b)
    c = (one - sq(s)).sqrt()
    C, S = [one], [zero]
    for k in range(1, L + 2):
        y, z = C[-1], S[-1]
        C.append(c*y - s*z)
        S.append(c*z + s*y)
        if k <= L-1 and C[k].b <= 0:
            return 1
    if C[L+1].a >= 0:
        return 1
    if S[L-2].a <= 0:
        return 0
    rho = half * S[L-2].recip()
    if rho.a >= W:
        return 1
    if rho.b >= W:
        return 0

    def radius(cosine):
        return (one - sq(rho) * (one - sq(cosine))).sqrt() - rho*cosine

    x, y, z = radius(C[2]), radius(S[L-1]), radius(S[L-3])
    t = rho - x
    if t.b <= 0:
        return 1
    if t.a <= 0:
        t = I(0, t.b)
    if t.b >= W:
        return 0
    target = (sq(two*x*S[2]),
              sq(y) + sq(x) - two*x*y*S[L-3],
              sq(z) + sq(x) - two*x*z*S[L-5])

    # Rotate through alpha = 2 arcsin(t/2); test squared chord lengths.
    cos_a = one - half*sq(t)
    sin_a = t*(one - sq(half*t)).sqrt()
    u, v = one, zero
    possible = set()
    for n in range(1, L+10):
        u, v = u*cos_a - v*sin_a, u*sin_a + v*cos_a
        h = two*(one - u)
        for j, length2 in enumerate(target):
            if max(length2.a, h.a) <= min(length2.b, h.b):
                possible.add(j)
        if len(possible) >= 2:
            return 0
    return 2


for L in (6, 8, 10, 12):
    stack = [(0, W//2, 0)]
    count = [0, 0, 0]
    depth = 0
    covered = 0
    while stack:
        a, b, k = stack.pop()
        code = test(L, a, b)
        count[code] += 1
        depth = max(k, depth)
        if code == 0:
            assert k < 60, (L, a, b)
            m = (a+b)//2
            assert a < m < b
            stack.extend(((a, m, k+1), (m, b, k+1)))
        else:
            covered += b-a
    assert covered == W//2 and count[1] + count[2] == count[0] + 1
    print("L", L, "split/outside/excluded", *count, "max_depth", depth)
print("PASS: no simultaneous compatibility of two distinct arc types")
