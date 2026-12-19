"""Exact finite tests of dilution.md with no external packages."""

from fractions import Fraction as Q
from itertools import permutations
from random import Random


def lower(f):
    levels = sorted(set(f))
    return {
        x: sum(((b - a) / (x - a) for a, b in zip(levels, levels[1:])
                if a < x), Q(0))
        for x in levels
    }


def check_dual(f, lo, flip=False):
    if flip:
        x = [1-v for v in f]
        assert lower(x) == {1-v: lo[v] for v in f}
    else:
        x = f
    reps = [x.index(v) for v in sorted(set(x))]
    n = len(f)
    for index, i in enumerate(reps[1:], start=1):
        p = list(range(n))
        p[i] = reps[0]
        for k in range(index):
            p[reps[k]] = reps[k+1]
        assert sorted(p) == list(range(n))
        bottom = -1 / (x[i]-x[reps[index-1]])
        prices = [-1/(x[i]-v) if v < x[i] else bottom for v in x]
        prices[i] = Q(0)
        if flip:
            prices = [-v for v in prices]
        reward = sum(prices[k] * (f[k]-f[p[k]]) for k in range(n))
        assert reward == lo[f[i]]
        maxgain = Q(0)
        for j in range(n):
            for k in range(j):
                gain = (prices[j]-prices[k]) * (f[j]-f[k])
                if gain > 0:
                    assert i in (j, k) and gain == 1
                maxgain = max(maxgain, gain)
        assert maxgain == 1
    return len(reps)-1


def check_levels(f):
    lo = lower(f)
    hi = {1-v: cost for v, cost in lower([1-x for x in f]).items()}
    duals = check_dual(f, lo) + check_dual(f, hi, flip=True)
    B = max(max(lo.values()), max(hi.values()))
    assert B <= len(lo)-1
    if len(lo) >= 3:
        assert B < len(lo)-1
    return lo, hi, B, duals


def check_flow(f, p, lo, hi):
    n = len(p)
    levels = sorted(set(f))
    cost = [Q(0)] * n
    net = [Q(0)] * n
    for a, b in zip(levels, levels[1:]):
        sources = [i for i in range(n) if f[p[i]] <= a and b <= f[i]]
        sinks = [i for i in range(n) if f[i] <= a and b <= f[p[i]]]
        assert len(sources) == len(sinks)
        for i, j in zip(sources, sinks):
            assert f[i] > f[j]
            w = (b-a) / (f[i]-f[j])
            cost[i] += w
            cost[j] += w
            net[i] += w * (f[i]-f[j])
            net[j] -= w * (f[i]-f[j])
    assert net == [f[i] - f[p[i]] for i in range(n)]
    for i in range(n):
        if net[i] > 0:
            assert cost[i] <= lo[f[i]]
        elif net[i] < 0:
            assert cost[i] <= hi[f[i]]
        else:
            assert cost[i] == 0
    return max(cost)


def main():
    count = duals = groups = 0
    for n in range(2, 7):
        # Every ordered composition of n into contiguous equal-state blocks.
        for code in range(1 << (n-1)):
            level = [1]
            for i in range(n-1):
                level.append(level[-1]+(i+1)*((code >> i) & 1))
            f = [Q(x, level[-1]+1) for x in level]
            lo, hi, B, cases = check_levels(f)
            duals += cases
            groups += 1
            worst = Q(0)
            for p in permutations(range(n)):
                worst = max(worst, check_flow(f, p, lo, hi))
                count += 1
            assert worst == B
    print("Ordered tie patterns", groups, "all permutations, n=2..6", count)
    seed = 20261219
    rng = Random(seed)
    random_count = 2500
    for _ in range(random_count):
        n = rng.randrange(2, 17)
        r = rng.randrange(1, n+1)
        pool = [Q(rng.randrange(1, 10000), 10000) for _ in range(r)]
        f = rng.choices(pool, k=n)
        lo, hi, B, cases = check_levels(f)
        duals += cases
        assert check_flow(f, rng.sample(range(n), n), lo, hi) <= B
    print("Random repeated levels, n=2..16", random_count, "seed", seed)
    tests = 0
    for r in range(2, 16):
        for k in [1, 2, 3, 6, 12]:
            t = Q(1, 10**k)
            d = [Q(0)] + [t**i for i in reversed(range(1, r))]
            f = [Q(1, 2)-u for u in d]
            lo, hi, B, cases = check_levels(f)
            duals += cases
            p = [r-1] + list(range(r-1))
            cost = Q(1) + (r-2)*(1-t)
            assert check_flow(f, p, lo, hi) == cost
            reward = sum((d[i]-d[i-1])/d[i] for i in range(1, r))
            assert reward == cost
            # The thermal witness uses exp(t) <= 1/(1-t).
            bound = 1 / ((1-t) * reward)
            assert Q(1, r-1) <= bound <= Q(1, r-1) * (1+3*t)
            tests += 1
    print("Geometric costs and thermal upper estimates, r=2..15", tests)
    print("Exact flow cases", count+random_count+tests)
    print("Exact dual witnesses including all swap gains", duals)


if __name__ == "__main__":
    main()
