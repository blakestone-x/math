"""Rational finite checks of the tail splice. No asymptotic speed simulation."""
from fractions import Fraction as Q
from collections import defaultdict


def law(H):
    m = min(H)
    end = max(H)
    assert H[end] == 0
    d = {2**k: Q(H[k] - H[k + 1], 2**(k - 1)) for k in range(m, end)}
    # Fill the two initial atoms to obtain mean two
    d[1] = sum((j - 2)*p for j, p in d.items())
    d[2] = 1 - sum(d.values())
    assert min(d.values()) >= 0
    assert sum(j*p for j, p in d.items()) == 2
    assert sum(d.values()) == 1
    return d


def clipped(d, m):
    a = defaultdict(Q)
    for j, p in d.items():
        a[min(m, j)] += p
    return dict(a)


def main():
    cuts = [20, 52, 116]
    end = 280
    H = {i: Q(1, i**2) for i in range(10, end)}
    H[end] = Q(0)
    frozen = []
    comparisons = 0
    for n, power in zip(cuts, [3, 2, 3]):
        old = law(H)
        G = H.copy()
        for i in range(2*n + 1, end):
            G[i] = min(H[2*n], Q(1, (200 if power == 2 else 1)*i**power))
        delta = sum((G[k]-H[k])/2**(k-n-1) for k in range(2*n+1, end))
        assert delta
        G[n+1] -= delta
        new = law(G)
        frozen.append((old, n))
        assert clipped(new, 2**n + 1) != clipped(old, 2**n + 1)
        for reference, k in frozen:
            # All gaps between powers of two have identical tail probabilities.
            for cap in sorted({1, 2, *(2**i for i in range(1,k+1)),
                               *(2**i+1 for i in range(1,k))}):
                assert clipped(new, cap) == clipped(reference, cap)
                comparisons += 1
        H = G
    print("Three exact successive splices. Clipped laws checked:", comparisons)
    print("Clipped laws differ at one slot beyond each new ceiling.")
    print("Checks of the finite coupling only. No limiting speed inferred.")


if __name__ == "__main__":
    main()
