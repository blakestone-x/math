#!/usr/bin/env python3
"""Exact structural O20 frontier after the portable theta gates; no mark/matching search."""
from itertools import combinations, product
from collections import Counter

n = 20
X = frozenset(range(n))
P = frozenset(range(5))
blocks = tuple((i, (i + 2) % 5) for i in range(5))

def graph(flags):
    e = {tuple(sorted((i, (i + 1) % 5))) for i in range(5)}
    e |= {(i, 5+i) for i in range(5)}
    e |= {(5+i, 10+2*i+j) for i in range(5) for j in range(2)}
    for k, (i, j) in enumerate(blocks):
        e |= {tuple(sorted((10+2*i+b, 10+2*j+(b ^ flags[k])))) for b in range(2)}
    assert len(e) == 30
    A = [set() for _ in X]
    for a,b in e:
        A[a].add(b)
        A[b].add(a)
    assert all(len(r) == 3 for r in A)
    return A, tuple(sorted(e))

def cycles(A, length):
    out = []
    def dfs(path, free):
        if len(path) == length:
            if path[0] in A[path[-1]] and path[1] < path[-1]:
                out.append(tuple(path))
            return
        for v in A[path[-1]] & free:
            dfs(path + [v], free - {v})
    for s in X:
        dfs([s], frozenset(range(s+1,n)))
    return out

def independently_check_all_small_cuts(E):
    for k in (1,2,3):
        for deleted in combinations(E, k):
            A = [set() for _ in X]
            for a, b in E:
                if (a,b) not in deleted:
                    A[a].add(b)
                    A[b].add(a)
            seen = {0}
            todo = [0]
            while todo:
                q = todo.pop()
                new = A[q]-seen
                seen.update(new)
                todo.extend(new)
            assert len(seen)==n or (k==3 and len(seen) in (1,n-1))

def arm_flips(flags, flip):
    return tuple(flags[k] ^ flip[i] ^ flip[j] for k, (i,j) in enumerate(blocks))

def main():
    assert __debug__
    stats = Counter()
    types = {}
    for f in product(range(2), repeat=5):
        A, E = graph(f)
        assert not cycles(A,3) and not cycles(A,4)
        p, h = cycles(A,5), cycles(A,6)
        assert sum(f) % 2 in (0,1) and P in map(frozenset,p)
        pair = any(set(a) & set(b) for a,b in combinations(p,2))
        meets = any(set(a) & set(b) for a in p for b in h)
        stats[sum(f)%2,len(p),len(h),pair,meets] += 1
        if pair or meets:
            continue
        rep = min(arm_flips(f, g) for g in product(range(2),repeat=5))
        assert rep == (0,0,0,0,1)
        types[rep] = graph(rep)[1]
    assert stats == {(0,3,5,False,True):16,(1,1,5,False,False):16}
    assert len(types) == 1
    for signature,count in sorted(stats.items()):
        print(*signature, "labelled", count)
    for rep, E in types.items():
        independently_check_all_small_cuts(E)
        print("one cyclically four-edge-connected representative", *rep, ":",
              *(f"{a}-{b}" for a,b in E))
if __name__ == "__main__":
    main()
