"""Supplementary exact checks. No data files or dependencies."""
from itertools import combinations, combinations_with_replacement


def test_telescope():
    # Every binary inclusion-monotone array on 6 vertices.
    n = 5
    pairs = list(combinations(range(n+1), 2))
    sources = list(combinations(range(n), 2))
    arrays = []
    for mask in range(1 << len(pairs)):
        e = dict(zip(pairs, ((mask >> k) & 1 for k in range(len(pairs)))))
        if all(e[i,j+1] >= max(e[i,j], e[i+1,j+1]) for i,j in sources):
            arrays.append(e)
    count = 0
    for left, right in combinations_with_replacement(arrays, 2):
        e = {key:left[key]+right[key] for key in pairs}
        change = sum(e[i,j] != e[i+1,j+1] for i,j in sources)
        var = sum(abs(e[i,j]-e[i+1,j+1]) for i,j in sources)
        dh = sum(e[i,j+1]-e[i,j] for i,j in sources)
        dv = sum(e[i,j+1]-e[i+1,j+1] for i,j in sources)
        assert dh == sum(e[i,n]-e[i,i+1] for i in range(n-1))
        assert dv == sum(e[0,k]-e[k-1,k] for k in range(2,n+1))
        assert change <= var <= dh+dv <= 2*(n-1)*2
        count += 1
    print("binary arrays", len(arrays), "paired telescopes", count)


def test_offsets():
    # Check the index arithmetic, including missing rank slots.
    count = 0
    B = 7
    for s in (1, 2):
        for dr in combinations(range(1, B+s+1), B):
            lookup = {r:j for j,r in enumerate(dr,1)}
            for rr in combinations(range(1, B+1), 4):
                h = rr[0]-1
                sigma = rr[-1]-4-h
                for jumps in combinations_with_replacement(range(s+1), 3):
                    g = (0, 1+jumps[0], 2+jumps[1], 3+jumps[2])
                    matches = []
                    for i,r in enumerate(rr,1):
                        assert h+i <= r <= h+i+sigma
                        assert i-1 <= g[i-1] <= i-1+s
                        if r in lookup:
                            j = lookup[r]
                            assert r-s <= j <= r
                            matches.append(j-g[i-1])
                    assert len(matches) >= 4-s
                    assert all(h+1-2*s <= d <= h+1+sigma for d in matches)
                    count += 1
    print("offset lists", count)


def test_thresholds():
    rows = 0
    margins = [10**6]*4
    for S in range(2, 301):
        B = 15*S+6
        K = 45*S*S
        M = 2*K-S
        assert (M+1)//2 >= B-S
        assert (B-S)//2 == 7*S+3
        for s in range(1,S):
            N = K-2-s
            assert N >= 45*S*S-S-1 >= B*(3*s+1)+3*s
            assert N-1 >= 28*s
            assert 4*(N-1) <= 5*(N-1-4*s)
            assert 3*(N-1-9*s) >= 2*(N-1)
            for k,(t,sigma) in enumerate(((B-s,s), (B-s-1,s+1),
                                         (B-s-4,s+4), (7*S+3,S))):
                assert t+sigma <= B
                margin = t-s-2*(2*s+sigma+1)
                assert margin > 0
                margins[k] = min(margins[k],margin)
            rows += 1
    print("slack rows", rows, "minimum tested margins", margins)


if __name__ == "__main__":
    test_telescope()
    test_offsets()
    test_thresholds()
