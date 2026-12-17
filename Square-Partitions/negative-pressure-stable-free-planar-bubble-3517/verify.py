"""Exact certificate for the free 17-bubble. Standard Python 3.9+.

All interval endpoints are integers in units 1/M.  Do not run with
assertions disabled.  There is no floating point or numerical solver.
"""
from fractions import Fraction
from math import isqrt

if not __debug__:
    raise RuntimeError("run Python without -O")
M = 10**20


class Box:
    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo = lo*M
        assert isinstance(lo, int) and isinstance(hi, int) and lo <= hi
        self.lo, self.hi = lo, hi

    def __neg__(a):
        return Box(-a.hi, -a.lo)

    def __add__(a, b):
        b = box(b)
        return Box(a.lo + b.lo, a.hi + b.hi)

    __radd__ = __add__

    def __sub__(a, b):
        return a + (-box(b))

    def __rsub__(a, b):
        return box(b) + (-a)

    def __mul__(a, b):
        b = box(b)
        ab = [x*y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
        return Box(min(ab)//M, -((-max(ab))//M))

    __rmul__ = __mul__

    def __truediv__(a, b):
        b = box(b)
        assert b.lo > 0
        return a*Box(M*M//b.hi, -((-M*M)//b.lo))

    def __rtruediv__(a, b):
        return box(b)/a

    def inside_hundredths(a, l, h):
        assert l*M < 100*a.lo <= 100*a.hi < h*M


def box(a):
    return a if isinstance(a, Box) else Box(a)


def root(a):
    a = box(a)
    assert a.lo > 0
    return Box(isqrt(a.lo*M), isqrt(a.hi*M) + 1)


def arctan_recip(r):
    # 32 terms ending with a negative term, then the next term.
    lo = sum(Fraction((-1)**j, (2*j+1)*r**(2*j+1)) for j in range(32))
    hi = lo + Fraction(1, 65*r**65)
    return Box((M*lo)//1, -((-M*hi)//1))


pi = 16*arctan_recip(5) - 4*arctan_recip(239)
s = Box(1)/2
d = root(3)/2
cot = 1 + root(2)                       # cot(pi/8)
t = root(4 + 2*root(2)) - cot           # tan(pi/16)
u = (4 - root(6) - root(2))/(root(6) - root(2))  # tan(pi/24)
v = (1 + u)/(1 - u)                    # tan(7 pi/24)
k = Box(6)/5
a = (cot/2 - d)/k
H = 2*d - t
h = 2*d + t
b = 2*(cot/2 + d)
for val, j in [(a, 28), (H, 153), (h, 193), (b, 414)]:
    val.inside_hundredths(j, j+1)

# Sparse linear forms are lists of (coordinate index, coefficient).
# Repeated indices add. The empty list is the zero form.
count = 0


def free():
    global count
    count += 1
    return [(count-1, Box(1))]


def times(c, w):
    return [(i, c*x) for i, x in w]


def minus(w):
    return times(-1, w)


N = 8
A = [(free(), free()) for _ in range(N)]
I = [(free(), free()) for _ in range(N)]
O = [([], []) if i == 0 else (free(), [] if i == 4 else free())
     for i in range(N)]
B = [(free(), free()) for _ in range(N)]
S = [free() for _ in range(N)]
T = [free() for _ in range(N)]
X = [free() for _ in range(N)]
Y = [free() for _ in range(N-1)]
Y.append(minus(sum(X + Y, [])))
C = [S[i-1] + minus(S[i] + X[i] + Y[i-1]) for i in range(N)]
D = [T[i] + X[i] + Y[i] + minus(T[(i+1) % N]) for i in range(N)]
n = count
assert n == 92
G = [[Box(0) for _ in range(n)] for _ in range(n)]


def product(c, x, y):
    # Add the symmetric matrix for c*x*y, where x,y are real forms.
    for i, r in x:
        for j, t0 in y:
            e = c*r*t0/2
            G[i][j] = G[i][j] + e
            G[j][i] = G[j][i] + e


def square(c, x):
    product(c, x, x)


def dot(w, e):
    return times(e[0], w[0]) + times(e[1], w[1])


def turn(e):
    return (-e[1], e[0])


def arc(P, R, m, L, K, tangent_sign, n0, n1, half_tan):
    f, g = dot(P, n0), dot(R, n1)
    if half_tan is None:
        # Straight.
        plus, diff, c, rem = 0, 1/L, L/2, L*L*L/12
    else:
        z = half_tan
        plus, diff, c = -K*z/2, K/(2*z), z/K
        rem = (2*c-L)/(K*K)
        product(K*tangent_sign, f, dot(P, turn(n0)))
        product(-K*tangent_sign, g, dot(R, turn(n1)))
    assert L.lo > 0 and rem.lo > 0
    square(plus, f + g)
    square(diff, f + minus(g))
    square(1/rem, m + times(-c, f + g))


for i in range(N):
    j = (i + 1) % N
    arc(A[i-1], A[i], C[i], pi/(12*k), k, -1, (-d, -s), (-d, s), u)
    arc(B[i], B[j], D[i], 7*pi/6, s, 1, (d, -s), (d, s), v)
    arc(A[i], I[i], S[i], H-a, 0, -1, (0, 1), (0, 1), None)
    arc(O[i], B[i], T[i], b-h, 0, -1, (0, 1), (0, 1), None)
    arc(O[i], I[i], X[i], pi/4, s, 1, (d, s), (d, s), t)
    arc(I[i], O[j], Y[i], pi/4, s, 1, (d, -s), (d, -s), t)

# Symmetric integral lower matrix, with 1/1000000 extra removed.
width = [sum(e.hi - e.lo for e in row) for row in G]
L = [[e.lo for e in row] for row in G]
for i in range(n):
    L[i][i] -= width[i] + M//10**6
    for j in range(i):
        assert L[i][j] == L[j][i]

# Bareiss elimination in the upper triangle. No permutation.
prev = 1
for i in range(n):
    pivot = L[i][i]
    assert pivot > 0, i
    for j in range(i+1, n):
        for l in range(j, n):
            num = pivot*L[j][l] - L[i][j]*L[i][l]
            L[j][l], rem = divmod(num, prev)
            assert rem == 0
    prev = pivot

print("scale", M)
print("largest row width (scaled)", max(width))
print("positive leading minors", n)
print("last minor mod 1000000007", prev % 1000000007)
print("PASS: gauged endpoint and moment form > 10^(-6) times squared coordinate norm off zero")
