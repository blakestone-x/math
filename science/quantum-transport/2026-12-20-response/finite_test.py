"""Exact integer interval challenge to the local current sign law.

Python 3.11+, standard library. The truncation proof is in finite-test.md.
"""
from functools import lru_cache
from math import factorial
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Run with assertions active.")

UNIT = 10**40
DEGREE = 27


class I:
    """Endpoints measured in units of 10^-40."""
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi):
        assert type(lo) is int and type(hi) is int and lo <= hi
        self.lo = lo
        self.hi = hi

    def __add__(self, other):
        b = point(other)
        return I(self.lo+b.lo, self.hi+b.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-point(other))

    def __rsub__(self, other):
        return point(other) + (-self)

    def __mul__(self, other):
        if type(other) is int and other >= 0:
            return I(self.lo*other, self.hi*other)
        b = point(other)
        p = (self.lo*b.lo, self.lo*b.hi, self.hi*b.lo, self.hi*b.hi)
        return I(min(p)//UNIT, -(-max(p)//UNIT))

    __rmul__ = __mul__

    def __truediv__(self, other):
        if type(other) is int:
            assert other > 0
            return I(self.lo//other, -(-self.hi//other))
        assert other.lo > 0
        return self * I(UNIT**2//other.hi, -(-UNIT**2//other.lo))

    def __rtruediv__(self, other):
        return point(other) / self


def point(x):
    if isinstance(x, I):
        return x
    return I(x*UNIT, x*UNIT)


@lru_cache(None)
def jet(j):
    """Fermi and entropy-primitive series at j/16."""
    if j < 0:
        f, l = jet(-j)
        return [1-f[0]] + [v if n % 2 else -v for n, v in enumerate(f) if n], [
            -v if n % 2 else v for n, v in enumerate(l)]
    x = point(j) / 16
    z = -x / 128
    assert -UNIT <= z.lo <= z.hi <= 0
    a = point(1)
    for k in range(40, 0, -1):
        a = 1 + z*a/k
    a = a + I(-1, 1)
    for _ in range(7):
        a = a*a
    # log(1+a) = 2 atanh(a/(2+a)).
    z = a/(2+a)
    assert 0 <= z.lo <= z.hi and 3*z.hi <= UNIT
    z2 = z*z
    b = point(0)
    for k in range(95, 0, -2):
        b = b*z2 + point(1)/k
    logp = 2*z*b + I(0, 1)
    f = [a/(1+a)]
    l = [-x*f[0] - logp]
    for n in range(1, DEGREE+1):
        f.append((sum(f[k]*f[n-1-k] for k in range(n))-f[n-1])/n)
        l.append(-x*f[n] - f[n-1]*(n-1)/n)
    return f, l


def integrate_panel(j):
    """Real parts of two complex Taylor integrals, simultaneous central drive."""
    m = point(j)/16
    fm, lm = jet(j-80)
    fp, lp = jet(j+80)
    x = m-20
    # D(y) = (y-20)^2 - 24 - 10i.
    d = x*x-24
    denom = d*d+100
    linear = 2*x
    totals = []
    for mixture in (True, False):
        re, im = [], []
        wlast = rlast = point(0)
        for n in range(DEGREE+1):
            w = (fm[n]-fp[n])/10
            yw = m*w + wlast
            r = (lp[n]-lm[n])/10 if mixture else yw
            yr = m*r + rlast
            # -40i (1-iy)(w+ir) / D, by formal power series division.
            a = 40*(r-yw)
            b = -40*(w+yr)
            if n:
                a -= linear*re[-1]
                b -= linear*im[-1]
            if n >= 2:
                a -= re[-2]
                b -= im[-2]
            re.append((d*a-10*b)/denom)
            im.append((10*a+d*b)/denom)
            wlast, rlast = w, r
        totals.append(sum(2*re[n]/((n+1)*16**(n+1)) for n in range(0, DEGREE+1, 2)))
    return totals


def enclose(x, low, high):
    assert Fraction(low) < Fraction(x.lo, UNIT) <= Fraction(x.hi, UNIT) < Fraction(high)
    return "(" + low + ", " + high + ")"


def determinant(n):
    h = sum(Fraction(1, j) for j in range(1, n+1))
    a = Fraction(2*n+1, 2*n+2)*h/n
    b = -(2*n+1)*(Fraction(n+1, 2*n)*h-1)
    coeff = (a+Fraction(n, 25))*(b+Fraction(n, 75))
    values = [Fraction(25, 4)+v*coeff for v in (9, 10)]
    return min(values), max(values)


def check():
    assert 10**40 < factorial(41)
    assert 2*10**40*9 < 8*97*3**97
    # e^59 > (2.7)^59 from the Taylor series of e.
    tail = 8*Fraction(10, 27)**59 * (64**2+9*64+15)
    analytic = 128*10**6*Fraction(1, 8)**28*Fraction(8, 7)
    assert analytic+tail < Fraction(1, 10**16)
    error = I(-10**24, 10**24)
    mixture, clock = error, error
    for j in range(-1023, 1024, 2):
        m, c = integrate_panel(j)
        mixture += m
        clock += c
    assert determinant(2)[0] > 0 and determinant(3)[1] < 0
    print("Passive cross coupling. A real growth rate lies in (8 pi^2, 12 pi^2).")
    print("q=10, gamma=1, R=20, m=1, b=i. Bounds for lim Sigma/a^2.")
    print("Phase mixture", enclose(mixture, "-0.066551187244", "-0.066551187243"))
    print("Thermal clock", enclose(clock, "0.100945939216", "0.100945939217"))


if __name__ == "__main__":
    check()
