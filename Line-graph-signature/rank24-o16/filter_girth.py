from collections import Counter, deque
import sys

hist = Counter()
rows = set()
for line in sys.stdin:
    fields = line.split()
    if fields[:1] != ["SEED"] or fields[2] == "4":
        continue
    _, raw_id, tag, *links = fields
    assert tag == "5" and raw_id not in rows
    rows.add(raw_id)
    edges = [tuple(map(int, e.split("-"))) for e in links]
    assert len(edges) == len(set(edges)) == 24
    adj = [[] for _ in range(16)]
    for x, y in edges:
        assert 0 <= x < y < 16
        adj[x].append(y)
        adj[y].append(x)
    assert all(len(v) == 3 for v in adj)
    girth = 99
    for x, y in edges:
        removed = {(x, y), (y, x)}
        distance = {x: 0}
        queue = deque([x])
        while queue and y not in distance:
            v = queue.popleft()
            for w in adj[v]:
                if (v, w) not in removed and w not in distance:
                    distance[w] = distance[v] + 1
                    queue.append(w)
        if y in distance:
            girth = min(girth, 1 + distance[y])
    hist[girth] += 1
    if girth >= 6:
        print(" ".join(["SEED", raw_id, str(girth), *links]))
assert hist == {5: 48, 6: 1}
print("Exact girths: 48 seeds at five; one at six", file=sys.stderr)
