"""Directed rational bounds for the ceiling and two linear interpolants."""
from fractions import Fraction as Q
from math import isqrt
from functools import lru_cache

if not __debug__:
    raise ValueError("Enable assertions")


def arctan(n, m):
    return sum(Q((-1)**j, n**(2*j+1)*(2*j+1)) for j in range(m))


def root(q):
    return Q(isqrt(q.numerator * 10**40 // q.denominator), 10**20)


IL, IH = Q("0.349987789"), Q("0.349987791")
PI_L = 16 * arctan(5, 16) - 4 * arctan(239, 17)
PI_U = 16 * arctan(5, 17) - 4 * arctan(239, 16)
assert (2 + 2*IL)**2 < 4 + PI_L**2/3 < 4 + PI_U**2/3 < (2 + 2*IH)**2
K_LOW, K_HIGH = (2 + 2*IL)/3, (2 + 2*IH)/3

G = 8192
S = 10**30
EPS = Q(1, 32*G**2) + Q(1, 10**14)


def values(angle, count):
    """Enclose exp(j/(2G)) by Taylor at one step and directed products."""
    step = Q(1, 2*G)
    p = t = Q(1)
    for j in range(1, 10):
        t *= step / j
        p += t
    low = int(S*p)
    high = int(S*(p+2*t*step/10)) + 1
    x = y = S
    for _ in range(count):
        if angle:
            l = S*S // (y + (-((-S*S)//x)))
            u = -((-S*S) // (x + S*S//y))
        else:
            l = S**3 // (S*S + y*y)
            u = -((-S**3) // (S*S + x*x))
        assert 0 <= u-l <= S//10**14
        yield l
        x = x*low//S
        y = -((-y*high)//S)


class Interpolant:
    def __init__(self, angle, extent):
        self.angle = angle
        self.y = list(values(angle, extent*G+2))
        self.a = [0]
        self.b = [0]
        for j, (u,v) in enumerate(zip(self.y, self.y[1:])):
            self.a.append(self.a[-1]+u+v)
            self.b.append(self.b[-1]+3*j*(u+v)+u+2*v)

    @lru_cache(maxsize=None)
    def moments(self, x):
        """Integrals of the interpolant and argument times interpolant from 0 to x."""
        if x < 0:
            a,b = self.moments(-x)
            return (-a,b) if self.angle else (a+x, x*x/2-b)
        j = int(x*G)
        v = x*G-j
        u,d = self.y[j], self.y[j+1]-self.y[j]
        r = 2*u*v+d*v**2
        a = Q(self.a[j]+r, 2*S*G)
        b = Q(self.b[j]+3*j*r+3*u*v**2+2*d*v**3, 6*S*G**2)
        return a,b

    def angular_primitive(self, x):
        a,b = self.moments(x)
        return x*a-b

    def weighted(self, line, weight, lo, hi):
        """Integral of weight(E) times interpolant(line(E)), with affine inputs."""
        slope, intercept = line
        m, b = weight
        a0,b0 = self.moments(slope*lo + intercept)
        a1,b1 = self.moments(slope*hi + intercept)
        return ((b1-b0)*m + (a1-a0)*(b*slope-m*intercept)) / slope**2
