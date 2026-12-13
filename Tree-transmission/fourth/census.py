"""Leaf extension and canonical forms at diameter centers. Python 3.10+."""
from itertools import combinations


def canonical(adj):
    # Repeatedly remove all leaves together. A tree leaves one vertex or
    # two adjacent vertices. Both choices are invariant as an unordered set.
    def rooted(v, parent):
        return "(" + "".join(sorted(rooted(w, v) for w in adj[v]
                                    if w != parent)) + ")"

    rest = set(range(len(adj)))
    while len(rest) > 2:
        leaves = {v for v in rest if sum(w in rest for w in adj[v]) == 1}
        rest -= leaves
    return min(rooted(v, -1) for v in rest)


def grow(adj, v):
    g = list(adj)
    g[v] += (len(adj),)
    g.append((v,))
    return tuple(g)


def distances(adj, v):
    dist = [-1]*len(adj)
    dist[v] = 0
    q = [v]
    for u in q:
        for w in adj[u]:
            if dist[w] == -1:
                dist[w] = 1 + dist[u]
                q.append(w)
    return dist


def arms(adj):
    hubs = [i for i, a in enumerate(adj) if len(a) > 2]
    if not hubs:
        return ()
    if len(hubs) == 1:
        d = distances(adj, hubs[0])
        return tuple(sorted(d[i] for i, a in enumerate(adj) if len(a) == 1))
    if len(adj) == 6 and sorted(map(len, adj)) == [1]*4 + [3]*2:
        return "double star"
    return "multiple hubs"


def profile(adj):
    tx = sorted(sum(distances(adj, v)) for v in range(len(adj)))
    return (sum(y-x for x,y in combinations(tx, 2)),
            [sum(tx[-k:]) - sum(tx[:k]) for k in range(1, len(tx)//2+1)])


def main():
    count = 0
    catalog = {"()": ((),)}
    for n, expected in enumerate((1,1,1,2,3,6,11,23,47,106,235,551,1301,
                                  3159,7741,19320), 1):
        if n > 1:
            catalog = {canonical(g): g for tree in catalog.values()
                       for v in range(n-1) for g in [grow(tree,v)]}
        assert len(catalog) == expected
        hist = {}
        count += len(catalog)
        outside = [0]*(n//2)
        for tree in catalog.values():
            val, tails = profile(tree)
            name = arms(tree)
            hist.setdefault(val, []).append(name)
            if not name:
                path = tails
            elif not (len(name) == 3 and name[0] == 1):
                outside = list(map(max, outside, tails))
        leaders = sorted(hist, reverse=True)
        if n < 6:
            assert len(leaders) < 4
            print(f"n={n} count={expected} distinct={len(leaders)}")
            continue
        fourth = leaders[3]
        winners = sorted(hist[fourth])
        assert "multiple hubs" not in winners
        print(f"n={n} count={expected} path={leaders[0]} fourth={fourth}"
              f" gap={leaders[0]-fourth} winners={winners}")
        if n >= 12:
            print("  gaps outside path and unit-arm tripods",
                  *(x-y for x,y in zip(path, outside)))
    print(f"Checked {count} unrooted trees.")


if __name__ == "__main__":
    main()
