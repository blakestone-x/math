"""Independent exact lower margins at the irrational 26th-profile crossing.

Only the standard library is needed. All arithmetic uses Q(sqrt(6)).
The series for U and the lower binary tree are truncated with error bounds
specified at the end. No floating-point arithmetic or sampling of orders.
"""
from collections import deque
from fractions import Fraction as Q
from functools import cache
from math import isqrt


class Number:
    """a+b*sqrt(6), using rational coefficients."""
    def __init__(self, a, b=0):
        self.a, self.b = Q(a), Q(b)

    def __neg__(self):
        return Number(-self.a, -self.b)

    def __add__(self, other):
        if not isinstance(other, Number):
            other = Number(other)
        return Number(self.a+other.a, self.b+other.b)

    __radd__ = __add__

    def __sub__(self, other):
        return self+(-other)

    def __rsub__(self, other):
        return -self+other

    def __mul__(self, other):
        if not isinstance(other, Number):
            return Number(self.a*other, self.b*other)
        return Number(self.a*other.a+6*self.b*other.b,
                      self.a*other.b+self.b*other.a)

    __rmul__ = __mul__

    def floor(self):
        # Put a+b*sqrt(6) over one positive common denominator.
        q = self.a.denominator * self.b.denominator
        m = self.a.numerator * self.b.denominator
        k = self.b.numerator * self.a.denominator
        r = isqrt(6*k*k)
        return (m+(r if k >= 0 else -r-1))//q

    def frac(self):
        return self-self.floor()

    def __lt__(self, other):
        return (self-other).floor() < 0


X = Number(48, 16)
Y = Number(Q(1, 16), -Q(1, 48))  # 1/X
assert (X*Y).a == 1 and (X*Y).b == 0
ETA = Q(6056, 10000)
DEPTH = 4
TERMS = 20


@cache
def merge_trace(a, depth):
    """Return initial and nonfinal cluster masses and cyclic left endpoints.

    Records are (normalized mass, derivative of its raw mass with respect to x,
    left endpoint). In normalized units, a full mass is 1/(2^depth X) or
    twice that. The only varying raw mass has derivative 1.
    """
    scale = 2**depth
    m = 45*scale
    s = (X*scale).floor()
    weights = [1]*(2*m-s-1)+[1+(X*scale).frac()]+[2]*(s-m)
    cursor = 2-90*Y
    initial = []
    for i, w in enumerate(weights):
        z = w*Y*Q(1, scale)
        initial.append((z, int(i == 2*m-s-1), cursor))
        cursor += z
    active = deque(initial)
    outputs = []
    for d in [3]*(m-13-2*a)+[4]*a:
        left = active[0][2]
        children = [active.popleft() for _ in range(d-1)]
        z = sum(c[0] for c in children)
        dz = sum(c[1] for c in children)
        out = z, dz, left
        active.append(out)
        outputs.append(out)
    assert len(active) == 13
    total = sum(c[0] for c in active)
    assert total.a == 1 and total.b == 0
    return initial, outputs


@cache
def slope(a):
    """Truncated derivative of the phase including the two logarithms."""
    U = Up = 0
    for j in range(TERMS):
        z = (X*2**j + Q(1, 2)).frac()-Q(1, 2)
        U += (z*z)*Q(1, 4**j)
        Up += z*Q(2, 2**j)
    initial, outputs = merge_trace(a, 0)
    S = sum((z*X)*(z*X) for z, _, _ in initial)
    Sp = 2*(1+X.frac())
    lam = 180*Y+4*(S+U)*Y*Y-2*(Sp+Up)*Y
    for z, u, _ in initial+outputs:
        lam += 2*(1-2*z)*(u-z)
    return lam


@cache
def discrepancy(a, eta):
    """Keep all unweighted discrepancies and the upper weighted part."""
    def E(y):
        u = y.frac()
        return max(u+eta-1, Number(0))-eta*u
    out = E(2-90*Y)
    for z, _, left in merge_trace(a, DEPTH)[1]:
        out += (1-2*z)*(E(left+z)-E(left))
    return out


def score(a, j, gamma, residue):
    eta = (ETA-Q(2*j, 3)) % 1
    z = (3, 4, 4)[residue]+ETA-(Q(2*residue, 3) % 1)
    return (Q(2*j*j, 3)-z*j+Q(8*j, 9)+2*a+Q(3, 2)*eta*(1-eta)
            + (j+gamma)*slope(a)+3*discrepancy(a, eta))


if __name__ == '__main__':
    assert __debug__
    # Derivative series tail, multiplied by X through the slope formula.
    tail = Q(2, 87)*Q(2, 2**TERMS)+Q(4, 87**2)*Q(1, 3*4**TERMS)
    assert 106*tail < Q(1, 100000)
    same, different = [], []
    for gamma in (Q(-2729, 100), Q(-2629, 100)):
        for residue in range(3):
            ref = score(9, 0, gamma, residue)
            for a in [6, 9, 12]:
                for j in range(-25, 26):
                    if (a, j) == (9, 0):
                        continue
                    (same if j == 0 else different).append(
                        score(a, j, gamma, residue)-ref)
    print("Cases", len(same), len(different))
    print("Scaled margins, truncated and rounded down in units of 10^-6")
    print("same leaf count", (10**6*min(same)).floor())
    print("shifted leaf count", (10**6*min(different)).floor())
    assert not (min(same) < Q(41, 1000))
    assert not (min(different) < Q(224, 1000))
    # At j=0 the omitted lower binary term cancels.
    assert Q(41, 1000)-106*tail > Q(4, 100)
    # For j != 0 count the truncation loss twice.
    assert Q(224, 1000)-106*tail-Q(48, 45*2**DEPTH) > Q(15, 100)
    print("Certified asymptotic margins exceed 0.04 and 0.15")
