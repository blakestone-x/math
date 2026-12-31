#!/usr/bin/env python3
"""Independent finite corroboration of the S5 rational-cover obstruction.
All arithmetic integral. No search optimizer or character table is needed.
"""
from itertools import permutations
from collections import Counter

G = list(permutations(range(5)))
N = len(G)
idx = {g:i for i,g in enumerate(G)}
mul = [[idx[tuple(g[h[j]] for j in range(5))] for h in G] for g in G]
inv = [row.index(0) for row in mul]

def extend(K, x):
    # Grow K by x: every added right K-coset stays closed under K;
    # processing each new element ensures closure under right x.
    new = set(K)
    queue = list(K)
    while queue:
        z = mul[queue.pop()][x]
        if z not in new:
            for k in K:
                w = mul[z][k]
                if w not in new:
                    new.add(w)
                    queue.append(w)
    return frozenset(new)

def allowed(k):
    for p in (2,3):
        while k % p == 0:
            k //= p
    return k == 1

# Every pi-subgroup can be generated incrementally from 1 by its elements;
# discard only extensions of non-pi order.
seen = {frozenset([0])}
queue = list(seen)
while queue:
    K = queue.pop()
    tried = set(K)
    for x in range(N):
        if x in tried:
            continue
        tried.update(mul[x][k] for k in K)
        J = extend(K,x)
        if allowed(len(J)) and J not in seen:
            seen.add(J)
            queue.append(J)

def cycle_type(g):
    remaining = set(range(5))
    sizes = []
    while remaining:
        j = min(remaining)
        count = 0
        while j in remaining:
            remaining.remove(j)
            count += 1
            j = g[j]
        sizes.append(count)
    return tuple(sorted(sizes,reverse=True))

Y = {(1,1,1,1,1):5,(2,1,1,1):-1,(3,1,1):3,
     (2,2,1):-1,(4,1):-2,(3,2):-5}
assert sum(Y.values()) == -1
counts=Counter()
vectors=set()
for K in seen:
    rem = set(K)
    s = 0
    a = Counter()
    while rem:
        y = min(rem)
        orbit = {mul[mul[k][y]][inv[k]] for k in K}
        assert orbit <= K
        rem.difference_update(orbit)
        t = cycle_type(G[y])
        a[t] += 1
        s += Y[t]
    assert s >= 0
    counts[s]+=1
    vectors.add(tuple(a[t] for t in Y))
print("pi-subgroups",len(seen),"distinct incidence vectors",len(vectors))
print("weight sum histogram",sorted(counts.items()))
print("PASS: every subgroup weight nonnegative, target weight -1")

