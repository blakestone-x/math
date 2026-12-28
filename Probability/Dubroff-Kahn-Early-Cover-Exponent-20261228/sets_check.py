"""Exact tests for the comparison of independent sets of visits.

Run Python 3.10+ with assertions. A draw is a probability law on bit masks.
All laws, conditioning operations and avoidance and coverage probabilities
use fractions. The exponential sufficient condition is checked by rounding
exp(h/(1-p_*)) up to 3^ceil(2h); the error tested uses a smaller rational factor.
"""
from fractions import Fraction as F
from itertools import combinations
from math import ceil, prod
from random import Random


def distribution(outputs):
    return {y: F(outputs.count(y), len(outputs)) for y in set(outputs)}


def either(law, bit, t):
    hit = sum(prob for y, prob in law.items() if bit & y)
    return {y: prob * (1-t + (0 if y & bit else t/(1-hit)))
            for y, prob in law.items()}


def cover_table(n, draws):
    """Inclusion-exclusion by a subset transform, independently of the DP."""
    vals = [prod(sum(prob for y, prob in law.items() if not (y & s))
                 for law in draws)*(-1)**s.bit_count() for s in range(1 << n)]
    for i in range(n):
        bit = 1 << i
        for s in range(1 << n):
            if s & bit:
                vals[s] += vals[s ^ bit]
    return vals


def reference(n, draws):
    """Direct dynamic program for the distribution of the union."""
    counts = {0: F(1)}
    for law in draws:
        nxt = {}
        for prev, p in counts.items():
            for y, prob in law.items():
                nxt[prev | y] = nxt.get(prev | y, 0) + p*prob
        counts = nxt
    return [sum(p for mask, p in counts.items() if mask & s == s)
            for s in range(1 << n)]


def example(n, seed):
    # Shared draws include both simultaneous and mutually exclusive hits.
    rng = Random(seed)
    draws = []
    for _ in range(7):
        masks = [rng.randrange(1, 1 << n) for _ in range(3)]
        draws.append(distribution([0]*9 + masks))
    # A private run of 72+ identical trials gives a small q. Compress
    # it AFTER computing the lemma parameters, preserving all union laws.
    runs = [72+rng.randrange(8) for _ in range(n)]
    bits = [1 << i for i in range(n)]
    pr = lambda law, bit: sum((p for y, p in law.items() if y & bit), F(0))
    a = max(sum(pr(law, bit) for law in draws) + F(k, 4)
            for bit, k in zip(bits, runs))
    h = max((sum(p for law in draws for y, p in law.items()
                 if y & v and y & w) for v, w in combinations(bits, 2)),
            default=F(0))
    d = max(y.bit_count() for law in draws for y in law)
    vacancy = [prod(1-pr(law, bit) for law in draws)*F(3, 4)**k
               for bit, k in zip(bits, runs)]
    q = max(vacancy)
    assert d*q*(1+a)*3**ceil(2*h) <= F(1, 1000)
    # exp(h/(1-p_*)) >= 1+h is used in the error test.
    small = d*q*(1+a)*(1+h)

    def mixed(bit, t):
        laws = [either(law, bit, t) for law in draws]
        for v, k in zip(bits, runs):
            miss = ((3+t)/4 if bit & v else F(3, 4))**k
            laws.append({0: miss, v: 1-miss})
        return laws

    laws = mixed(0, F(0))
    base = cover_table(n, laws)
    assert base == reference(n, laws) and min(base) > 0
    num = total = 0
    for bit, q_i in zip(bits, vacancy):
        assert base[bit] == 1-q_i
        for k in [1, 2, 3, 4]:
            t = F(k, 4)
            walks = mixed(bit, t)
            tilted = cover_table(n, walks)
            assert tilted == reference(n, walks)
            for s in range(1 << n):
                if s & bit:
                    continue
                ratio = tilted[s]/base[s]
                # 1+13x dominates exp(12x) for x <= 0.001.
                assert ratio <= 1+13*t*d*q*a
                total += 1
                if k == 4:
                    miss = 1-base[s | bit]/base[s]
                    assert miss == q_i*ratio
                    assert abs(miss/q_i-1) <= 14*small
                    num += 1
    return num, total


def main():
    assert __debug__
    nmiss = ninterp = 0
    for n in range(1, 8):
        for seed in range(8):
            m, t = example(n, 43*n+seed)
            nmiss += m
            ninterp += t
    print("Independent-set laws (shared and private draws):", 7*8)
    print("Exact ratios on subsets and rational interpolants:", ninterp)
    print("Conditional miss probabilities at full tilt:", nmiss)
    # Locked pair outside the sufficient regime. The union covers both
    # iff it hits one, so ignoring h would give the wrong leading exponent.
    trials = [{0: F(3, 4), 3: F(1, 4)}]*72
    f = cover_table(2, trials)
    assert 0 < f[3] == f[1] == f[2] == 1-F(3, 4)**72 < 1
    print("Locked pair outside the hypothesis: coverage equals one-site coverage")
    print("PASS exact finite diagnostics only")


if __name__ == "__main__":
    main()
