"""Independent diagnostics for the decimal density manuscript, Python 3.10+."""
from collections import deque
from fractions import Fraction as Q
from itertools import combinations

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def cursors(limit):
    # Each request can resume immediately above its own last successful value.
    # Every skipped number was ineligible or already used and remains so.
    terms, used, cursors = [1, 2], {1, 2}, {}
    while len(terms) < limit:
        word = str(10*(terms[-2] % 10) + int(str(terms[-1])[0]))
        x = cursors.get(word, 0)+1
        while x in used or word not in str(x):
            x += 1
        terms.append(x)
        used.add(x)
        cursors[word] = x
    return terms


def finite():
    a = cursors(999999)
    fixed = [i for i, v in enumerate(a, 1) if i == v]
    assert fixed[:11] == [1,2,10,11,2863,3164,3545,3947,6835,6947,7052]
    assert fixed[11] > 7052 and len(fixed) == 19
    print("Fixed points through 999999", fixed)
    print("Last term and maximum", a[-1], max(a))


def threshold():
    # Ten counters by ending digit. Forbid 99 or 89 across the boundary.
    loops, distinct = [1]*10, [1]*10
    f0 = g0 = 1
    f = g = 10
    for k in range(2001):
        for vector, before in ((loops, 9), (distinct, 8)):
            previous, total = vector[before], sum(vector)
            vector[:] = [total]*10
            vector[9] -= previous
        f0, f = f, 9*(f+f0)
        g0, g = g, 10*g-g0
        assert sum(loops) == f and sum(distinct) == g
        if k >= 4:
            m = 9*sum(loops)+72*sum(distinct)+9*9**(k+2)
            passes = (25*m+24)*1000 < 10**k
            assert passes == (k >= 1928)
    print("Digit transition counts through word length 2003, threshold k=1928")


def relaxed(maxhead):
    # Remaining old values are represented by their last two digits.
    # All are prefixed by at least two 9s. Endings 1..7 behave identically
    # in the older position because no eligible pair begins with 1..7.
    def ending(n):
        return n % 10 if n % 10 in (0, 8, 9) else 1

    remaining = set(range(89, 100))
    mandatory = {90, 98, 99}
    optional = sorted(remaining-mandatory)
    older = (0, 1, 8, 9)
    # The current term is known to be ...88. The previous term may end
    # in any digit. For later new terms, commit to a final digit immediately.
    seen = {(tuple(sorted(mandatory | set(choice))), u, 9, 8)
            for size in range(len(optional)+1)
            for choice in combinations(optional, size) for u in older}
    queue = deque(seen)
    success = False
    while queue:
        available, old_end, head, end = queue.popleft()
        heads = range(1, maxhead+1) if head == 0 else (head,)
        for h in heads:
            word = str(10*old_end+h)
            selected = next((n for n in available if word in "99"+str(n)), None)
            if selected == 99:
                success = True
                continue
            if selected is None:
                successors = [(available, end, 0, r) for r in older]
            else:
                rest = tuple(n for n in available if n != selected)
                successors = [(rest, end, 9, ending(selected))]
            for state in successors:
                if state not in seen:
                    seen.add(state)
                    queue.append(state)
    print("Other heads through", maxhead, "states", len(seen), "99 reached", success)
    assert success == (maxhead == 8)


def ratios():
    for e in (0, 1):
        high = Q(1+e, 9)
        low = high/(9-e)
        assert high == (high+1+e)/10
        assert high-low == [Q(8,81), Q(7,36)][e]
    # Solve the equality of the two neighboring peaks.
    z = Q(12, 99)
    assert 10*z-1 == (z+2)/10
    assert (10*z-1)-z/8 == Q(13,66)
    assert min(z/8, (10*z-1)/9) == Q(1,66)
    print("Constant and alternating ideal profiles passed")


if __name__ == "__main__":
    finite()
    threshold()
    relaxed(7)
    relaxed(8)
    ratios()
