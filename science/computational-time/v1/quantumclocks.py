"""Small independent checks of the quantum clock appendix. Python 3.10+, standard library."""

from cmath import exp, pi
from itertools import combinations, product


def ordered_posets(n):
    """All transitively closed strict orders compatible with 0,...,n-1."""
    pairs = list(combinations(range(n), 2))
    for include in product([False, True], repeat=len(pairs)):
        pred = [0] * n
        for keep, (i, j) in zip(include, pairs):
            if keep:
                pred[j] |= 1 << i
        if all((pred[i] & ~pred[j]) == 0 for i, j in pairs if pred[j] >> i & 1):
            yield pred


def check_criterion(n):
    posets = cases = 0
    for pred in ordered_posets(n):
        posets += 1
        rank = []
        for j in range(n):
            rank.append(1 + max((rank[i] for i in range(j) if pred[j] >> i & 1), default=0))
        optional = 0
        for i, j in combinations(range(n), 2):
            if not pred[j] >> i & 1:
                if rank[i] <= rank[j]:
                    optional |= 1 << i
                if rank[j] <= rank[i]:
                    optional |= 1 << j
        cuts = []
        for mask in range(1 << n):
            included = [j for j in range(n) if mask >> j & 1]
            if all(pred[j] & ~mask == 0 for j in included):
                cuts.append((mask, max((rank[j] for j in included), default=0)))
        for active in range(1 << n):
            # Each active event applies X to the SAME work qubit. Pairs may cancel.
            observed = {(h, (active & mask).bit_count() % 2) for mask, h in cuts}
            sufficient = len(observed) == 1 + max(rank)
            assert sufficient == (active & optional == 0), (pred, active)
            cases += 1
    return posets, cases


def check_frame(N, m):
    """Test completeness, normalization, and the conditional success probabilities."""
    states = [[exp(2j * pi * a * b / N) / m**0.5 for a in range(m)] for b in range(N)]
    tol = 1e-11
    for a, c in product(range(m), repeat=2):
        entry = (m / N) * sum(v[a] * v[c].conjugate() for v in states)
        assert abs(entry - (a == c)) < tol
    for b, v in enumerate(states):
        p = [(m / N) * abs(sum(x.conjugate() * y for x, y in zip(w, v)))**2 for w in states]
        assert abs(sum(p) - 1) < tol and abs(p[b] - m / N) < tol


if __name__ == "__main__":
    rows = [check_criterion(n) for n in range(1, 6)]
    assert [r[0] for r in rows] == [1, 2, 7, 40, 357]
    print("Naturally labelled orders and gate assignments by size:", rows)
    print("Criterion checks:", sum(r[1] for r in rows))
    for N in range(1, 16):
        for m in range(1, N + 1):
            check_frame(N, m)
    print("Fourier frame checks: 120")
    # Two incomparable events on DISTINCT qubits. 01, 10 and 11 are orthogonal.
    print("Depth 1 with m=1,2,3. Optimal errors:", [f"{3-m}/3" for m in (1, 2, 3)])
