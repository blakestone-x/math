"""Independent exact checks for memory.md. Standard library only.

All path indices in this program start at zero. For n labs, wire i connects
lab i to i+1. Label i consists of bits X_i and X_(i-1) XOR X_(i-2).
"""

from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product


def labels(bits):
    """bits starts at X_{-2}. Low label bit is the power of Pauli X."""
    return tuple(x | ((a ^ b) << 1) for a, b, x in zip(bits, bits[1:], bits[2:]))


def closed(n, r):
    """Minimum d in the threshold of Section 5."""
    if r == 1:
        return max(0, n-3)
    return next(d for d in range(n+1) if n <= (d//2+1)*(r+2)+2*(d % 2))


def rank(mask):
    """Binary row elimination on the actual observed forms. No run formula."""
    pivots = {}
    while mask:
        one = mask & -mask
        mask ^= one
        for row in (one << 2, one | (one << 1)):
            while row:
                level = row.bit_length()
                if level not in pivots:
                    pivots[level] = row
                    break
                row ^= pivots[level]
    return len(pivots)


def check_nullity():
    for mask in range(1 << 15):
        # Indicator at j in (1) as a bit mask.
        hits = mask & (mask << 1) & ((mask << 2) | (mask << 3))
        assert 2*mask.bit_count()-rank(mask) == hits.bit_count()
    print("15-wire nullity: 32768 direct binary ranks matched the local sum")


def schedule_cost(word):
    """Full-row rank charge for a given assignment of batch indices."""
    seen = 0
    charge = 0
    for t in sorted(set(word)):
        for cut in (False, True):
            new = sum(1 << i for i, (a, b) in enumerate(zip(word, word[1:]))
                      if max(a, b) == t and (a >= b) == cut)
            if cut:
                charge += 2*new.bit_count() - rank(seen | new) + rank(seen)
            seen |= new
    assert seen == (1 << (len(word)-1))-1
    return charge


def check_small_schedules():
    count = 0
    for r in range(1, 5):
        for n in range(2, 8):
            best = min(schedule_cost(word) for word in product(range(r), repeat=n))
            assert best == closed(n, r)
            count += r**n
    print(f"Exhaustive batch assignments: {count} direct rank costs, 24 minima")


def exact_support_game(n):
    """Optimize success of a support test by brute force, without rank.

    At each state the called set and the labels of its internal wires are
    already known. Enumerate every next batch, maximize over its free labels,
    and average over its newly random labels. Impossible partial assignments
    contribute zero and are omitted from the sum. Fractions are exact.
    """
    all_labs = (1 << n)-1
    law = {labels(bits) for bits in product(range(2), repeat=n+1)}
    assert len(law) == 2**min(n+1, 2*(n-1))

    @lru_cache(None)
    def edges(S):
        return tuple(i for i in range(n-1) if (S >> i) & 3 == 3)

    @lru_cache(None)
    def completions(S):
        by_old = {}
        for z in law:
            by_old.setdefault(tuple(z[i] for i in edges(S)), []).append(z)
        return by_old

    @lru_cache(None)
    def success(S, old, rounds):
        if S == all_labs:
            return F(1)
        best = F(0)
        pending = all_labs ^ S
        A = pending
        while A:
            T = S | A
            new = [i for i in edges(T) if i not in edges(S)]
            free = [i for i in new if S & (1 << i)]
            outcomes = {}
            for z in completions(S)[old]:
                f = tuple(z[i] for i in free)
                outcomes.setdefault(f, set()).add(tuple(z[i] for i in edges(T)))
            for options in outcomes.values():
                subtotal = sum(success(T, child, rounds-1) for child in options)
                best = max(best, subtotal / 4**(len(new)-len(free)))
            if rounds == 1 or best == 1:
                break
            A = (A-1) & pending
        return best

    for r in range(1, n+1):
        assert success(0, (), r) == F(1, 2**closed(n, r))


def local_step(word):
    """Incremental cost from the last three or four wire times."""
    times = [(max(a, b), int(a >= b)) for a, b in zip(word, word[1:])]
    return max(times[-1], times[-2], min(times[:-2]))[1]


def check_long_dp():
    count = 0
    for r in range(1, 9):
        # Store the finite transition table once. This test favors runtime.
        transitions = {
            w: [(w[1:]+(t,), local_step(w+(t,))) for t in range(r)]
            for w in product(range(r), repeat=4)
        }
        dp = {w: local_step(w) for w in transitions}
        for n in range(4, 101):
            if n > 4:
                nxt = {}
                for w, cost in dp.items():
                    for suffix, extra in transitions[w]:
                        candidate = cost + extra
                        if candidate < nxt.get(suffix, n):
                            nxt[suffix] = candidate
                dp = nxt
            assert min(dp.values()) == closed(n, r)
            count += 1
    print(f"Path DP: {count} optima matched Section 5, n=4..100 and r=1..8")


def pauli(label, state):
    """Apply X^a Z^b to an unnormalized real two-vector."""
    x, y = state
    if label & 2:
        y = -y
    return (y, x) if label & 1 else (x, y)


def live_probe(z, bit):
    """Measure X after two Pauli links, a Hadamard and a third Pauli link."""
    x, y = pauli(z[1], pauli(z[0], (1-bit, bit)))
    u, v = pauli(z[2], (x+y, x-y))
    # Hadamard's common sqrt(2) denominator cancels from Born probabilities.
    assert u*u+v*v == 2
    return F((u+(-1)**bit*v)**2, 4)


def check_bell_and_live():
    # Basis ordering is |00>, |01>, |10>, |11>. Use unnormalized integer
    # amplitudes, acting on the second half of |00>+|11>.
    bell = [pauli(j, (1, 0))+pauli(j, (0, 1)) for j in range(4)]
    for j, v in enumerate(bell):
        assert [sum(x*y for x, y in zip(v, w)) for w in bell] == [
            2*int(j == h) for h in range(4)]
        for mask in range(4):
            x = pauli(mask, v[:2])+pauli(mask, v[2:])
            ideal = bell[j ^ mask]
            assert x == ideal or x == tuple(-t for t in ideal)

    correlated = [labels(bits) for bits in product(range(2), repeat=5)]
    independent = list(product(range(4), repeat=3))
    assert len(set(correlated)) == 32
    for i, j in combinations(range(3), 2):
        for source in (correlated, independent):
            pairs = Counter((z[i], z[j]) for z in source)
            assert len(pairs) == 16 and set(pairs.values()) == {len(source)//16}
    for b in (0, 1):
        assert all(live_probe(z, b) == 1 for z in correlated)
        assert sum(live_probe(z, b) for z in independent)/64 == F(1, 2)
    print("Bell labels: 16 Pauli products, all three two-wire marginals uniform")
    print("Live three-wire transmission for each bit: correlated 1, independent 1/2")


def main():
    check_bell_and_live()
    check_nullity()
    check_small_schedules()
    for n in range(2, 8):
        exact_support_game(n)
    print("Direct adaptive support game: 27 exact optimum probabilities, n=2..7")
    check_long_dp()
    print("Finite checks only. The reduction from quantum schedules requires the proof.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled.")
    main()
