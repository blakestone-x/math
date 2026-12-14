"""Independent local test of the deceptive degree-two residue at 293.

No polynomial inverse, normalization routine or bulk census is used.
Read operator CSV. Work pointwise with the first Taylor coefficients.
"""

from hashlib import sha256
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

p = 293
b, c = 160, 82
raw = Path(sys.argv[1]).read_bytes()
assert (
    sha256(raw).hexdigest()
    == "4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"
)
Q = [[int(n) % p for n in row.split(b",")] for row in raw.splitlines()]


def value(f, x):
    a, d = 0, 0
    for v in f[::-1]:
        a, d = (v + x * a) % p, (a + x * d) % p
    return a, d


def row(s, i):
    powers = [(1, 0), (0, 1)]
    for k in range(2, 30):
        powers.append(tuple((-b * a - c * d) % p for a, d in zip(powers[-1], powers[-2])))
    terms = [value(f, s - i) for f in Q]
    return [
        tuple(sum(v * a[j] for v, a in zip(r, powers[i:])) % p for j in range(2))
        for r in zip(*terms)
    ]


def det(x, y):
    return (x[0] * y[1] - x[1] * y[0]) % p


for root, j in [(-32, 0), (-31, 1)]:
    t = root - j
    assert t == -32
    assert all(
        (2 * r - 9) % p and (r - 2) % p and r % p not in range(8) for r in [root, root - 1]
    )
    # q_0 = G*lambda. At -32 G has a simple zero. At -31,-33 G is a unit.
    assert not value(Q[0], t)[0] and value(Q[0], t)[1]
    assert value(Q[0], t - 1)[0] and value(Q[0], t + 1)[0]
    beta = value(Q[1], t)[0] * pow(value(Q[0], t - 1)[0], -1, p) % p
    vals, der = zip(*(row(root, i) for i in range(3)))
    print("t", root, "rows", vals, "derivatives", der)
    assert vals[j] == vals[j + 1] == (0, 0)
    assert all(det(vals[a], vals[k]) == 0 for a in range(3) for k in range(a))
    # Both rows vanish, so the numerator derivative needs beta's value only.
    W = tuple((a - beta * d) % p for a, d in zip(der[j], der[j + 1]))
    witness = det(W, vals[2 - 2 * j])
    assert witness
    print("  beta", beta, "scaled normalized row", W, "wedge with other raw row", witness)
