"""Independent path-state checks of the facet minima, Python 3.9+."""
from functools import lru_cache
from math import comb, prod


@lru_cache(None)
def states(length):
    """Return (terminal difference, number of slack edges) -> assignments."""
    table = {(0, 0): 1}
    for _ in range(length):
        after = {}
        for (r, slack), count in table.items():
            for step in (-1, 0, 1):
                key = r + step, slack + (step == 0)
                if key[1] <= 1:
                    after[key] = after.get(key, 0) + count
        table = after
    return table


@lru_cache(None)
def count(paths):
    # Match terminal differences and subtract configurations in which
    # every path contains a slack edge.
    total = 0
    for r in range(-paths[0], paths[0] + 1):
        all_paths = disconnected = 1
        for length in paths:
            row = states(length)
            slack = row.get((r, 1), 0)
            all_paths *= slack + row.get((r, 0), 0)
            disconnected *= slack
        total += all_paths - disconnected
    return total


def partitions(budget, d, low=1):
    """All allowed path multisets with sum at most budget."""
    if not d:
        yield ()
        return
    for k in range(low, budget // d + 1):
        for tail in partitions(budget-k, d-1, max(k, 2)):
            yield (k,) + tail


def balanced(m, d, parity):
    size = m - (m - d*parity) % 2
    small, remainder = divmod((size - d*parity) // 2, d)
    k = 2 * small + parity
    return (k,) * (d - remainder) + (k+2,) * remainder


def prediction(m, paths):
    b = paths[0]
    return 2**(m-sum(paths)) * sum(
        prod(comb(k, j+(k-b)//2) for k in paths) for j in range(b+1))


def minima(data):
    best = min(data.values())
    return best, {key for key, value in data.items() if value == best}


def main():
    tested = cases = 0
    for d in range(3, 9):
        for m in range(2*d, 37):
            options = {balanced(m, d, 0)}
            if m >= 3*d-2:
                options.add(balanced(m, d, 1))
            target = minima({p: prediction(m, p) for p in options})
            observed = {p: count(p) * 2**(m-sum(p)) for p in partitions(m, d)}
            tested += len(observed)
            cases += 1
            assert minima(observed) == target, (m, d, minima(observed), target)
            if d == 3:
                assert target[1] == {balanced(m, 3, m % 2)}
                for a in range(3, m//2 + 1):
                    for b in range(a, m-a+1):
                        cycles = prod(sum(states(k).get((0, s), 0) for s in (0, 1))
                                      for k in (a, b))
                        assert cycles * 2**(m-a-b) > target[0]
    print(f'{tested} path multisets with bridge budgets in {cases} parameter pairs passed')


if __name__ == '__main__':
    main()
