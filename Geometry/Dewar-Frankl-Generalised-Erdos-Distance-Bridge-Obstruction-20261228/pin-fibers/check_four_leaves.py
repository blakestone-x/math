"""Exact diagnostics for four-leaf graph contractions, Python 3.10+.

Bridges may be oriented in either direction on each drawing. Local triangles
are injective. Global repetitions are retained for the matrix comparison.
This checks finite identities and exponents, not the asymptotic estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product

if not __debug__:
    raise SystemExit("Run with assertions enabled.")

P = tuple(product(range(3), repeat=2))[:-1]
X = tuple(range(len(P)))
Z = tuple(product(X, repeat=2))


def length(i, j):
    return sum((a-b)**2 for a, b in zip(P[i], P[j]))


# Asymmetric, loop-free relation with more than one color per length.
U = {(a, b): (length(a, b), a % 2) for a, b in Z
     if (b-a) % len(X) in ((1, 2) if a % 2 else (1, 2, 3))}
assert set(U) != {(b, a) for a, b in U}
assert len(set(U.values())) > len({r for r, i in U.values()})


def triangle(p):
    a, b, c = p
    return length(a, b), length(b, c), length(c, a)


local = defaultdict(list)
for point in permutations(X, 3):
    local[triangle(point)].append(point)
paired_triangles = [tuple(zip(p, q)) for group in local.values()
                    for p, q in product(group, repeat=2)]


def direct(slots, connector, flips):
    # Start with a center or central triangle. Either four leaf arms
    # attach to those slots, or two do and the connector leads to a
    # second branch vertex with the remaining two arms.
    if slots is not None:
        drawings = [(p, (triangle(p),)) for p in permutations(X, 3)]
    else:
        drawings = [((a,), ()) for a in X]
        slots = (0,)*4
    roots = ((slots[0], slots[1], slots[2]) + (-1,)*(connector-1) + (-1, -2)
             if connector else slots)
    assert len(roots) == len(flips)
    for root, flip in zip(roots, flips):
        choices = []
        for pts, word in drawings:
            a = pts[root]
            for b in X:
                color = U.get((b, a) if flip else (a, b))
                if color:
                    choices.append((pts+(b,), word+(color,)))
        drawings = choices
    simple = sum(len(set(p)) == len(p) for p, _ in drawings)
    return Counter(word for _, word in drawings), simple


def compare(positions, opposite, vec, labels):
    result = Counter()
    for ((a, b), ca), ((c, d), cb) in product(U.items(), repeat=2):
        if ca != cb and (labels or ca[0] != cb[0]):
            continue
        i, j = (b, a) if positions else (a, b)
        k, m = (d, c) if opposite else (c, d)
        result[i, k] += vec[j, m]
    return result


def contracted(slots, connector, f, g, labels):
    def edge(i, vec):
        return compare(f[i], g[i], vec, labels)

    one = Counter({z: 1 for z in Z})
    left = [edge(0, one), edge(1, one)]
    right = [edge(-2, one), edge(-1, one)]
    if connector:
        vec = Counter({z: right[0][z]*right[1][z] for z in Z})
        for i in reversed(range(2, 2+connector)):
            vec = edge(i, vec)
        incoming = left + [vec]
    else:
        incoming = left + right
    if slots is None:
        domain = ((z,)*len(incoming) for z in Z)
    else:
        domain = (tuple(pair[s] for s in slots) for pair in paired_triangles)
    total = 0
    for assignment in domain:
        value = 1
        for message, z in zip(incoming, assignment, strict=True):
            value *= message[z]
        total += value
    return total


def strip(records):
    plain = Counter()
    for word, weight in records.items():
        plain[tuple(k[0] if len(k) == 2 else k for k in word)] += weight
    return plain


def check(slots, connector):
    totals = Counter()
    for f in product((0, 1), repeat=4+connector):
        opposite = tuple(1-x for x in f)
        colored, simple = direct(slots, connector, f)
        totals['drawings'] += colored.total()
        totals['injective'] += simple
        for g in (f, opposite):
            other = colored if g == f else direct(slots, connector, g)[0]
            for labels in (True, False):
                first, second = ((colored, other) if labels
                                 else (strip(colored), strip(other)))
                total = sum(v*second[k] for k, v in first.items())
                assert contracted(slots, connector, f, g, labels) == total
                totals['checks'] += 1
    assert 0 < totals['injective'] < totals['drawings']
    print(slots, connector, *(totals[k] for k in ('drawings', 'injective', 'checks')))
    return totals


def parameters():
    assert F(19, 20)-F(3, 4) == F(1, 5)
    assert 2*F(19, 20)-1 == F(9, 10)
    assert F(4, 5)-F(3, 4) == F(1, 20)
    assert 6+110*F(5, 4) == F(287, 2) < 144
    assert 144-50 == 94
    main = F('0.21')*F(5, 4)
    gain = F('0.4')-main-F('0.04')-F('2.02')*F('0.045')
    assert main == F('0.2625') and gain == F('0.0066') > 0
    p = F(11, 2)
    assert F(2, 5)*F(3, 4)+F(3, 5)*F(7, 8) == F(33, 40)
    assert F(33, 40) - (1-1/p) == F(3, 440) > 0
    assert F(1, 5) > 1/p
    assert (p-4)/(p-1) == F(1, 3)
    assert F(5, 11)+3/p == 1
    assert F('0.60')*F(3, 13) > F('0.12')
    print('main exponent', main, 'final gain', gain)


if __name__ == '__main__':
    print('signed bridge orientations with/without colors')
    print('triangle slots, connector length, drawings, injective, checks')
    total = Counter()
    for length_ in range(3):
        total.update(check(None, length_))
    for marks in [(0, 0, 0, 0), (0, 0, 1, 1), (0, 0, 1, 2)]:
        total.update(check(marks, 0))
    for marks in [(0, 0, 0), (0, 1, 2)]:
        total.update(check(marks, 1))
    print('total checks', total['checks'], 'drawings', total['drawings'],
          'injective', total['injective'])
    parameters()
    print('PASS')
