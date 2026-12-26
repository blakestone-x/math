"""Exact adversarial tests of the Matérn specialization and the smallest-width rule."""

import itertools
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache


def greedy(N, k):
    """Try each still-legal start uniformly. Count paths by outcome and last car."""

    @lru_cache(None)
    def visit(S):
        starts = [i for i in range(N - k + 1) if all(abs(i - x) >= k for x in S)]
        out = Counter()
        for a in starts:
            T = tuple(sorted(S + (a,)))
            later = visit(T)
            if not later:
                out[(T, a)] += F(1, len(starts))
            else:
                for event, p in later.items():
                    out[event] += p / len(starts)
        return out

    return visit(())


def weights(S, N, k):
    P = (-k,) + S + (N,)
    return {x: P[i + 1] - P[i - 1] - 2 * k + 1 for i, x in enumerate(P[1:-1], 1)}


def integral(S, N, k):
    """Integrate posterior over all chronological cones using spacings."""
    w = weights(S, N, k)
    edges = [(x, y, 2 * k - 1 - y + x) for x, y in zip(S, S[1:])]
    ans = Counter()
    for order in itertools.permutations(S):
        pending = set(S)
        p = F(1)
        for x in order:
            # Remaining time multiplier in the shadow exponent.
            rate = sum(w[y] for y in pending) + sum(
                s for a, b, s in edges if a in pending and b in pending
            )
            p /= rate
            pending.remove(x)
        ans[order[-1]] += p
    return ans


def run():
    models = layouts = 0
    strict = None
    tie = None
    for N in range(2, 23):
        for k in range(2, min(7, N) + 1):
            if N // k > 7:
                continue
            models += 1
            law = greedy(N, k)
            assert sum(law.values()) == 1
            by = defaultdict(Counter)
            for (S, x), p in law.items():
                by[S][x] = p
            for S, p in by.items():
                layouts += 1
                assert p == integral(S, N, k)
                w = weights(S, N, k)
                small = [x for x in S if w[x] == min(w.values())]
                if p[small[0]] < max(p.values()) and tie is None:
                    tie = (N, k, S, w, dict(p))
                if max(p[x] for x in small) < max(p.values()) and strict is None:
                    strict = (N, k, S, w, dict(p))
    print("models", models, "layouts", layouts, "all joint probabilities agree")
    print("smallest then leftmost suboptimal", tie)
    print("all minimizers suboptimal", strict)


if __name__ == "__main__":
    run()


# Strict continuum counterexample. All slacks are positive, so continuity
# gives an open event. Rows are also exact lattice examples at k=100.
def three(g, unit):
    w = [g[i] + g[i + 1] + unit for i in range(3)]
    shared = [100 - unit - g[i] for i in (1, 2)]
    probs = [F(0)] * 3
    for order in itertools.permutations(range(3)):
        pending = set(range(3))
        p = F(1)
        for i in order:
            p /= sum(w[x] for x in pending) + sum(
                shared[j] for j in (0, 1) if {j, j + 1} <= pending
            )
            pending.remove(i)
        probs[order[-1]] += p
    return w, [p / sum(probs) for p in probs]


if __name__ == "__main__":
    for unit in (0, 1):
        for inner in (4, 10, 15, 20, 25, 30, 35, 40):
            g = [50, inner, inner, inner + 1]
            w, prob = three(g, unit)
            if prob[2] > prob[1]:
                print(
                    "mesh",
                    unit,
                    "gaps",
                    g,
                    "widths",
                    w,
                    "conditional probabilities",
                    prob,
                )
                if unit:
                    S = (50, 150 + inner, 250 + 2 * inner)
                    posterior = integral(S, 350 + 3 * inner + 1, 100)
                    assert prob == [posterior[i] / sum(posterior.values()) for i in S]
                break
        else:
            raise AssertionError("no counterexample")
