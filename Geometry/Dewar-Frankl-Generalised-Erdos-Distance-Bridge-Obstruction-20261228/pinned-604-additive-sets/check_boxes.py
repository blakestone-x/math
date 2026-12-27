"""Exact finite diagnostics for axes.md and anisotropic.md. Python 3.10+.

Run with assertions enabled. These small examples test identities and bounds,
not the asymptotic theorems. All geometric operations use integers.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd, prod

# A point (a,b,c,d) denotes a + b*t + i(c + d*t), with t^degree=2.
# Only products of two real linear expressions in t are needed.
ONE, T, I, IT = tuple(tuple(int(j == k) for k in range(4)) for j in range(4))
ZERO = (0, 0, 0, 0)


def dot(x, y, degree):
    a, b, c, d = x
    e, f, g, h = y
    p, q, r = a*e+c*g, a*f+b*e+c*h+d*g, b*f+d*h
    return (p+2*r, q) if degree == 2 else (p, q, r)


def quarter_turn(z):
    a, b, c, d = z
    return -c, -d, a, b


def primitive(row):
    g = gcd(*row)
    if not g:
        return row
    if next(v for v in row if v) < 0:
        g = -g
    return tuple(v // g for v in row)


def equations(rows):
    """Canonical rational row space via fraction-free elimination."""
    rows = list(map(primitive, rows))
    k = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(k, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[k], rows[pivot] = rows[pivot], rows[k]
        p = rows[k]
        for i, row in enumerate(rows):
            if i != k and row[j]:
                rows[i] = primitive(tuple(p[j]*x-row[j]*y for x, y in zip(row, p)))
        k += 1
    return tuple(rows[:k])


def box(sides, multiple):
    return product(*(range(-multiple*r, multiple*r+1) for r in sides))


def test(name, degree, basis, sides, exceptional, exceptional_ranks=()):
    d = len(basis)
    assert len(sides) == d and list(sides) == sorted(sides, reverse=True)
    assert len(equations(basis)) == d

    def point(coeff):
        return tuple(sum(a*b for a, b in zip(coeff, row)) for row in zip(*basis))

    def line(z):
        # A vector in the rational span lies on R z iff its dot product
        # with i*z vanishes coefficient by coefficient.
        return equations(zip(*(dot(quarter_turn(z), b, degree) for b in basis)))

    full = list(box(sides, 1))
    pts = [point(c) for c in full]
    n = len(pts)
    assert len(set(pts)) == n
    pin_rows = []
    for pin, denom in [(z, 1) for z in pts] + [((3, -2, 5, 1), 7)]:
        radii = []
        for z in pts:
            v = tuple(denom*a-b for a, b in zip(z, pin))
            radii.append(dot(v, v, degree))
        freq = Counter(radii)
        energy = sum(m*m for m in freq.values())
        positive = [m for r, m in freq.items() if any(r)]
        assert len(positive)*energy >= (n-1)**2
        pin_rows.append((energy, len(positive)))
        if pin == ZERO:
            center_energy = energy
            # Injective path of two edges, middle vertex fixed at the origin.
            pairs = {(x, y) for i, x in enumerate(radii) if any(x)
                     for j, y in enumerate(radii) if i != j and any(y)}
            hinge = len(positive)**2 - positive.count(1)
            assert len(pairs) == hinge

    lines = defaultdict(list)
    opposite = {}
    for c in box(sides, 4):
        if not any(c):
            continue
        z = point(c)
        key = line(z)
        if key not in opposite:
            opposite[key] = line(quarter_turn(z))
        lines[key].append(c)

    # Independent center collision count via (x-y, x+y), parity and bounds.
    two = {k: [c for c in group if all(abs(a) <= 2*r for a, r in zip(c, sides))]
           for k, group in lines.items()}
    total = 2*n-1  # x=y or x=-y
    direction_sum = critical = 0
    J = (4*max(sides)).bit_length()-1
    for k, group in lines.items():
        h = opposite[k]
        a, b = d-len(k), d-len(h)
        assert a+b <= d
        if len(set(sides)) == 1:
            m = min(max(map(abs, c)) for c in group)
            assert (len(group)+1)*m**a <= (m+8*sides[0])**a
        # Verify the product of ranks over dyadic scales in (2).
        bound = 1
        for j in range(-1, J+1):
            small = [c for c in group if all(abs(x)*(1 << (j+1)) <= 8*r
                                              for x, r in zip(c, sides))]
            if not small:
                break
            bound *= 2**len(equations(small))
        assert len(group)+1 <= bound
        if h not in lines:
            continue
        assert opposite[h] == k
        direction_sum += len(group)*len(lines[h])
        if a+b == d:
            critical += 1
            if name == 'cubic-module':
                # Q(i)-basis 1,t. A critical line forces real coordinate ratio.
                assert all(x*w == y*z for x, y, z, w in group)
        for u in two[k]:
            for v in two[h]:
                if all((x+y) % 2 == 0 and abs(x)+abs(y) <= 2*r
                       for x, y, r in zip(u, v, sides)):
                    assert not any(dot(point(u), point(v), degree))
                    total += 1
    assert total == center_energy
    maximum = max(e for e, _ in pin_rows)
    assert maximum <= n+prod(4*r+1 for r in sides)+direction_sum
    if len(set(sides)) == 1:
        C = 3**d+5**d+8*d*d*60**d
        assert maximum <= C*sides[0]**d*(J+1 if exceptional else 1)
    q = sum(sum(4*r >= 2**j for r in sides) in exceptional_ranks for j in range(J+1))
    assert maximum <= (1+2**d+24**d*(12*d+2*q))*n
    print(name, n, q, critical, center_energy, maximum,
          min(t for _, t in pin_rows[:-1]), pin_rows[-1][1], hinge)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    print('case n exceptional_scales critical_axes E0 max_tested_E min_internal_D external_D hinge0')
    test('square', 2, (ONE, I), (6, 6), True, (2,))
    test('skew', 2, (ONE, (1, 0, 2, 0)), (15, 2), True, (2,))
    test('irrational', 3, (ONE, IT), (6, 6), False)
    test('odd-rank', 2, (ONE, I, T), (2, 2, 2), False, (2,))
    test('mixed-scales', 2, (ONE, I, T), (6, 3, 1), False, (2,))
    test('cubic-module', 3, (ONE, I, T, IT), (1, 1, 1, 1), False, (2,))
    test('quartic-field', 2, (ONE, I, T, IT), (1, 1, 1, 1), True, (2, 4))
    print('All exact finite checks passed.')
