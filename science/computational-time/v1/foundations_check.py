"""Exact checks for the timestamp bounds. Requires Python 3.10+, standard library only."""
from fractions import Fraction
from math import ceil


def rooted_orders(n):
    """All posets in fixed topological numbering with least element 0.

    An integer mask in entry v gives all strict predecessors of v.
    """
    def extend(pred):
        v = len(pred)
        if v == n:
            yield pred
            return
        for mask in range(1, 1 << v, 2):
            if all(not (mask >> u & 1) or pred[u] & ~mask == 0 for u in range(v)):
                yield from extend(pred + [mask])
    yield from extend([0])


def covers(pred):
    for v, mask in enumerate(pred):
        maximal = mask
        for u in range(v):
            if mask >> u & 1:
                maximal &= ~pred[u]
        for u in range(v):
            if maximal >> u & 1:
                yield u, v


def feasible(n, edges, k):
    """Difference constraints, integer arithmetic after clearing denominators."""
    if k < 1 and edges:
        return False
    d = [0] * n
    p, q = k.numerator, k.denominator
    for _ in range(n):
        changed = False
        for u, v in edges:
            if d[v] > d[u] + p:
                d[v] = d[u] + p
                changed = True
            if d[u] > d[v] - q:
                d[u] = d[v] - q
                changed = True
        if not changed:
            return True
    return False


def limit(h, k):
    return h - max(2, ceil(Fraction(h, 1) / k)) + 1


def check_orders():
    ks = [Fraction(1), Fraction(6, 5), Fraction(3, 2), Fraction(2), Fraction(3)]
    count = hits = 0
    for n in range(2, 8):
        for pred in rooted_orders(n):
            count += 1
            edges = list(covers(pred))
            depths = [0] * n
            for u, v in edges:
                depths[v] = max(depths[v], depths[u] + 1)
            h = max(depths)
            jump = max(depths[v] - depths[u] for u, v in edges)
            for k in ks:
                if feasible(n, edges, k):
                    hits += 1
                    assert jump <= limit(max(2, h), k)
    print(f'{count} topologically numbered rooted orders, {hits} feasible order/K pairs')


def check_forks():
    count = 0
    for h in range(2, 41):
        for m in range(2, h + 1):
            # Two separate chains, sharing their root 0 and final vertex h.
            long = list(range(h + 1))
            short = [0] + list(range(h + 1, h + m)) + [h]
            edges = [(u, v) for path in (long, short) for u, v in zip(path, path[1:])]
            k = Fraction(h, m)
            assert feasible(h + m, edges, k)
            assert not feasible(h + m, edges, k - Fraction(1, 1000))
            # Identical chain pasts at equal prefix length are identified.
            classes = dict(enumerate(long))
            classes.update({vertex: i for i, vertex in enumerate(short[:-1])})
            quotient = [(classes[u], classes[v]) for u, v in edges]
            b = limit(h, k)
            assert feasible(h + 1, quotient, b)
            assert not feasible(h + 1, quotient, b - Fraction(1, 1000))
            count += 1
    print(f'{count} forks tested before and after identification of equal pasts')


if __name__ == '__main__':
    check_orders()
    check_forks()
