"""Exact degree-cap comparisons for all connected labeled graphs up to 5 sites.

Python 3.10+. Transition counts are integers with denominators scale^t.
We include some regular and subdivided graphs of greater order. This
does not check asymptotic sharpness, existence of expanders or uniformity.
"""
from collections import Counter, deque
from functools import lru_cache
from math import lcm

from trace_check import graphs


@lru_cache(maxsize=None)
def tree(d, scale, length):
    """Sampled distance from a root and first hitting from each distance."""
    level = [1] + [0]*(length+1)
    cumulative, hits = [1], [[1]+[0]*(length+1)]
    towards = scale//d
    away = scale-towards
    for r in range(1, length+1):
        nxt = [0]*len(level)
        nxt[1] += level[0]*scale
        for j in range(1, length+1):
            nxt[j-1] += level[j]*towards
            nxt[j+1] += level[j]*away
        cumulative.append(cumulative[-1]*scale+nxt[0])
        last = hits[-1]
        hits.append([scale**r]+
                    [last[j-1]*towards+last[j+1]*away for j in range(1, length+1)]+[0])
        level = nxt
    return cumulative, hits


def distances(adj, root):
    dist = {root: 0}
    q = deque([root])
    while q:
        x = q.popleft()
        for y in adj[x]:
            if y not in dist:
                dist[y] = dist[x]+1
                q.append(y)
    return dist


def compare(adj, counters, length=12):
    v = range(len(adj))
    deg = list(map(len, adj))
    d = max(3, *deg)
    scale = lcm(d, *deg)
    moves = [scale//k for k in deg]
    tree_green, h = tree(d, scale, length)
    green = [[[int(i == j) for j in v] for i in v]]
    hits = [green[0]]
    step = green[0]
    for t in range(1, length+1):
        step = [[moves[i]*sum(step[x][j] for x in adj[i]) for j in v] for i in v]
        green.append([[scale*green[-1][i][j]+step[i][j] for j in v] for i in v])
        hits.append([[scale**t if i == j else
                      moves[i]*sum(hits[-1][x][j] for x in adj[i]) for j in v] for i in v])
        for i in v:
            assert sum(step[i]) == scale**t
            assert green[t][i][i] >= tree_green[t]
            counters["root return sums"] += 1
            if t % 2 == 0:
                for j in v:
                    if i >= j or deg[i] != deg[j]:
                        continue
                    # G_i + G_j - 2 G_ij >= 1 for an even truncation.
                    assert green[t][i][i]+green[t][j][j] >= scale**t+2*green[t][i][j]
                    # First hit / returns comparison at half the horizon.
                    assert green[t][i][j] >= hits[t//2][i][j] * green[t//2][j][j]
                    counters["equal-degree pairs"] += 1
    for i in v:
        dist = distances(adj, i)
        for j in v:
            r = dist[j]
            if not 1 <= r <= length-2:
                continue
            assert hits[length][j][i] >= h[length][r]
            if deg[j] < d:
                # Improvement in root Green sum from a deficient vertex
                # at distance r through a prescribed shortest path.
                improvement = green[length][i][i]-tree_green[length]
                g = h[length-r-1]
                assert improvement*(d**r)*d*(d-1) >= (g[r-1]-g[r+1])*scale**(r+1)
                counters["geodesic improvements"] += 1
        for ell in [1, 3, 5, 7]:
            s = 4
            # (ell+1) pi_i / G_i(ell) <= H_stat(ell)
            # <= (ell+s+1) pi_i / G_i(s).
            mass = sum(deg[j]*hits[ell][j][i] for j in v)
            assert mass*green[ell][i][i] >= (ell+1)*deg[i]*scale**(2*ell)
            assert mass*green[s][i][i] <= (ell+s+1)*deg[i]*scale**(ell+s)
            counters["stationary two-sided estimates"] += 1


def extra():
    # Cubic prisms, a 4-dimensional cube and one-edge subdivisions.
    for k in range(3, 9):
        yield [{rail*k+(i-1) % k, rail*k+(i+1) % k, (1-rail)*k+i}
               for rail in (0, 1) for i in range(k)]
    yield [{i ^ (1 << j) for j in range(4)} for i in range(16)]


def main():
    assert __debug__
    counters = Counter()
    for n in (2, 3, 4, 5):
        for adj in graphs(n):
            compare(adj, counters)
            counters["labeled connected graphs"] += 1
    assert counters["labeled connected graphs"] == 771
    for adj in extra():
        compare(adj, counters)
        first = min(adj[0])
        for other in (first, max(adj[0])):
            sub = [set(row) for row in adj]+[{0, other}]
            for v, w in ((0, other), (other, 0)):
                sub[v].remove(w)
                sub[v].add(len(adj))
            compare(sub, counters)
            counters["subdivisions"] += 1
        counters["extra regular graphs"] += 1
    for key in sorted(counters):
        print(key, counters[key])
    print("PASS exact finite diagnostics only")


if __name__ == "__main__":
    main()
