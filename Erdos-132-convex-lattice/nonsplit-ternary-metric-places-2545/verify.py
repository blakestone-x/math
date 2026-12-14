from collections import Counter
from itertools import combinations

board = tuple((i, j) for i in range(3) for j in range(3))
counts = Counter()
for omit in combinations(board, 2):
    pairs = list(combinations([p for p in board if p not in omit], 2))
    c = sum(x == u or y == v for (x, y), (u, v) in pairs)
    counts[c, len(pairs)-c] += 1
assert counts == {(10, 11): 18, (11, 10): 18}
print("Seven occupied cells:", sorted(counts.items()))

w = [0, 0, 1, 3, 6, 10, 13]
a = [0]
for n in range(1, 27):
    a.append(max(a[n-k] + w[k] for k in range(1, min(n, 6)+1)))
assert a == [0,0,1,3,6,10,13,13,14,16,20,23,26,26,27,30,33,36,39,39,40,43,46,49,52,52,53]

def partitions(n, lower=1):
    if not n:
        yield ()
    for k in range(lower, min(n, 6)+1):
        for tail in partitions(n-k, k):
            yield (k,) + tail

for n, expect in [(19, 39), (20, 40), (21, 43), (26, 53)]:
    records = [(sum(w[k] for k in p), p) for p in partitions(n)]
    maximum = max(u for u, _ in records)
    shapes = [p for u, p in records if u == maximum]
    assert maximum == a[n] == expect < 2*(n+1)
    print(n, "max", maximum, "shapes", shapes)
