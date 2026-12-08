"""Independent finite cross-check, not a premise of the proof."""
from itertools import combinations

def connected(adj, vertices):
    seen = 0
    frontier = vertices & -vertices
    while frontier:
        lsb = frontier & -frontier
        frontier ^= lsb
        if seen & lsb:
            continue
        seen |= lsb
        frontier |= adj[lsb.bit_length()-1] & vertices & ~seen
    return seen == vertices

for n in range(2,9):
    U = (1 << n)-1
    edges = list(combinations(range(n), 2))
    total = eligible = exceptional = 0
    for e in range(min(4,len(edges))+1):
        for missing in combinations(edges,e):
            adj = [U ^ (1 << i) for i in range(n)]
            deg = [0]*n
            for i,j in missing:
                adj[i] ^= 1 << j
                adj[j] ^= 1 << i
                deg[i] += 1
                deg[j] += 1
            if not connected(adj,U):
                continue
            total += 1
            # Dynamic programming over all candidate dominating sets.
            cover = [0]*(1<<n)
            minimally = []
            for s in range(1,1<<n):
                low = s & -s
                cover[s] = cover[s^low] | adj[low.bit_length()-1]
                if cover[s] == U and all(cover[s ^ (1<<i)] != U for i in range(n) if s>>i&1):
                    minimally.append(s.bit_count())
            obstruction = e == 4 and sorted(d for d in deg if d) == [2,2,2,2]
            assert obstruction == any(k>2 for k in minimally)
            assert (len(set(minimally))>1) == obstruction
            if obstruction:
                exceptional += 1
            # Whether some induced tree of order at least e exists.
            has_tree = False
            for s in range(1,1<<n):
                k = s.bit_count()
                if k>=e and sum((a&s).bit_count() for i,a in enumerate(adj) if s>>i&1)==2*(k-1) and connected(adj,s):
                    has_tree=True
                    break
            if has_tree:
                eligible += 1
                assert minimally and set(minimally)=={2}
    print(n, total, eligible, exceptional)
