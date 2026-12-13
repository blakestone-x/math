"""Check the seven rational-function bounds in span-bound.md.
Python 3.10+ with python-flint 0.9.0, assertions enabled.
"""
from equation import build
from exact import F, diff, one, z


def lcm(a, b):
    return a * (b // a.gcd(b))


def denominator(entries):
    q = one
    for r in entries:
        q = lcm(q, r.d)
    return q


def degree(f):
    assert f and all(i == 0 for i in f.degrees()[1:])
    return int(f.degrees()[0])


def cleared_degree(entries, q):
    # Return the largest degree of a nonzero coordinate after clearing q.
    assert all(not q % r.d for r in entries)
    return max((degree(r.n * (q // r.d)) for r in entries if r), default=0)


def periods(row, matrix):
    # New column = T times the old column. Row coordinates transform by T^-1.
    a, b = matrix[0][:2]
    assert b and not any(matrix[0][2:])
    V = (4 * z - 1) / z
    O, I = F(0), F(1)
    T = [[I, O, O, O], [z * a, z * b, O, O], [O, O, V, O], [O, O, O, I]]

    def right(v, m):
        return [sum(x * y for x, y in zip(v, col)) for col in zip(*m)]

    def convert(v):
        u = [v[0] - v[1] * a / b, v[1] / (z * b), v[2] / V, v[3]]
        assert all(not p - q for p, q in zip(right(u, T), v))
        return u

    changed = []
    for v in T:
        w = [diff(c) + d for c, d in zip(v, right(v, matrix))]
        changed.append(convert(w))
    return convert(row), changed


def parameters(row, matrix):
    n = len(row)
    assert len(matrix) == n and all(len(v) == n for v in matrix)
    entries = [z * c for v in matrix for c in v]
    q = denominator(row)
    Q = lcm(q // q.gcd(q.derivative(0)), denominator(entries))
    assert not (Q * q.derivative(0)) % q
    A = cleared_degree(row, q)
    B = max(degree(Q), cleared_degree(entries, Q))
    return n, degree(q), A, degree(Q), B


def main():
    labels = ['rational', 'radical0', 'radical1', 'radical2', 'radical3',
              'cubic', 'periods']
    blocks = build()
    assert len(blocks) == len(labels)
    blocks[-1] = periods(*blocks[-1])
    table = [parameters(*pair) for pair in blocks]
    print('block n deg(q) A deg(Q) B')
    for name, values in zip(labels, table):
        print(name, *values)
    assert table == [(1, 43, 43, 39, 39), (1, 3, 2, 3, 3),
                     (1, 2, 3, 6, 6), (1, 10, 11, 13, 13),
                     (1, 8, 8, 8, 8), (2, 15, 14, 14, 14),
                     (4, 8, 6, 11, 12)]
    n, a, b = [sum(t[0] * (t[j] if j else 1) for t in table)
               for j in (0, 2, 4)]
    assert (n, a, b) == (11, 119, 145)
    m = 1580
    variables = (b + 1) * (m + 1)
    equations = a + n * (b + 1) + b * m
    assert variables == equations + 1
    print('Weighted A and B', a, b)
    print('Variables', variables, 'equation bound', equations)
    print('Shift span at most', b, 'coefficient degree at most', m)


if __name__ == '__main__':
    main()
