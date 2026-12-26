#!/usr/bin/env python3
"""Exact rational flat Hankel branch and checks. Python 3.9+, standard library.

Call Flat(data, k, f, triangular=False).box(h) for the predicted moments
on [-h,h]^k. Input is the full low box of Gaussian rational measurements.
Passing the rank test alone does not certify a torus representation.
"""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import gcd, prod


class G:
    """Gaussian rational (a + i b)/d, normalized using integer arithmetic."""

    __slots__ = ("a", "b", "d")

    def __init__(self, a=0, b=0, d=1):
        if not (isinstance(a, int) and isinstance(b, int) and isinstance(d, int)):
            raise TypeError("G requires integer numerators and denominator")
        if d == 0:
            raise ZeroDivisionError
        h = gcd(a, b, d) * (1 if d > 0 else -1)
        self.a, self.b, self.d = a // h, b // h, d // h

    def __repr__(self):
        return f"G({self.a},{self.b},{self.d})"

    def __bool__(self):
        return bool(self.a or self.b)

    def __eq__(self, v):
        if not isinstance(v, (G, int, Fraction)):
            return NotImplemented
        v = gaussian(v)
        return self.a == v.a and self.b == v.b and self.d == v.d

    def __neg__(self):
        return G(-self.a, -self.b, self.d)

    def conjugate(self):
        return G(self.a, -self.b, self.d)

    def __add__(self, v):
        v = gaussian(v)
        return G(self.a*v.d + v.a*self.d, self.b*v.d + v.b*self.d, self.d*v.d)

    __radd__ = __add__

    def __sub__(self, v):
        return self + (-gaussian(v))

    def __rsub__(self, v):
        return gaussian(v) + (-self)

    def __mul__(self, v):
        v = gaussian(v)
        return G(self.a*v.a - self.b*v.b, self.a*v.b + self.b*v.a, self.d*v.d)

    __rmul__ = __mul__

    def __truediv__(self, v):
        v = gaussian(v)
        return self * G(v.a*v.d, -v.b*v.d, v.a*v.a + v.b*v.b)

    def __pow__(self, n):
        if not isinstance(n, int):
            raise TypeError("integer exponent required")
        a, b = G(1), self if n >= 0 else G(1)/self
        n = abs(n)
        while n:
            if n % 2:
                a = a*b
            b = b*b
            n //= 2
        return a


def gaussian(v):
    if isinstance(v, G):
        return v
    if isinstance(v, Fraction):
        return G(v.numerator, 0, v.denominator)
    return G(v)


def dot(u, v):
    """Bilinear pairing. No conjugation."""
    return sum((a*b for a, b in zip(u, v) if a and b), G())


def mv(A, v):
    return [dot(row, v) for row in A]


def transpose(A):
    return [list(col) for col in zip(*A)]


def mm(A, B):
    return transpose([mv(A, col) for col in transpose(B)])


def identity(n):
    return [[G(int(i == j)) for j in range(n)] for i in range(n)]


def eliminate(A, invert=False):
    """Return independent column indices, or invert an invertible square block."""
    n = len(A)
    rows = [r[:] for r in A]
    if invert:
        rows = [r + e for r, e in zip(rows, identity(n))]
    pivots = []
    for j in range(n):
        i = len(pivots)
        p = next((l for l in range(i, n) if rows[l][j]), None)
        if p is None:
            continue
        pivots.append(j)
        rows[i], rows[p] = rows[p], rows[i]
        a = rows[i][j]
        rows[i] = [x/a for x in rows[i]]
        for l in range(0 if invert else i+1, n):
            c = rows[l][j]
            if l != i and c:
                rows[l] = [x - c*y for x, y in zip(rows[l], rows[i])]
    if not invert:
        return pivots
    if len(pivots) != n:
        raise ArithmeticError("singular block")
    return [r[n:] for r in rows]


class RankFailure(ValueError):
    """The full, inner and translated Hankel blocks do not have equal ranks."""


def indices(k, h):
    return product(range(-h, h+1), repeat=k)


def gain(a, f):
    return Fraction(prod(f+1-abs(i) for i in a), (f+1)**len(a))


def check(ok, message):
    if not ok:
        raise AssertionError(message)


class Flat:
    """Commuting two-sided shifts extracted from low moments alone."""

    def __init__(self, data, k, f, triangular=False):
        if k < 1 or f < 1 or len(data) != (2*f+1)**k:
            raise ValueError("require k,f >= 1 and data indexed by the full box")
        self.k, self.f = k, f
        y = {a: gaussian(data[a]) / (gain(a, f) if triangular else 1)
             for a in indices(k, f)}

        def step(a, j):
            return tuple(x + int(l == j) for l, x in enumerate(a))

        def block(A, B):
            return [[y[tuple(x+z-f for x, z in zip(a, b))] for b in B] for a in A]

        F = list(product(range(f+1), repeat=k))
        D = list(product(range(f), repeat=k))
        I = [D[i] for i in eliminate(block(D, D))]
        ranks = [len(eliminate(block(F, F))), len(I)]
        for j in range(k):
            E = [step(a, j) for a in D]
            ranks.append(len(eliminate(block(E, E))))
        if len(set(ranks)) != 1:
            raise RankFailure(tuple(ranks))
        self.rank = len(I)
        self.G = block(I, I)
        inv = eliminate(self.G, invert=True)
        self.left = block([(0,)*k], I)[0]
        self.v0 = mv(inv, self.left)
        self.T = [mm(inv, block(I, [step(a, j) for a in I])) for j in range(k)]
        self.backward = [eliminate(T, invert=True) for T in self.T]
        for j, T in enumerate(self.T):
            check(mm(self.G, T) == mm(transpose(T), self.G), "bilinear symmetry")
            check(mm(T, self.backward[j]) == identity(len(I)), "inverse")
            for U in self.T[:j]:
                check(mm(T, U) == mm(U, T), "shift commutation")

    def shift(self, v, j, n):
        A = self.T[j] if n >= 0 else self.backward[j]
        for _ in range(abs(n)):
            v = mv(A, v)
        return v

    def moment(self, a):
        if len(a) != self.k:
            raise ValueError("wrong index dimension")
        v = self.v0
        for j, n in enumerate(a):
            v = self.shift(v, j, n+self.f)
        return dot(self.left, v)

    def box(self, h):
        """Walk each coordinate from -h to h, sharing partial products."""
        if h < 0:
            raise ValueError("negative cutoff")
        out = {}

        def visit(a, v):
            j = len(a)
            if j == self.k:
                out[a] = dot(self.left, v)
                return
            w = self.shift(v, j, self.f-h)
            for n in range(-h, h+1):
                visit(a+(n,), w)
                if n < h:
                    w = mv(self.T[j], w)

        visit((), self.v0)
        return out


# Independent test generators. The shift extraction above has no access to them.

@lru_cache(maxsize=None)
def cubic_trace(n):
    """Sum z^n for z=(1+i t)/(1-i t) over t^3-3t+1=0, via polynomial reduction."""
    if n < 0:
        return cubic_trace(-n).conjugate()
    # z = (4+i + 2i t - 2 t^2)/(4-i) in the cubic quotient.
    z = [G(4, 1)/G(4, -1), G(0, 2)/G(4, -1), G(-2)/G(4, -1)]
    u = [G(1), G(), G()]
    for _ in range(n):
        v = [G() for _ in range(5)]
        for i, a in enumerate(u):
            for j, b in enumerate(z):
                v[i+j] += a*b
        # t^3 = -1+3t, t^4 = -t+3t^2. Tr(1,t,t^2) = (3,0,6).
        u = [v[0]-v[3], v[1]+3*v[3]-v[4], v[2]+3*v[4]]
    return 3*u[0]+6*u[2]


def verify(label, k, f, h, formula, expected_rank, triangular=False):
    truth = {a: gaussian(formula(*a)) for a in indices(k, h)}
    data = {a: truth[a]*(gain(a, f) if triangular else 1) for a in indices(k, f)}
    branch = Flat(data, k, f, triangular)
    check(branch.rank == expected_rank, (label, "rank", branch.rank))
    out = branch.box(h)
    check(len(out) == len(truth), (label, "box size"))
    for a, v in truth.items():
        check(out[a] == v, (label, a, out[a], v))
    for a in product((-h, h), repeat=k):
        check(branch.moment(a) == truth[a], (label, "corner", a))
    mode = "tent" if triangular else "flat"
    print(f"PASS {label:25} {mode} k={k} f={f} h={h} rank={branch.rank}"
          f" checked={len(out)} extrapolated={len(out)-len(data)}")
    return branch


def centered(T, z):
    return [[x/z - int(i == j) for j, x in enumerate(row)] for i, row in enumerate(T)]


def verify_mixed(branch, roots):
    U = [centered(T, z) for T, z in zip(branch.T, roots)]
    A, B, C = U
    zero = [[G() for _ in range(branch.rank)] for _ in range(branch.rank)]
    AB = mm(A, B)
    check(mm(A, A) == mm(B, B) == zero and AB != zero, "mixed square")
    check(mm(C, C) == [[2*x for x in row] for row in AB], "third shift square")
    check(all(mm(mm(x, y), z) == zero for x, y, z in product(U, repeat=3)),
          "mixed nilpotence")
    print("PASS centered shifts A^2=B^2=0, C^2=2AB != 0, all 27 triple products zero")


def main():
    a, b, c = G(3, 4, 5), G(5, -12, 13), G(8, 15, 17)
    check(all(z*z.conjugate() == 1 for z in (a, b, c)), "unit torus")
    verify("zero", 2, 1, 4, lambda p, q: 0, 0)
    verify("signed pivot swap", 1, 2, 8, lambda p: a**p-(-a)**p, 2, True)
    verify("3D two signed sites", 3, 2, 4, lambda p, q, s:
           2*a**p*b**q*c**s - 3*b**p*c**q*a**s, 2)
    verify("shared coordinates", 2, 3, 12, lambda p, q:
           G(1, -2, 3)*a**p*b**q - G(5, 0, 7)*a**p*c**q
           + G(2, 3, 5)*b**p*c**q, 3)
    check(cubic_trace(0) == 3 and cubic_trace(1) == G(-3)/G(1, 4), "cubic trace")
    for n in range(-25, 26):
        check(G(1, 4)*cubic_trace(n+3) + 3*cubic_trace(n+2)
              + 3*cubic_trace(n+1) + G(1, -4)*cubic_trace(n) == 0,
              ("trace recurrence", n))
    print("PASS cubic quotient traces satisfy the transformed cubic at 51 shifts")
    verify("odd cubic orbit", 2, 3, 12, lambda p, q:
           G(2, -1)*cubic_trace(p+q), 3, True)
    verify("repeated cubic orbit", 2, 3, 12, lambda p, q:
           G(2, -1)*(1+p+2*q)*cubic_trace(p+q), 6)

    def jet(p, q, s):
        u, v = p+s, q+s
        return a**p*b**q*c**s*(1+2*u-3*v+5*u*v)

    roots = (a, b, c)
    m = verify("mixed second jet", 3, 2, 5, jet, 4, True)
    verify_mixed(m, roots)

    # Four ordinary sites coalesce to the s=0 restriction of the jet.
    d = 10**12
    w = G(d, 1)/G(d, -1)

    def phi(n):
        return (w**n-1)/(w-1)

    def cluster(p, q):
        u, v = phi(p), phi(q)
        return a**p*b**q*(1+2*u-3*v+5*u*v)

    near = verify("four near sites", 2, 4, 8, cluster, 4)
    limit = verify("limiting two-axis jet", 2, 4, 8, lambda p, q: jet(p, q, 0), 4)
    check(near.moment((0, 0)) == limit.moment((0, 0)), "mass in collision limit")
    low = [cluster(p, q)-jet(p, q, 0) for p, q in indices(2, 4)]
    check(any(low) and all((x.a*x.a+x.b*x.b)*10**14 < x.d*x.d for x in low),
          "small nonzero distance to the jet data")
    print("PASS four-site and jet moments differ by less than 10^-7 on the low box")

    for name, predicate, expected in [
        ("upper corner", lambda i: i == (2, 2), (1, 0, 0, 0)),
        ("lower corner", lambda i: i == (-2, -2), (1, 1, 0, 0)),
        ("central impulse", lambda i: i == (0, 0), (9, 1, 1, 1)),
        ("lower edge", lambda i: i[1] == -2, (1, 1, 1, 0)),
    ]:
        try:
            Flat({i: int(predicate(i)) for i in indices(2, 2)}, 2, 2)
        except RankFailure as failure:
            check(failure.args[0] == expected, (name, failure.args[0]))
            print(f"PASS rejected {name} ranks={expected}")
        else:
            raise AssertionError(("missing rejection", name))

    verify("outside torus", 2, 1, 4, lambda p, q: Fraction(2)**p * Fraction(3)**q, 1)
    print("PASS rank test alone accepts a non-torus exponential, as expected")


if __name__ == "__main__":
    main()
