"""Build the 600 constituents and certify the local integer minima.

Run with Python >=3.10 and no third-party packages. Pass an output directory.
The proof also requires cover.cpp and admissible.py.
"""
from collections import Counter
from fractions import Fraction
from functools import cache
from math import factorial
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PERIOD, START, DEN = 600, 15000, 4050000
S = {1, 5, 11, 15, 21}
EXTRA = {23, 58, 73, 88, 103, 109, 173, 208, 223, 238, 253}

# One representative of each relation slope matrix. Increasing weights.
END = {
    0:  (278, 502, 122, 200,  80,  86, 234),
    3:  (298, 502, 122, 200,  80,  86, 234),
    2:  (502, 122, 278, 200,  80,  86, 234),
    13: (298, 502, 278, 200,  80,  86, 234),
    1:  (211, 221, 282, 244, 265, 142, 212),
}


def require(ok, *msg):
    if not ok:
        raise ArithmeticError(*msg)


def read(path, first, count, width):
    lines = path.read_text().splitlines()[1:]
    result = []
    for r, line in zip(range(first, first + count), lines, strict=True):
        a, *row = map(int, line.split())
        require(a == r and len(row) == width, path, line)
        result.append(tuple(row))
    return result


SIX = read(HERE / "../../sixth/digits.txt", 22, 30, 10)
SEVEN = read(HERE / "../../seventh/formula/digits.txt", 247, 300, 12)


def basis(h):
    """Six relations as seven-entry columns, continued affinely to small h."""
    def previous(table, first):
        n, r = divmod(h - first, len(table))
        row = table[r]
        d = len(row) // 2
        return tuple(row[i] + n*row[d+i] for i in reversed(range(d))) + (-1,)

    b, t = h+1, (h+1)//2
    z = -t if h % 2 else t+1
    a, r = divmod(h, 6)
    L = 4*a + (0, 0, 1, 2, 3, 3)[r]
    K = a + (r in (1, 2, 5))
    J = a + (r >= 3)
    I = (a+1, 5*a+2, a+1, 5*a+3, a+2, 5*a+5)[r]
    cols = [(b,-1), (1,h,-1), (z,t,t,-1), (I,J,K,L,-1),
            previous(SIX,22), previous(SEVEN,247)]
    return tuple(c + (0,)*(7-len(c)) for c in cols)


def slope(r):
    return tuple(tuple(y-x for x, y in zip(a, b))
                 for a, b in zip(basis(r), basis(r+PERIOD)))


MODELS = {slope(r): r for r in END}
require(len(MODELS) == 5)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y, strict=True))


def value(h, digits):
    w = [1]
    for col in basis(h):
        w.append(dot(w, col[:len(w)]))
    return dot(w, digits)


def contacts(A, e):
    """Enumerate endpoint translates fitting both closed slope budgets."""
    def visit(i, u, p, n, z):
        if i < 0:
            yield u, z
            return
        col = A[i]
        for k in range(-((n+u[i])//col[i]), (p-u[i])//col[i]+1):
            v = tuple(x+k*y for x, y in zip(u, col))
            yield from visit(i-1, v, p-max(0,v[i]), n-max(0,-v[i]), (k,)+z)

    for m in (1, 2):
        for v, z in visit(5, tuple(m*x for x in e), 600-m*e[-1], 600, ()):
            costs = {s: sum(max(0, s*x) for x in v) for s in (-1, 1)}
            require(all(v) and sorted(costs.values())[0] < 600 == max(costs.values()))
            s = max(costs, key=costs.get)
            u = tuple(s if s*x > 0 else 0 for x in v)
            require(z[-1] <= m and dot(u, v) == 600)
            yield m, z, s, u


def inverse(M):
    """Return ten times the inverse. Verify the scale and product."""
    B = [[Fraction(t) for t in row] + [Fraction(i == j) for j in range(7)]
         for i, row in enumerate(M)]
    for i in range(7):
        k = next(k for k in range(i, 7) if B[k][i])
        B[i], B[k] = B[k], B[i]
        B[i] = [v/B[i][i] for v in B[i]]
        for j in range(7):
            if j != i:
                B[j] = [x-B[j][i]*y for x, y in zip(B[j], B[i])]
    R = tuple(tuple(int(x*10) for x in row[7:]) for row in B)
    for i, row in enumerate(M):
        require([dot(row, col) for col in zip(*R)] == [10*(i == j) for j in range(7)])
    return R


@cache
def local_data(A):
    c = list(contacts(A, END[MODELS[A]]))
    M = [row[3] for row in c]
    R = inverse(M[:7])
    if len(c) == 8:
        require(R[-1] == (0,5,0,5,0,5,5))
        require(tuple(row[4] for row in R) == (0,0,0,0,-10,10,0))
        require([dot(M[7], v) for v in zip(*R)] == [-10,10,-10,10,0,10,10])
    else:
        require(len(c) == 7 and R[-1] == (0,2,2,2,2,6,4))
        require(tuple(row[0] for row in R) == (-5,-5,0,0,5,0,0))
    return c, R


def rhs(h, c):
    B = basis(h)
    # To avoid the contact, the active cost must exceed its budget by >=1.
    return tuple(-((sum(k*dot(u, col) for k, col in zip(z, B)) -
                    h - 1 + (m if s == -1 else 0)) // m) for m, z, s, u in c)


def compositions(total, weights):
    """All nonnegative slack vectors with the indicated weighted sum."""
    w = weights[0]
    if len(weights) == 1:
        if total % w == 0:
            yield (total//w,)
        return
    for t in range(total//w+1):
        for rest in compositions(total-t*w, weights[1:]):
            yield (t,) + rest


def minimum(r):
    A = slope(r)
    c, R = local_data(A)
    b = rhs(r, c)
    e = END[MODELS[A]]
    require(tuple(y-x for x, y in zip(b, rhs(r+PERIOD, c))) ==
            tuple(dot(u, e) for m, z, s, u in c))
    if len(c) == 8:
        p = dot(b, (1,0,1,0,0,0,0,1))
        t = dot(b, (0,1,0,1,0,1,1,0))
        q0 = (max(p, t)+1)//2

        def slacks(q):
            for j, k, l in compositions(2*q-p, (1,1,1)):
                for f, g, h, i in compositions(2*q-t, (1,1,1,1)):
                    yield (j,f,k,g,0,h,i,l)
    else:
        t = dot(b, (0,1,1,1,1,3,2))
        q0 = (t+4)//5

        def slacks(q):
            for tail in compositions(5*q-t, (1,1,1,1,3,2)):
                for j in (0,1):
                    yield (j,) + tail

    tried = 0
    for q in (q0, q0+1):
        best = None
        for s in slacks(q):
            tried += 1
            v = tuple(x+y for x, y in zip(b, s, strict=True))
            y = []
            for row in reversed(R):
                k, rem = divmod(dot(row, v[:7]), 10)
                if rem:
                    break
                y.append(k)
            else:
                require(y[0] == q and tuple(dot(u, y[::-1]) for m,z,t0,u in c) == v)
                if best is None or y < best:
                    best = y
        if best is not None:
            return tuple(best[::-1]), q-q0, tried
    raise ArithmeticError("No minimum found", r)


def differences(y):
    while y:
        yield y[0]
        y = [b-a for a,b in zip(y,y[1:])]


def polynomial(r, values):
    """Expand the Newton formula for DEN * f(r + 600n) in ordinary h."""
    x, p = [1], [Fraction(0)]*8
    for i, d in enumerate(differences(values)):
        for j, v in enumerate(x):
            p[j] += Fraction(DEN*d*v, factorial(i)*PERIOD**i)
        x = [a - (r+i*PERIOD)*b for a,b in zip([0]+x, x+[0])]
    require(all(z.denominator == 1 for z in p))
    return tuple(map(int, reversed(p)))


def least_period(rows):
    return next(d for d in range(1, PERIOD+1)
                if all(rows[r] == rows[(r+d) % PERIOD] for r in range(PERIOD)))


def make(out):
    digits, polys, shifts = [], [], []
    tries = 0
    for r in range(PERIOD):
        A = slope(r)
        base, extra, count = minimum(r)
        inc = END[MODELS[A]]
        shifts.append(extra)
        tries += count
        digits.append(base + inc)
        vals = [value(r+PERIOD*n, tuple(x+n*y for x,y in zip(base,inc))) for n in range(8)]
        polys.append(polynomial(r, vals))
        require(Fraction(polys[-1][0], DEN) ==
                (Fraction(1219,50625) if r%30 in S else Fraction(728,28125)))

    print("residues", PERIOD, "slack vectors", tries, "minimum at q0", shifts.count(0),
          "at q0+1", shifts.count(1))
    periods = [least_period([p[i] for p in polys]) for i in range(8)]
    print("coefficient periods (descending)", *periods)
    require(periods == [30,300,300,600,600,600,600,600])
    print("polynomial scale", DEN, "least period", least_period(polys))

    def scaled(h):
        y = 0
        for c in polys[h%PERIOD]:
            y = h*y+c
        return y

    signs, stats = [], Counter()
    for r in range(PERIOD):
        orders = [START+r+i*PERIOD for i in range(8)]
        v = tuple(differences([scaled(h)-scaled(h+1) for h in orders]))
        sign = 1 if r%30 in {0,4,10,14,20} or r%300 in EXTRA else -1
        require(v[0]*sign > 0 and all(x*sign >= 0 for x in v), r)
        degree = max(i for i,x in enumerate(v) if x)
        stats[degree,sign] += 1
        signs.append(sign)
    print("decrease period", least_period(signs), "density", Fraction(signs.count(1), PERIOD))
    require(least_period(signs) == 300 and signs.count(1) == 122)
    for d in (7, 6):
        print("difference degree", d, "decreases", stats[d,1], "increases", stats[d,-1])

    for name, header, rows in [
            ("digits.txt", "r a1 a2 a3 a4 a5 a6 q da1 da2 da3 da4 da5 da6 dq", digits),
            ("polynomials.txt", "r c7 c6 c5 c4 c3 c2 c1 c0", polys)]:
        with (out / name).open("w") as f:
            print(header, file=f)
            for r, row in enumerate(rows):
                print(r, *row, file=f)

    with (out / "models.txt").open("w") as f:
        for A, label in MODELS.items():
            e = END[label]
            c, _ = local_data(A)
            ids = [r for r in range(PERIOD) if slope(r) == A]
            print("model", label, "classes", len(ids), "contacts", len(c))
            print(label, e[6], *e[:6], file=f)
            for v in A:
                print(*v[:6], file=f)
            print(len(c), file=f)
            for m, z, s, u in c:
                print(m, s, *z, file=f)
            print(len(ids), file=f)
            for r in ids:
                errors = [600*y-r*x for a,b in zip(A,basis(r)) for x,y in zip(a[:6],b[:6])]
                print(600*digits[r][6]-r*e[6], *errors, file=f)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: python3 derive.py OUTPUT_DIRECTORY")
    make(Path(sys.argv[1]))
