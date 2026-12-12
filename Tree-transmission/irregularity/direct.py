"""Exact distance-sum check for small orders. Standard library, Python 3.10+."""
from functools import cache
from itertools import combinations


# A rooted tree is a tuple of children. Enumerate unordered multisets in
# nondecreasing order of (size, nested tuple). Induction gives every root.
@cache
def rooted(n):
    def forest(left, least):
        if not left:
            yield ()
            return
        for size in range(least[0], left + 1):
            for child in rooted(size):
                key = (size, child)
                if key >= least:
                    for rest in forest(left - size, key):
                        yield (child,) + rest
    return tuple(forest(n - 1, (1, ())))


def graph(branch):
    adj = []

    def grow(node):
        v = len(adj)
        adj.append([])
        for child in node:
            w = grow(child)
            adj[v].append(w)
            adj[w].append(v)
        return v

    grow(branch)
    return adj


def name(adj):
    def form(v, parent):
        return tuple(sorted(form(w, v) for w in adj[v] if w != parent))
    return min(form(v, -1) for v in range(len(adj)))


def transmissions(adj):
    total = []
    for source in range(len(adj)):
        dist = {source: 0}
        queue = [source]
        for v in queue:
            for w in adj[v]:
                if w not in dist:
                    dist[w] = dist[v] + 1
                    queue.append(w)
        total.append(sum(dist.values()))
    return sorted(total)


def irr(seq):
    return sum(abs(x - y) for x, y in combinations(seq, 2))


def tails(seq):
    return [sum(seq[-k:]) - sum(seq[:k]) for k in range(1, len(seq) // 2 + 1)]


def chain(size):
    x = ()
    for _ in range(size - 1):
        x = (x,)
    return x


def tripod(a, b, c):
    return graph(tuple(chain(s) for s in (a, b, c)))


def main():
    counts = [2, 3, 6, 11, 23, 47, 106, 235, 551, 1301, 3159]
    for n, count in enumerate(counts, 4):
        m = n // 2
        path = transmissions(graph(chain(n)))
        fork = name(tripod(1, 1, n - 3))
        seen = set()
        best = -1
        winners = set()
        gaps = [10**9] * m
        for tree in rooted(n):
            adj = graph(tree)
            label = name(adj)
            if label in seen:
                continue
            seen.add(label)
            seq = transmissions(adj)
            assert len(seq) == n
            v = irr(seq)
            assert v == sum((2 if 2*k < n else 1) * z
                            for k, z in enumerate(tails(seq), 1))
            if max(map(len, adj)) <= 2:
                assert seq == path
                continue
            if label != fork:
                for i, (x, y) in enumerate(zip(tails(path), tails(seq))):
                    gaps[i] = min(gaps[i], x - y)
            if v > best:
                best, winners = v, {label}
            elif v == best:
                winners.add(label)
        assert len(seen) == count
        arms = [(a, b, n-1-a-b) for a in range(1, n//3+1)
                for b in range(a, (n-1-a)//2+1)
                if name(tripod(a, b, n-1-a-b)) in winners]
        assert len(arms) == len(winners), "non-tripod maximizer"
        print(f"n={n} trees={len(seen)} path={irr(path)} second={best}"
              f" gap={irr(path)-best} arms={arms}")
        if n >= 13:
            assert gaps == [min(n-2, k*k//4 + (k//2 if (k+n)%2 == 0 else 0))
                            for k in range(1, m + 1)]
            central = tails(transmissions(tripod(1, m-1, n-m-1)))
            assert gaps == [x-y for x,y in zip(tails(path), central)]
            print("  excluded-fork gaps", *gaps)


if __name__ == "__main__":
    main()
