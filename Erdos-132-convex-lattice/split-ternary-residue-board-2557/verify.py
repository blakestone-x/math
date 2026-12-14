"""Split ternary place: exhaustive nine-cell integer calculation, Python 3.10+."""
from itertools import product
from collections import Counter
from math import comb

I = range(3)
# Cell 3x+y represents (x,y). Group the six lines by the two slopes.
lines = tuple(tuple(tuple(3*x+(m*x+b) % 3 for x in I)
                    for b in I) for m in (1, 2))
axes = (tuple((i, i+3, i+6) for i in I) +
        tuple((3*i, 3*i+1, 3*i+2) for i in I))
other = tuple(tuple(tuple(j for j in next(L for L in fam if i in L) if j != i)
                    for i in range(9)) for fam in lines)


def boards(n):
    # All ordered arrays. No permutations or transpositions are factored out.
    rows = [tuple((i, j, r-i-j) for i in range(r+1) for j in range(r-i+1))
            for r in range(9)]
    for r, s in product(range(9), repeat=2):
        if not 0 <= n-r-s <= 8:
            continue
        for A, B, C in product(rows[r], rows[s], rows[n-r-s]):
            if all(A[i]+B[i]+C[i] <= 8 for i in I):
                yield A+B+C


def edge_counts(board, n):
    out = []
    for fam in lines:
        count = 0
        for i, j, k in fam:
            a, b, c = board[i], board[j], board[k]
            count += a*b+b*c+c*a
        out.append(count)
    return tuple(out) + (comb(n, 2)-sum(out),)


def analytical(board, labels, diam, counts, n):
    # Returns the first further obstruction, or "survivor".
    for c in (0, 1):
        if labels[c] != 2:
            continue
        t = 1-c
        k = labels[t]
        marked = set()
        for i, x in enumerate(board):
            if x < 3:
                continue
            a, b = sorted((board[j] for j in other[c][i]), reverse=True)
            u, v = sorted((board[j] for j in other[t][i]), reverse=True)
            if not a or not u:
                continue
            if a >= 3 or b >= 2:  # critical for c
                if x > k:
                    return "critical"
                if x == k == 3:
                    marked.add(i)
            if x >= k+1 and a >= 2:
                if x > k+1 or u+v > 2 or (k == 2 and u == 2):
                    return "bisector"
            if k == 3 and x >= 5 and u >= 4:
                return "parity"
        if labels[t] == 3 and diam == t:
            floor = 0
            for L in lines[t]:
                h = len(marked.intersection(L))
                W = sum(board[j] for j in L)
                floor += h*(W-3) - 3*comb(h, 2)
            if counts[t] < 2*(n+1) + floor:
                return "diameter"
    return "survivor"


def check(n):
    total = 0
    histogram = Counter()
    for board in boards(n):
        total += 1
        biggest = max(sum(board[i] for i in L) for L in axes)
        counts = edge_counts(board, n)
        independent = [sum(max(board[i] for i in L) for L in fam) for fam in lines]
        for a, b in product(range(2, 5), repeat=2):
            if a+b > 6:
                continue
            if any(independent[j] > (13 if k == 2 else 8)
                   for j, k in enumerate((a, b))):
                continue
            for d in range(3, 10-a-b):
                if d == 3 and biggest > 7:
                    continue
                labels = (a, b, d)
                for diam in I:  # 0 and 1 are the two roots, 2 is deep
                    if any(counts[j] < labels[j]*(n+1) - (n-1)*(j == diam)
                           for j in I):
                        continue
                    test = analytical(board, labels, diam, counts, n)
                    histogram[test] += 1
                    if test == "survivor":
                        raise AssertionError((n, board, labels, diam, counts))
    expected = {19: (149364, 167876, 34588, 1044, 288),
                20: (100953, 168099, 28329, 312, 2322)}
    assert (total, histogram["critical"], histogram["bisector"],
            histogram["parity"], histogram["diameter"]) == expected[n]
    print("order", n, "ordered arrays", total, "labeled cases", sum(histogram.values()))
    print("rejections", sorted(histogram.items()), "survivors", histogram["survivor"])


if __name__ == "__main__":
    check(19)
    check(20)
