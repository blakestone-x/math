"""Exhaustive short-path checks and rational bounds for quantum.md. Standard library."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations


def subsets(mask):
    s = mask
    while s:
        yield s
        s = (s - 1) & mask
    yield 0


def instance(r, shifts):
    offset = max(shifts)
    n = 1 + r + offset
    windows = [((1 << r) - 1) << (offset - D) for D in (0,) + shifts]

    def event(faults):
        # W_0 starts at wire offset. Do not use the closed formula here.
        loc = [i for i in range(r) if faults & (1 << (offset+i))]
        if len(loc) < 2:
            return False
        j, k = loc[:2]
        for D in shifts:
            if any(faults & (1 << i) for i in range(offset-D, offset)):
                continue
            if k < r-D and k-j <= D:
                return True
        return False
    return n, windows, event


def score_check(r, shifts, g):
    n, windows, event = instance(r, shifts)
    all_sites = (1 << n)-1
    wins = [int(event(f)) for f in range(1 << (n-1))]
    payoff = [g * int((f & windows[0]) == 0)
              + sum((f & w) == 0 for w in windows[1:]) + wins[f]
              for f in range(1 << (n-1))]
    # The ideal probabilities are checked independently by complete enumeration.
    for H in (Q(1, g), Q(2, 3), Q(197, 211)):
        exact = sum(H**(n-1-f.bit_count()) * (1-H)**f.bit_count()
                    for f in range(1 << (n-1)) if wins[f])
        formula = sum(H**(D+prev) - H**(2*D)
                      for D, prev in zip(shifts, (0,) + shifts[:-1]))
        formula -= shifts[-1] * (1-H) * H**(r-1)
        assert exact == formula
    # Value times g to the number of unresolved wires. All action choices are
    # tested, including any batch selected adaptively from the full history.
    @lru_cache(None)
    def value(called, faults, left):
        if called == all_sites:
            return payoff[faults]
        best = -1
        todo = all_sites ^ called
        candidates = (todo,) if left == 1 else subsets(todo)
        for batch in candidates:
            if not batch:
                continue
            after = called | batch
            free = called & (batch >> 1)
            cut = batch & (after >> 1)
            outcomes = [(f, (g-1)**f.bit_count()) for f in subsets(cut)]
            for free_faults in subsets(free):
                v = sum(weight * value(after, faults | free_faults | f, left-1)
                        for f, weight in outcomes) * g**free.bit_count()
                best = max(best, v)
        return best

    actual = Q(value(0, 0, r), g**(n-1))
    cap = Q(g+len(shifts), g)
    assert actual <= cap, (actual, cap, r, shifts, g)
    states = value.cache_info().currsize
    value.cache_clear()
    return states, actual == cap


def log_bounds(x):
    # log x = twice the atanh series at (x-1)/(x+1), x >= 1
    z = (x-1)/(x+1)
    assert 0 <= z < 1
    n = 96
    lo = 2*sum(z**(2*k+1)/(2*k+1) for k in range(n))
    return lo, lo + 2*z**(2*n+1)/((2*n+1)*(1-z*z))


def asymptotic_check():
    a = Q(1, 4)
    y = [Q(1), Q(793, 1000), Q(586, 1000)]
    total = sum((u-v)*v for u, v in zip(y, y[1:]))
    t_lo, t_hi = log_bounds(1/y[-1])
    def lower(t):
        return (1+2*a-t*a)/(a*(1+2*a-total))
    lo = log_bounds(lower(t_hi))[0] / (1-a)
    hi = log_bounds(lower(t_lo))[1] / (1-a)
    assert Q(20054616, 10**7) < lo <= hi < Q(20054617, 10**7)
    print('Qubit bound constant strictly between 2.0054616 and 2.0054617 (rational series).')


def main():
    tests = states = tight = 0
    for r in range(2, 7):
        for m in range(1, r//2 + 1):
            for shifts in combinations(range(1, r//2+1), m):
                if r+1+max(shifts) > 9:
                    continue
                for g in (4, 9):
                    count, win = score_check(r, shifts, g)
                    tests += 1
                    states += count
                    tight += int(win)
    print('Adaptive finite scores:', tests, 'cases,', states, 'states,', tight, 'tight.')
    print('Exact product probabilities:', 3*tests, 'instances.')
    asymptotic_check()


if __name__ == '__main__':
    main()
