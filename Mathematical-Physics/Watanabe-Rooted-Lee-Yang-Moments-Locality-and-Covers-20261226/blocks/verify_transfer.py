"""Independent harmonic and cycle-transfer checks for asymmetry.md and cactus.md."""

from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import prod
import sympy as sp

C = Counter()
D = Counter()
walsh = Counter()
for spins in product([-1, 1], repeat=5):
    x, y, r, s, z = spins
    w = 150 + 147 * x * y + 10 * (x + y) * (r + s + z) + 2 * (r * s + r * z + s * z)
    harmonic = abs(sum(spins))
    C[harmonic] += w
    if x != y:
        D[harmonic] += w
    for subset in range(32):
        walsh[subset] += w * prod(x for i, x in enumerate(spins) if (subset >> i) & 1)
assert min(walsh.values()) == 0
assert walsh[0] == 150 * 32
assert walsh[3] == 147 * 32
assert [walsh[mask] for mask in (5, 9, 17, 6, 10, 18)] == [10 * 32] * 6
assert sum(walsh[mask] for mask in (12, 20, 24)) == 6 * 32
assert sum(walsh.values()) == 32 * (150 + 147 + 60 + 6)
assert C == {1: 2148, 3: 1926, 5: 726}
assert D == {1: 12, 3: 36}
c = sp.Symbol("c")
for name, freqs in [("F", C), ("D", D)]:
    print(name, dict(sorted(freqs.items())))
    expr = sum(w * sp.chebyshevt(k, c) for k, w in freqs.items())
    target = 96 * c**3 * (121 * c**2 - 71) if name == "F" else 48 * c * (3 * c**2 - 2)
    assert sp.expand(expr - target) == 0
    print("Chebyshev", sp.factor(expr))
    print(
        "normalized at cos^2=71/121", sp.factor((expr / c**5).subs(c, sp.sqrt(71) / 11))
    )

# Independently compare the change at one cycle, for a,b,c triangular
# with a the contact. Allowing an arbitrary exterior is equivalent to
# comparing each terminal spin assignment before its contraction.
# Edge weights are 1 on agreement and p_e on disagreement.
for p, q, v in [(Q(2, 5), Q(1, 3), Q(4, 7)), (Q(1, 8), Q(5, 9), Q(8, 9))]:
    det = None
    for h, k in [(Q(2, 3), Q(5, 7)), (Q(4, 3), Q(13, 5)), (Q(1), Q(1))]:
        T = {}
        for i, j in product((-1, 1), repeat=2):
            T[i, j] = sum(
                h**b * k**c * p ** (i != b) * q ** (b != c) * v ** (c != j)
                for b, c in product((-1, 1), repeat=2)
            )
        Dt = T[1, 1] * T[-1, -1] - T[-1, 1] * T[1, -1]
        if det is None:
            det = Dt
        assert Dt == det == (1 - p**2) * (1 - q**2) * (1 - v**2)
        DU = 2 * det
        for m in [2, 3, 4, 5]:
            for signs in product((-1, 1), repeat=m):
                ids = range(m)
                x = prod(T[s, s] for s in signs)
                y = prod(T[s, signs[(i + 1) % m]] for i, s in enumerate(signs))
                n = sum(s != signs[(i + 1) % m] for i, s in enumerate(signs))
                assert y == x * (T[-1, 1] * T[1, -1] / T[1, 1] / T[-1, -1]) ** (n // 2)
                e = sum(
                    DU
                    / 8
                    * (1 - signs[i] * signs[(i + 1) % m])
                    * prod(
                        T[signs[h], signs[h]] for h in ids if h not in (i, (i + 1) % m)
                    )
                    for i in ids
                )
                if m <= 3:
                    assert x - y == e
                else:
                    assert (x - y == e) == (n <= 2)
print("all transfer identities pass")
