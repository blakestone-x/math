"""Check the explicit affine sequencing construction in nonprime finite fields."""

def field_tables(p, modulus):
    """Encode sum c_i X^i as sum c_i p^i, reducing by the monic modulus."""
    degree = len(modulus) - 1
    q = p ** degree
    digits = [tuple(x // p**i % p for i in range(degree)) for x in range(q)]

    def encode(values):
        return sum((v % p) * p**i for i, v in enumerate(values))

    def multiply(a, b):
        poly = [0] * (2 * degree - 1)
        for i, x in enumerate(a):
            for j, y in enumerate(b):
                poly[i + j] += x * y
        for i in reversed(range(degree, len(poly))):
            for j in range(degree):
                poly[i - degree + j] -= poly[i] * modulus[j]
        return encode(poly[:degree])

    mul = [[multiply(a, b) for b in digits] for a in digits]
    sub = [[encode(x - y for x, y in zip(a, b)) for b in digits] for a in digits]
    # This checks that the chosen polynomial quotient is indeed a field.
    assert modulus[-1] == 1 and all(len(set(row)) == q for row in mul[1:])
    inv = [None] + [row.index(1) for row in mul[1:]]
    return q, mul, sub, inv


def check(p, modulus):
    q, mul, sub, inv = field_tables(p, modulus)
    # Normalize the nonzero trace to one. The theorem guarantees a suitable c.
    for c in range(1, q):
        line = [1]
        while line[-1] != 0:
            value = sub[1][mul[c][inv[line[-1]]]]
            if value in line:
                break
            line.append(value)
        if len(line) == q and line[-1] == 0:
            break
    else:
        raise AssertionError("no full cycle")

    ratios = []
    for x, y, z in zip(line, line[1:], line[2:]):
        ratio = mul[sub[z][y]][inv[sub[x][y]]]
        formula = mul[sub[0][c]][inv[sub[x][c]]]
        assert ratio == formula
        ratios.append(ratio)
    assert sorted(ratios) == list(range(2, q))

    # Verify every affine image of every finite triple, independently of the formula.
    seen = bytearray(q**3)
    for a in range(1, q):
        for b in range(q):
            row = [sub[mul[a][x]][b] for x in line]  # ax-b spans the affine group
            for x, y, z in zip(row, row[1:], row[2:]):
                key = (x * q + y) * q + z
                assert not seen[key]
                seen[key] = 1
    assert sum(seen) == q * (q - 1) * (q - 2)
    print(f"GF({q}): c={c}, {q - 2} ratios, {sum(seen)} ordered triples checked")


if __name__ == "__main__":
    for p, modulus in [
        (2, (1, 1, 1)), (2, (1, 1, 0, 1)), (3, (1, 0, 1)),
        (2, (1, 1, 0, 0, 1)), (5, (2, 0, 1)), (3, (1, 2, 0, 1)),
        (2, (1, 0, 1, 0, 0, 1)), (7, (1, 0, 1)), (2, (1, 1, 0, 0, 0, 0, 1)),
    ]:
        check(p, modulus)
