#!/usr/bin/env python3
# Exact graph classification for the seven-line rank-four Fejes Toth problem.
# Python standard library only; all arithmetic is integer.
from itertools import combinations, permutations
n = 7
E = list(combinations(range(n), 2))
P = list(permutations(range(n)))
TRIPLES = list(combinations(range(n), 3))
QUADS = list(combinations(range(n), 4))
FULL = (1 << n) - 1
N = [0]*n
degrees = [0]*n
seen = set()
reps = []
def independent(X):
    return all(not (N[i] >> j & 1) for i,j in combinations(X,2))
def connected_deleted(v):
    remain = FULL ^ (1 << v)
    reach = remain & -remain
    while True:
        old = reach
        for i in range(n):
            if reach >> i & 1:
                reach |= N[i] & remain
        if old == reach:
            return reach == remain
def process(code):
    if code in seen or min(degrees) < 2:
        return
    for i,j in E:
        if N[i] >> j & 1:
            a,b = N[i] | (1 << i), N[j] | (1 << j)
            if a & b in (a,b):
                return
        elif N[i] == N[j]:
            return
    if not all(connected_deleted(v) for v in range(n)):
        return
    if any(independent(X) for X in QUADS):
        return
    reps.append(tuple(N))
    for p in P:
        seen.add(sum((N[p[i]] >> p[j] & 1) << k for k,(i,j) in enumerate(E)))
def dfs(k, code):
    if k == len(E):
        process(code)
        return
    i,j=E[k]
    dfs(k+1,code)
    if degrees[i] < 3 and degrees[j] < 3:
        degrees[i]+=1; degrees[j]+=1
        N[i]^=1<<j; N[j]^=1<<i
        dfs(k+1, code | (1 << k))
        N[i]^=1<<j; N[j]^=1<<i
        degrees[i]-=1; degrees[j]-=1
dfs(0,0)
expected = [
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,6),(3,5),(4,5)],
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,6),(3,4),(3,5),(4,5)],
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(3,4)],
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(3,4),(4,5)],
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(3,4),(3,6),(4,5)],
 [(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(2,6),(3,4),(3,5)],
 [(0,5),(0,6),(1,4),(1,5),(1,6),(2,3),(2,4),(2,6),(3,4),(3,5)],
 [(0,5),(0,6),(1,3),(1,4),(1,6),(2,3),(2,4),(2,5),(3,6),(4,5)]
]
assert [[(i,j) for i,j in E if r[i] >> j & 1] for r in reps] == expected
survivors=[]; obstructions=[]
for k,r in enumerate(reps):
    N[:] = r
    witness = None
    for I in TRIPLES:
        if not independent(I): continue
        J = set(range(n))-set(I)
        mask = sum(1 << i for i in I)
        for i,j in combinations(sorted(J),2):
            if not (N[i] >> j & 1) and not (N[i] & N[j] & mask):
                witness = (I,(i,j)); break
        if witness: break
    if witness: obstructions.append((k,witness))
    else: survivors.append(k)
assert survivors == [1,4,6,7]
for k,I in [(1,(0,1,2)),(4,(0,1,2)),(6,(4,5,6)),(7,(0,1,2))]:
    N[:] = reps[k]
    assert independent(I)
    J=sorted(set(range(n))-set(I))
    print('survivor',k,'followers',I,'core',J,
          'supports',[[j for j in I if N[i] >> j & 1] for i in J],
          'core edges',[(i,j) for i,j in combinations(J,2) if N[i] >> j & 1])
print('PASS, 8 graph types, obstructions',obstructions,'; 4 survivors',survivors)

