"""Exclude every possible collision at the target on each infinite ray.

Prove the failure of one copy at a second, smaller integer on every ray.
Python 3.10 or later, standard library, no solver.
"""
from fractions import Fraction
from functools import cache
from derive import (HERE, START, PERIOD, MODELS, read, basis, slope, dot,
                    differences, require)

DIGITS = read(HERE / "digits.txt", 0, PERIOD, 14)
WITNESS = {
    0:  (487, 88, 34, 89, 227, 142, 232),
    3:  (501, 88, 34, 89, 227, 142, 232),
    2:  (388, 334, 187, 89, 227, 142, 232),
    13: (201, 388, 187, 89, 227, 142, 232),
    1:  (206, 216, 298, 238, 260, 138, 210),
}


def candidate(h):
    n, r = divmod(h, PERIOD)
    row = DIGITS[r]
    return tuple(x+n*y for x,y in zip(row[:7], row[7:], strict=True))


def witness(h):
    return tuple(h*x//600 for x in WITNESS[MODELS[slope(h)]])


def check_sizes(H):
    """Prove strict polynomial inequalities, degree <=7, by forward differences."""
    def margins(h):
        w = [1]
        for c in basis(h):
            i = len(w)
            g = dot(w, c[:i])
            yield g-w[-1]
            yield (c[i-1]+1)*w[-1]-g
            w.append(g)
        x, y = candidate(h), witness(h)
        for d in x:
            yield d+1
            yield h-d+1
        for i in range(1, 7):
            yield w[i] - dot(x[:i], w[:i])
        yield x[-1]-1
        yield 3*x[-1]-h
        yield dot(y, w)-w[-1]
        yield dot(x, w)-dot(y, w)

    for v in zip(*(margins(H+PERIOD*n) for n in range(8)), strict=True):
        require(v[0] > 0 and min(differences(v)) >= 0, H, v)


def intersect(lo, hi, p, q, H, m):
    """Cut the integral interval by m-h <= p+qn <= h, h=H+600n."""
    for a,b in ((H-p,600-q),(H-m+p,600+q)):
        if b > 0:
            lo = max(lo, -(a//b))
        elif b < 0:
            hi = a//(-b) if hi is None else min(hi, a//(-b))
        elif a < 0:
            return 0, -1
    return lo, hi


@cache
def norm(A):
    # Invert the upper six rows of A, using exact back substitution.
    columns = []
    for j in range(6):
        x = [Fraction(0)]*6
        for i in reversed(range(6)):
            x[i] = (Fraction(int(i == j))-sum(A[k][i]*x[k] for k in range(i+1,6)))/A[i][i]
        columns.append(x)
    return max(sum(map(abs,row)) for row in zip(*columns))


def carry_bound(H):
    A, B = slope(H), basis(H)
    error = max(sum(abs(600*b[i]-H*a[i]) for b,a in zip(B,A)) for i in range(6))
    require(norm(A)*(1800+Fraction(error*100,H)) < 100, H)


def exclude(H, m, digits):
    """Complete triangular carry search. hi=None denotes no upper bound."""
    B, A = basis(H), slope(H)
    x, y = digits(H), digits(H+PERIOD)
    initial = [(m*a, m*(b-a)) for a,b in zip(x,y)]
    tried = 0

    def visit(i, d, lo, hi, sums):
        nonlocal tried
        x, y = d[i]
        a, b = B[i][i], A[i][i]
        require(a > 0 and b > 0)
        # The next column down can change this coordinate by at most 100.
        lower = -max((H+100+x)//a, (600+y)//b)
        upper = max((H+100-x)//a, (600-y)//b)
        for k in range(lower, upper+1):
            tried += 1
            v = [(p+k*r, q+k*s) for (p,q),r,s in zip(d,B[i],A[i])]
            l, u, subs = lo, hi, sums
            # Coordinate i+1 is final. When i=0 the unit coefficient is final too.
            for j in ([i+1] if i else [1,0]):
                add = [(p+v[j][0], q+v[j][1]) for p,q in subs]
                for p,q in add:
                    l,u = intersect(l,u,p,q,H,m)
                    if u is not None and l > u:
                        break
                if u is not None and l > u:
                    break
                subs = subs + add
            if u is not None and l > u:
                continue
            require(i > 0, "collision", H, m, v, l, u)
            visit(i-1, v, l, u, subs)

    visit(5, initial, 0, None, [(0,0)])
    return tried


if __name__ == "__main__":
    rays = range(START, START+PERIOD)
    for H in rays:
        check_sizes(H)
        carry_bound(H)
    print("Canonical target, diagonal bounds, 3q > h and interior witnesses on 600 rays.")
    for f,m in ((candidate,1), (candidate,2), (witness,1)):
        tests = sum(exclude(H,m,f) for H in rays)
        print(f.__name__, "m", m, "carry choices", tests, "survivors 0")
