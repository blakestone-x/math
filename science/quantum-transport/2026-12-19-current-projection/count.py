"""Enumerate the connected alternating comparisons and affine supports."""
from collections import Counter
from itertools import combinations

edges = list(combinations(range(4), 2))
patterns = [()] + [(e,) for e in edges] + [
    (a,b) for a,b in combinations(edges,2) if not set(a).intersection(b)]
assert len(patterns) == 10
seen, counts = set(), Counter()
for a,b in combinations(patterns,2):
    d = {e:int(e in a)-int(e in b) for e in edges if (e in a) != (e in b)}
    verts = sorted({i for e in d for i in e})
    reached = {verts[0]}
    for _ in verts:
        for i,j in d:
            if i in reached or j in reached:
                reached.update((i,j))
    if reached != set(verts):
        continue
    key = tuple((e,s*next(iter(d.values()))) for e,s in d.items())
    if key in seen:
        continue
    seen.add(key)
    support = 0
    for mask in range(16):
        side = {i for i in range(4) if mask >> i & 1}
        if side-set(verts):
            continue
        cut, coeff = 0, [0]*4
        for (i,j),s in d.items():
            t = int(i in side)-int(j in side)
            cut += abs(t)*s
            coeff[i] -= t*s
            coeff[j] += t*s
        support += int(bool(cut or any(coeff)))
    counts[len(d),support] += 1
assert counts == {(1,2):6, (2,6):12, (3,14):12, (4,12):3}
total = sum((2*k-2)*n for (length,k),n in counts.items())
assert total == 510
print(len(patterns), "patterns,", len(seen), "comparisons,", total, "switch bound")
