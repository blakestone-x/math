"""Compare both tables and verify exact widths of the exceptional families.

Run with Python 3.10+ and the two text output files as arguments.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from math import factorial
from pathlib import Path
import sys

Z = (13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,
     30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21)

def standard(w):
    order = sorted(w)
    return tuple(order.index(x) for x in w)

def subpatterns(w, start=0):
    return {standard(v) for n in range(start, len(w)+1) for v in combinations(w, n)}

def peak(w, i):
    return w[:i] + (len(w),) + w[i:]

@cache
def occurs(d, j):
    """Direct subsequence embedding, independent of both factorial codings."""
    z = Z[j:] + Z[:j]
    k = len(d)
    bounds = []
    for i, x in enumerate(d):
        # x must lie between the nearest previously placed values on both
        # sides. Leave one distinct integer for each intervening rank.
        low = max((v for v in d[:i] if v < x), default=-1)
        high = min((v for v in d[:i] if v > x), default=k)
        bounds.append((d.index(low) if low >= 0 else k, x-low,
                       d.index(high) if high < k else k+1, high-x))
    used = [0]*k + [0, len(z)+1]
    def search(i, start):
        if i == k:
            return True
        a, l, b, r = bounds[i]
        lower, upper = used[a]+l, used[b]-r
        for h in range(start, len(z)-(k-i)+1):
            if lower <= z[h] <= upper:
                used[i] = z[h]
                if search(i+1, h+1):
                    return True
        return False
    return search(0, 0)

def candidates(alpha, beta, j, lo=7, hi=10):
    result = set()
    for p in subpatterns(alpha):
        for q in subpatterns(beta):
            n = len(p)+len(q)
            if n < lo or n > hi:
                continue  # both exhaustive tables verified universality to 7
            for left in combinations(range(n), len(p)):
                right = sorted(set(range(n))-set(left))
                w = tuple(left[x] for x in p) + tuple(right[x] for x in q)
                if not occurs(peak(w, len(p)), j):
                    result.add((w, len(p)))
    return sorted(result)

def width(P):
    idx = {peak(w, i):k for k, (w, i) in enumerate(P)}
    assert len(idx) == len(P)
    g = [sorted(idx[x] for x in subpatterns(w, 8) if x in idx) for w, _ in P]
    match = {}
    def augment(v, seen):
        if v in seen:
            return False
        seen.add(v)
        for y in g[v]:
            if y not in match or augment(match[y], seen):
                match[y] = v
                return True
        return False
    for v in range(len(P)):
        augment(v, set())
    nxt = {v:k for k, v in match.items()}
    assert len(nxt) == len(match)
    paths = []
    for i in range(len(P)):
        if i not in match:
            path = [i]
            while path[-1] in nxt:
                path.append(nxt[path[-1]])
            paths.append(path)
            # In each chain every two different members are incompatible.
            for v, w in combinations(path, 2):
                assert w in g[v]
    assert sorted(i for p in paths for i in p) == list(range(len(P)))
    # Alternating paths from unmatched left vertices give a matching
    # lower bound. Verify that this large a family really is compatible.
    left = set(range(len(P)))-set(nxt)
    right = set()
    todo = list(left)
    while todo:
        i = todo.pop()
        for v in g[i]:
            if v not in right:
                right.add(v)
                if match[v] not in left:
                    todo.append(match[v])
                    left.add(match[v])
    family = left-right
    assert len(family) == len(paths)
    assert not any(v in family for u in family for v in g[u])
    return len(paths), sorted(Counter(map(len, paths)).items())

cutoff = {7:4, 8:48, 9:243, 10:996}
def table(path):
    rows, exc, boundary = {}, {}, None
    for line in Path(path).read_text().splitlines():
        fields = line.split()
        if fields[0].isdigit():
            s, t, cases, high, over, total, sq = map(int, fields)
            assert cases == 33*factorial(s)*factorial(t)
            assert (s,t) not in rows
            rows[s,t] = cases, high, over, total, sq
        if fields[0] == "exception":
            a, b = fields[1:3]
            j, raw = map(int, fields[3:5])
            assert 0 <= j < 33 and (a,b,j) not in exc
            assert raw > cutoff[len(a)+len(b)]
            exc[a,b,j] = raw
        if fields[0] == "boundary":
            assert boundary is None
            boundary = fields[1:]
    assert boundary == ["20314", "523140", "21", "2089"]
    assert set(rows) == {(s,n-s) for n in range(7,11) for s in range(1,n)}
    for (s,t), (_, high, over, _, _) in rows.items():
        out = [raw for (a,b,j),raw in exc.items() if (len(a),len(b)) == (s,t)]
        assert len(out) == over
        assert (max(out) == high) if over else (high <= cutoff[s+t])
    return rows, exc

if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    main, audit = sys.argv[1:]
    assert Path(main).read_text().splitlines()[-1] == "PASS"
    rows, exc = table(main)
    assert (rows, exc) == table(audit)
    print(sum(r[0] for r in rows.values()), "cases at totals 7 to 10")
    print("alpha beta j raw width chain_lengths_and_counts")
    attained = {k:0 for k in cutoff}
    for (a,b,j), raw in sorted(exc.items()):
        P = candidates(tuple(map(int,a)), tuple(map(int,b)), j)
        assert len(P) == raw
        w, lengths = width(P)
        assert w <= 2**(len(a)+len(b))
        n = len(a)+len(b)
        attained[n] = max(attained[n], w)
        print(a,b,j,raw,w,lengths,flush=True)
    assert attained == {7:5, 8:48, 9:243, 10:996}
    print("Maximum sizes", attained)
    witness = candidates((2,0,3,1,4), (5,2,3,1,4,0), 21, 10, 10)
    # Every peak has length 11, too long to occur in any of these words.
    assert all(len(w) == 10 and len(peak(w,i)) == 11 for w,i in witness)
    assert len(witness) == 2089 > 2**11
    print("Boundary witness", len(witness), "at total 11")
    print("PASS")
