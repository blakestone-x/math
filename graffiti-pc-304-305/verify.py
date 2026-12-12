"""WoW II 304 and 305 on connected labeled graphs of orders 3 through 6."""
from itertools import combinations

for n in range(3, 7):
    edges = list(combinations(range(n), 2))
    full = (1 << n) - 1
    connected = complete = cycles5 = 0
    for mask in range(1 << len(edges)):
        adj = [0] * n
        for i, (u, v) in enumerate(edges):
            if mask >> i & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        reached = 1
        while True:
            old = reached
            for v in range(n):
                if reached >> v & 1:
                    reached |= adj[v]
            if old == reached:
                break
        if reached != full:
            continue
        connected += 1
        comp = [full ^ a ^ (1 << v) for v, a in enumerate(adj)]
        m = max(((comp[u] | comp[v]).bit_count() for u, v in edges
                 if comp[u] >> v & 1), default=0)
        alpha = [0] * (1 << n)
        t = n
        for s in range(1, 1 << n):
            if all(s & a for a in adj):
                t = min(t, s.bit_count())
            bit = s & -s
            rest = s ^ bit
            alpha[s] = max(alpha[rest], 1 + alpha[rest & ~comp[bit.bit_length()-1]])
        local = [alpha[a] for a in comp]
        f = local.count(max(local))
        if not m:
            complete += 1
            assert t == 2 and f == n and (2*t > f) == (n == 3)
            continue
        assert 2*t <= m+f and t <= (2*m+2)//3
        assert (t > (2*m)//3) == (m == 2 or (n == 5 and all(a.bit_count() == 2 for a in adj)))
        if t >= 3 and m < n and m < 2*t-1:
            assert (n, t, m, f) == (5, 3, 4, 5)
            assert all(a.bit_count() == 2 for a in adj)
            cycles5 += 1
    assert complete == 1 and cycles5 == (12 if n == 5 else 0)
    assert connected == {3: 4, 4: 38, 5: 728, 6: 26704}[n]
    print(n, "vertices:", connected, "connected,", complete, "complete,", cycles5, "exceptional cycles")
