"""Exhaustive finite checks for the exact holdout formula and repairs."""
from itertools import product, combinations_with_replacement
from collections import Counter


def record_property(sets):
    seen = set()
    for a in sets:
        if a - seen and not seen <= a:
            return False
        seen |= a
    return True


def explicit(sets, sample, k):
    failed = set()
    for i, point in enumerate(sample):
        train = sample[:i]+sample[i+1:]
        chosen = next(a for a in sets if sum(z in a for z in train) >= k)
        if point not in chosen:
            failed.add(i)
    return failed


def identity(sets, sample, k):
    failed = set()
    for a in sets:
        bad = {i for i,z in enumerate(sample) if z not in a}
        count = len(sample)-len(bad)
        if count >= k:
            failed |= bad
        if count > k:
            return failed
    raise ValueError("No terminal step")


def families():
    space = set(range(3))
    enum = [{j for j in space if x & (1 << j)} for x in range(8)]
    total = 0
    verdicts = Counter()
    for prefix in product(enum, repeat=3):
        sets = prefix + (space,)
        maximum_violation = 0
        for n in (2,3,4,5):
            for sample in combinations_with_replacement(sorted(space),n):
                for k in range(1,n):
                    bad = explicit(sets,sample,k)
                    assert bad == identity(sets,sample,k)
                    maximum_violation = max(maximum_violation,len(bad)-(n-k))
                    total += 1
        assert (maximum_violation==0) == record_property(sets)
        verdicts[record_property(sets)] += 1
    print("Family verdicts", dict(verdicts), "exact holdout cases", total)


def chain(s):
    i = j = s.index(max(s))
    yield i,j
    while i or j+1 < len(s):
        if j+1 == len(s) or (i and s[i-1] >= s[j+1]):
            i -= 1
        else:
            j += 1
        yield i,j


def radial():
    count = 0
    for n in range(1,10):
        for m in range(n):
            for masses in combinations_with_replacement(range(4),max(m,n-m-1)):
                row = [4 if i==m else masses[-abs(i-m)] for i in range(n)]
                prev = set()
                for width,(i,j) in enumerate(chain(row)):
                    assert i <= m <= j and j-i == width
                    assert prev < set(range(i,j+1))
                    prev = set(range(i,j+1))
                    assert sum(row[i:j+1]) == max(sum(row[t:t+width+1])
                                                 for t in range(n-width))
                    count += 1
    print("Nested radial prefixes with optimal mass",count)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use assertions")
    families()
    radial()
