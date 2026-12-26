"""Repeat the seeded review of (9) and (12). Python standard library."""
import random
from fractions import Fraction as Q

from verify_next import predict, spin_coefficients


def review():
    rng = random.Random(126026)
    count = 0
    for _ in range(60):
        n = rng.choice([2, 3, 4, 5])
        m = rng.choice([2, 3]) if n > 3 else rng.choice([2, 3, 4])
        identity = tuple(range(m))
        # A path with an additional edge acting transitively on the sheets
        # guarantees a connected lift. Add independently permuted edges.
        edges = [(i, i+1, Q(rng.randint(1, 10), 11), identity) for i in range(n-1)]
        edges.append((0, 1, Q(7, 12), identity[1:]+identity[:1]))
        for _ in range(rng.randrange(1, 5)):
            u, v = rng.sample(range(n), 2)
            edges.append((u, v, Q(rng.randint(1, 10), 11), tuple(rng.sample(identity, m))))
        base = spin_coefficients(n, [(i, j, p) for i, j, p, _ in edges], n+1)
        lift = spin_coefficients(n*m, [(i+n*k, j+n*tau[k], p)
                                        for i, j, p, tau in edges for k in range(m)], n+1)
        for s in range(m):
            for a in range(n):
                R, d0, d1, _, _ = predict(n, edges, m, a, s)
                assert base[a][:R] == lift[a+n*s][:R]
                assert base[a][R] + d0 == lift[a+n*s][R]
                assert base[a][R+1] + d1 == lift[a+n*s][R+1]
                count += 1
    print(f"Seeded review matched both formulas at {count} roots over 60 covers.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    review()
