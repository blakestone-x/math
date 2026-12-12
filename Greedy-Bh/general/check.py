"""Exact continuum covering checks for the seventh greedy B_h term.

Run as python3 check.py with assertions enabled. No external libraries.
All lengths are in units of 1/600. A row (a_1,...,a_5,b) denotes a.u < b.
"""
from math import gcd

D = 600
UNIT = D // 30
SIDE = UNIT // 2
CASES = {
    # Scaled threshold, column 4 first entry, column 5, upper witness
    "C": (224, 5, (23, 7, 1, 6, 16), (232, 44, 212, 304, 132)),
    "E": (230, -5, (24, 18, 6, 8, 16), (8, 2, 191, 331, 179)),
}


def columns(first, last):
    raw = [(30,), (0,30), (15,15,15), (first,5,5,20), last]
    return [tuple(UNIT*v for v in c) for c in raw]


def translates(V, lo, hi, m, p, n):
    """Enumerate shifts with P(m lo+shift)<=p and N(m hi+shift)<=n.

    Yield both shifted corners and the remaining budgets there.
    """
    def visit(i, x, y, P, N):
        if i < 0:
            yield x, y, P, N
            return
        # The higher coordinates are frozen. Choose the next lattice coefficient.
        col = V[i]
        first = -((N + y[i]) // col[i])
        last = (P - x[i]) // col[i]
        for k in range(first, last+1):
            a, b = x.copy(), y.copy()
            for j in range(i+1):
                a[j] += k * col[j]
                b[j] += k * col[j]
            yield from visit(i-1, a, b, P-max(0,a[i]), N-max(0,-b[i]))

    yield from visit(4, [m*t for t in lo], [m*t for t in hi], p, n)


def impossible(rows):
    """Exact Fourier-Motzkin elimination for strict real inequalities."""
    for i in reversed(range(5)):
        pos = [r for r in rows if r[i] > 0]
        neg = [r for r in rows if r[i] < 0]
        out = {r for r in rows if r[i] == 0}
        for a in pos:
            for b in neg:
                z = tuple(a[i]*v - b[i]*u for u,v in zip(a,b))
                if not any(z[:5]):
                    if z[5] <= 0:
                        return True
                else:
                    g = gcd(*z)
                    out.add(tuple(v//g for v in z))
        rows = out
    return False


def cell_covered(shifts):
    """A failure of each translate on a small open cell is one of at most two rows."""
    rows = []
    for i in range(5):
        vec = tuple(int(j==i) for j in range(5))
        rows.extend([vec + (SIDE,), tuple(-a for a in vec) + (0,)])
    clauses = []
    for m, x, y, p_lo, n_hi in shifts:
        assert all(b-a == m*SIDE and (a >= 0 or b <= 0) for a,b in zip(x,y))
        plus = tuple(-m if b>0 else 0 for b in y)
        minus = tuple(m if a<0 else 0 for a in x)
        # u is the offset from the low corner of the unscaled cell.
        # P(x+mu) > budget  iff  plus.u < -p_lo.
        # N(y-m(SIDE-u)) > budget  iff  minus.u < SIDE*sum(minus) - n_hi.
        clause = []
        if -SIDE*sum(plus) > p_lo:
            clause.append(plus + (-p_lo,))
        if SIDE*sum(minus) > n_hi:
            clause.append(minus + (SIDE*sum(minus)-n_hi,))
        assert clause
        clauses.append(clause)
    clauses.sort(key=len)

    def prove(i):
        if impossible(rows):
            return True
        if i == len(clauses):
            return False
        for row in clauses[i]:
            rows.append(row)
            ok = prove(i+1)
            rows.pop()
            if not ok:
                return False
        return True

    return prove(0)


def verify(name):
    T, first, last, witness = CASES[name]
    V = columns(first, last)
    assert 3*T > D
    counts = [0, 0, 0]

    def cover(lo, hi):
        counts[0] += 1
        i = max(range(5), key=lambda j: hi[j] - lo[j])
        fine = hi[i] - lo[i] == SIDE
        shifts = []
        for m in (1, 2):
            for x, y, p, n in translates(V, lo, hi, m, D-m*T, D):
                if (sum(max(0,b) for b in y) <= D-m*T
                        and sum(max(0,-a) for a in x) <= D):
                    counts[1] += 1
                    return
                if fine:
                    shifts.append((m, x, y, p, n))
        if fine:
            assert cell_covered(shifts), (name,lo)
            counts[2] += 1
            return
        cut = (lo[i] + hi[i]) // (2*SIDE) * SIDE
        a, b = hi.copy(), lo.copy()
        a[i] = b[i] = cut
        cover(lo, a)
        cover(b, hi)

    cover([0]*5, [c[-1] for c in V])
    print(name, "threshold", T, "/", D, "boxes", counts[0],
          "single-shift boxes", counts[1], "elimination cells", counts[2])

    # No shift satisfies both strict inequalities. P and N here are integers.
    for m in (1,2):
        partial = list(translates(V, witness, witness, m, D-m*T, D))
        assert all(p == 0 or n == 0 for x,y,p,n in partial)
        print(name, "m =", m, "witness closed hits", len(partial), "strict hits 0")


    # Check a point where one copy cannot work and two copies can.
    w, expected = {
        "C": ((239, 59, 239, 299, 139), 398),
        "E": ((11, 3, 191, 331, 171), 373),
    }[name]
    minimal = min(D-p for x,y,p,n in translates(V, w, w, 1, D, D))
    assert minimal == expected and minimal > D-T
    assert any(p>0 and n>0 for x,y,p,n in translates(V, w, w, 2, D-2*T, D))
    print(name, "one-copy minimum", minimal, "two-copy test passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    for label in CASES:
        verify(label)
