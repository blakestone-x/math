"""Independent polygon-offset diagnostic; all length comparisons are analytic."""
from itertools import combinations
from collections import Counter


def compositions(H):
    if H == 0:
        yield ()
    else:
        for gap in range(3, H + 1):
            for tail in compositions(H - gap):
                yield (gap - 1,) + tail


def check(H, runs):
    m = H // 2
    h = len(runs)
    M = sum(max(0, v-3) for v in runs)
    outer = set(range(H))
    nxt = 0
    for v in runs:
        outer.remove(nxt)
        nxt = (nxt + m*(v+1)) % H
    assert nxt == 0
    offset = lambda j, k: min((j-k) % H, (k-j) % H)
    chords = Counter(offset(j,k) for j,k in combinations(outer,2))
    cross = Counter(offset(j,k) for j in outer for k in range(H))
    eligible = [k for k in range(H)
                if sum(offset(j,k) == m for j in outer) == 2]
    assert chords[m] == len(eligible) == H - 2*h
    # Check all path orders by exploring the actual diameter edges
    seen, sizes = set(), []
    for i in outer:
        if i in seen:
            continue
        stack = [i]
        comp = set()
        while stack:
            j = stack.pop()
            if j not in comp:
                comp.add(j)
                stack.extend(k for k in outer if offset(j,k) == m)
        seen |= comp
        sizes.append(len(comp))
    assert sorted(sizes) == sorted(runs)
    for t in range(1, len(eligible)+1):
        n = 2*H-h+t
        a = chords[m-1]+cross[m]
        b = cross[m-1]+2*t
        assert a == n+M-(t-h) and b == n+(t-h)
        assert a+b == 2*n+M
        assert (min(a,b)>n) == (h<t<h+M)
        if t == h:
            assert a == n+M and b == n
        if t == h+M//2:
            assert min(a,b) == n+M//2
        if h == 4 and sorted(runs) == [2,2,2,5] and t == 5:
            assert (n,chords[m],a,b) == (31,7,32,32)
    assert len(eligible) >= h + M
    return len(eligible)


if __name__ == '__main__':
    lists = cases = 0
    for order in range(13, 26, 2):
        for runs in compositions(order):
            if len(runs) >= 4:
                lists += 1
                cases += check(order, runs)
    print("PASS: ordered path lists", lists, "list/t combinations", cases)
