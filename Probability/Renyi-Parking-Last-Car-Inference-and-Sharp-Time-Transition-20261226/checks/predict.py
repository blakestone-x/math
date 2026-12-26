"""Limit predictions. Integrate the rank and lottery laws with mpmath."""

import mpmath as mp

mp.mp.dps = 32
c = mp.exp(-2 * mp.euler)


def rank_prob(r):
    def term(z):
        q = 1 / (z + mp.exp(-z))
        return z * mp.exp(-z) * q * (1 - q) ** (r - 1)

    return mp.quad(term, [0, 1, 5, mp.inf])


def lattice(b):
    # First occupied class j. Integrate with q = exp(-winning clock * rate).
    # Every omitted j requires all examined classes to be empty.
    total = mp.mpf(0)
    j = 1
    while mp.exp(-(j - 1) * b) > mp.mpf("1e-12"):

        def term(q):
            if q == 1:
                return 0
            tail = q / mp.expm1(-mp.log(q) / j)
            return mp.exp(-b * (j + tail)) * mp.expm1(b * (1 - q)) / (1 - q)

        total += mp.quad(term, [0, 0.5, 1])
        j += 1
    return total


if __name__ == "__main__":
    print("c", mp.nstr(c, 18))
    for r in range(1, 5):
        print("rank", r, mp.nstr(rank_prob(r), 14))
    print("continuum median time / L", mp.nstr(c / mp.log(2), 14))
    for ratio in [1, 4, 16]:
        b = c * ratio
        print("L/k", ratio, "b", mp.nstr(b, 10), "optimal", mp.nstr(lattice(b), 11))
    print(
        "continuum scaled last time and max-gap deficit joint <= 1",
        mp.nstr(mp.exp(-1) * (1 - mp.exp(-1)), 12),
    )
    print("TV when t=sqrt(L)*log(L)/4", mp.nstr(1 - mp.exp(-c), 12))
