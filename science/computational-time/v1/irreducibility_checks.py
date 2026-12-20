"""Small exact checks of Appendix 4. Run with Python 3 and no packages."""

from itertools import product


def ceil_log2(n):
    assert n >= 1
    return (n - 1).bit_length()


def multiply(a, b):
    columns = list(zip(*b))
    return tuple(tuple(sum(x*y for x, y in zip(row, col)) for col in columns)
                 for row in a)


def radius(a):
    return max(sum(map(abs, row)) for row in a)


def finite_radius(a, q):
    return max(sum(min(x % q, -x % q) for x in row) for row in a)


def character_depths(q):
    """Independently generate attainable frequencies by closing under products."""
    reached = {(0, 0), (1, 0), (0, 1), (q-1, 0), (0, q-1)}
    depth = {v: 0 for v in reached}
    d = 0
    while len(reached) < q*q:
        d += 1
        new = {((x+u) % q, (y+v) % q)
               for (x, y), (u, v) in product(reached, repeat=2)}
        assert reached < new
        depth.update({v: d for v in new - reached})
        reached = new
    return depth


def check_torus():
    identity = ((1, 0), (0, 1))
    a = ((1, 1), (1, 0))
    b = ((0, 1), (1, -1))
    assert multiply(a, b) == identity
    fg = [1, 2]
    for _ in range(160):
        fg.append(sum(fg[-2:]))
    assert [ceil_log2(i) for i in fg[:6]] == [0, 1, 2, 3, 3, 4]
    frequencies = {q: character_depths(q) for q in range(2, 17)}
    forward = backward = identity
    for k in range(161):
        assert radius(forward) == radius(backward) == fg[k]
        for q, table in frequencies.items():
            for matrix in (forward, backward):
                actual = max(table[(x % q, y % q)] for x, y in matrix)
                predicted = ceil_log2(finite_radius(matrix, q))
                assert actual == predicted
                assert predicted <= ceil_log2(2 * (q // 2))
                if 2*fg[k] < q:
                    assert predicted == ceil_log2(fg[k])
        forward = multiply(a, forward)
        backward = multiply(b, backward)
    print("Torus checks passed for both directions, k = 0..160, q = 2..16.")


def step(rows, m):
    """Each integer represents a row of the linear map over the two-element field."""
    result = [0] * len(rows)
    for word, row in enumerate(rows):
        if word % 2 == 0:
            row ^= rows[word + 1]
        rotated = (word >> 1) | ((word & 1) << (m - 1))
        result[rotated] = row
    return result


def check_bits():
    for m in range(1, 11):
        original = [1 << j for j in range(1 << m)]
        rows = original[:]
        for k in range(4*m + 1):
            a = k % (2*m)
            count = 1 << min(a, 2*m-a)
            assert count == rows[0].bit_count() == max(x.bit_count() for x in rows)
            assert rows[-1] == original[-1]
            assert (rows == original) == (a == 0)
            rows = step(rows, m)
    print("Reversible binary checks passed for m = 1..10 over two periods each.")


if __name__ == "__main__":
    check_torus()
    check_bits()
