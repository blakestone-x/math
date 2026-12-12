"""Exact checks for the disk theorem. Python 3.10+, standard library only."""
from fractions import Fraction as Q
from math import factorial


def check_table(m, endpoints, bounds, limit):
    x = list(map(Q, endpoints.split()))
    u = list(map(Q, bounds.split()))
    assert len(x) == len(u)
    for v, bound in zip(x, u):
        a = (m - 2) * v**2 / (2 * (m + v**2))
        low = sum(a**k / factorial(k) for k in range(41))
        assert 1 / ((1 + v**2 / m) * low) < bound
    total = sum((b-a)*y for a, b, y in zip(x, x[1:], u))
    total += u[-1] * (m + x[-1]**2) / x[-1]
    assert total < Q(limit)
    print(f"m={m}   integral < {total} < {limit}")


def trim(p):
    while p and p[-1] == 0:
        p.pop()
    return p


def sturm(p):
    p = trim([Q(v) for v in p])
    assert p
    seq = [p]
    if len(p) > 1:
        seq.append([j*v for j, v in enumerate(p) if j])
    while len(seq[-1]) > 1:
        r, g = seq[-2][:], seq[-1]
        while len(r) >= len(g):
            a = r[-1] / g[-1]
            d = len(r) - len(g)
            for j, v in enumerate(g):
                r[d+j] -= a*v
            trim(r)
        assert r, "multiple zero"
        seq.append([-v/abs(r[-1]) for v in r])
    return seq


def variations(seq, endpoint):
    vals = [p[-1] if endpoint is None else
            sum(v * endpoint**j for j, v in enumerate(p)) for p in seq]
    signs = [v > 0 for v in vals if v]
    return sum(a != b for a, b in zip(signs, signs[1:]))


def square_checks(last):
    rows = [[1]]
    counts = []
    for n in range(1, last+1):
        old = rows[-1]+[0]
        row = [0]+[k*old[k]+(n+1-k)*old[k-1] for k in range(1, n+1)]
        rows.append(row)
        weight = [row[k]*sum(p*(-1)**j for j, p in enumerate(rows[k]))
                  for k in range(n, 0, -1)]
        ws = sturm(weight)
        inf = variations(ws, None)
        assert variations(ws, 0)-inf == (n-1)//2
        predicted = 1 + variations(ws, 1)-inf
        square = [sum(row[k]*rows[k][j] for k in range(j, n+1))
                  for j in range(n+1)]
        ps = sturm(square)
        # Sturm counts (-1,0], excluding any boundary zero at -1.
        actual = variations(ps, -1)-variations(ps, 0)
        assert actual == predicted, n
        counts.append(actual)
    print(f"ordinary square, open-disk counts for n=1..{last}")
    print(*counts)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    check_table(17, "1.85 2.25 2.75 3.5 4.5 6 9",
                ".237 .138 .069 .0252 .0078 .002 .00036", ".27")
    check_table(100, "2.4 3 4 5 8",
                ".066 .0161 .00101 .000045 .000001", ".06")
    square_checks(32)
