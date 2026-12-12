"""Independent census of unrooted trees by their one or two centroids."""
from itertools import combinations, combinations_with_replacement


def trees(n):
    # Each index k stands for a rooted tree with 'size[k]' vertices.
    # nodes[k] lists the indices of its children in nondecreasing order.
    nodes, size = [], []
    def packs(total, limit, start=0):
        if total == 0:
            yield ()
            return
        for i in range(start, len(size)):
            if size[i] > min(total, limit):
                break
            for tail in packs(total-size[i], limit, i):
                yield (i,)+tail
    def build(single, pair=None):
        graph=[]
        def attach(children):
            u=len(graph)
            graph.append([])
            for child in children:
                v=attach(nodes[child])
                graph[u].append(v)
                graph[v].append(u)
            return u
        u=attach(single)
        if pair is not None:
            v=attach(pair)
            graph[u].append(v)
            graph[v].append(u)
        return graph
    for s in range(1,n//2+1):
        first=len(size)
        for children in packs(s-1,s-1):
            nodes.append(children)
            size.append(s)
    for children in packs(n-1,(n-1)//2):
        yield build(children)
    if n%2==0:
        for a,b in combinations_with_replacement(nodes[first:],2):
            yield build(a,b)


def distances(adj, v):
    dist=[-1]*len(adj)
    dist[v]=0
    q=[v]
    for u in q:
        for w in adj[u]:
            if dist[w]==-1:
                q.append(w)
                dist[w]=dist[u]+1
    assert min(dist)==0
    return dist


def profile(adj):
    n=len(adj)
    tx=sorted(sum(distances(adj,v)) for v in range(n))
    irr=sum(y-x for x,y in combinations(tx,2))
    tails=tuple(sum(tx[-k:])-sum(tx[:k]) for k in range(1,n//2+1))
    assert irr==sum((2-(2*k==n))*z for k,z in enumerate(tails,1))
    return irr,tails


def arms(adj):
    fork=[v for v,ngb in enumerate(adj) if len(ngb)>=3]
    if not fork:
        return ()
    if len(fork)==1:
        d=distances(adj,fork[0])
        return tuple(sorted(d[j] for j,l in enumerate(adj) if len(l)==1))
    return ('other',)


def main():
    counts = (2, 3, 6, 11, 23, 47, 106, 235, 551, 1301, 3159, 7741, 19320, 48629)
    for n, expected in enumerate(counts, 4):
        hist = {}
        count = 0
        m = n//2
        central = (1, m-1, n-m-1)
        offset = (1, m-2, n-m)
        fork = (1, 1, n-3)
        any_nonfork = [0]*m
        any_noncentral = [0]*m
        profiles = {}
        for adj in trees(n):
            count += 1
            label = arms(adj)
            score, tail = profile(adj)
            hist.setdefault(score, []).append(label)
            if label in ((), central, offset, fork):
                profiles[label] = tail
            if label and label != fork:
                for j, x in enumerate(tail):
                    any_nonfork[j] = max(any_nonfork[j], x)
                    if label != central:
                        any_noncentral[j] = max(any_noncentral[j], x)
        assert count == expected
        if n >= 13:
            assert tuple(any_nonfork) == profiles[central]
        if n >= 16:
            assert tuple(any_noncentral) == profiles[offset]
        if n == 15:
            assert any_noncentral[-1] == 194 > profiles[offset][-1] == 193
        values = sorted(hist, reverse=True)[:3]
        assert hist[values[0]] == [()]
        print(f"n={n} trees={count} path={values[0]}")
        for rank, val in enumerate(values[1:], 2):
            shapes = sorted(hist[val], key=str)
            assert ('other',) not in shapes
            print(f"  rank={rank} value={val} gap={values[0]-val} arms={shapes}")
    print(f"Checked {sum(counts)} unrooted trees.")


if __name__ == "__main__":
    main()
