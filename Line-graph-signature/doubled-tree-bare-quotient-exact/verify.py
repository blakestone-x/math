#!/usr/bin/env python3
"""Independent exact audit of the 12-original doubled-path example."""
from itertools import combinations

def connected(n, edges):
    neighbors=[[] for _ in range(n)]
    for a,b in edges:
        neighbors[a].append(b); neighbors[b].append(a)
    seen={0}; queue=[0]
    for a in queue:
        for b in neighbors[a]:
            if b not in seen:
                seen.add(b); queue.append(b)
    return len(seen)==n

def forest_matching(adj, selected):
    todo=selected
    while todo:
        root=todo & -todo
        todo ^= root
        comp=root
        frontier=root
        ne=0
        while frontier:
            vbit=frontier & -frontier
            frontier^=vbit
            v=vbit.bit_length()-1
            N=adj[v]&selected
            ne+=N.bit_count()
            new=N & ~comp
            comp|=new; frontier|=new; todo &= ~new
        if ne!=2*(comp.bit_count()-1) or comp.bit_count()%2:
            return False
    while selected:
        work=selected
        while work:
            a=work & -work
            work ^= a
            n=adj[a.bit_length()-1]&selected
            if not n:
                return False
            if not n&(n-1):
                selected ^= a|n
                break
        else:
            return False
    return True

O=12
marked=[(0,1),(1,2),(2,3),(0,3)]
for base in (4,8):
    marked += [(base+a,base+b) for a,b in combinations(range(4),2) if (a,b)!=(0,1)]
bare=[(0,4),(1,5),(2,8),(3,9)]
K=marked+bare
assert len(K)==18 and len(set(K))==18
assert all(sum(v==a or v==b for a,b in K)==3 for v in range(O))
assert all(connected(O,K[:i]+K[i+1:]) for i in range(len(K)))
removed_pairs=[]
for i,j in combinations(range(4),2):
    if not connected(O,marked+[edge for k,edge in enumerate(bare) if k not in (i,j)]):
        removed_pairs.append((i,j))
assert removed_pairs==[(0,1),(2,3)]
print("bare cut pairs:",removed_pairs)
N=O+len(marked)
adj=[0]*N
for a,b in bare:
    adj[a]|=1<<b;adj[b]|=1<<a
for j,(a,b) in enumerate(marked,O):
    adj[a]|=1<<j;adj[b]|=1<<j;adj[j]=(1<<a)|(1<<b)
for m in range(O,0,-1):
    for omitted in combinations(range(N),N-2*m):
        selected=((1<<N)-1)^sum(1<<v for v in omitted)
        if forest_matching(adj,selected):
            assert m==9
            print("originals",O,"represented rank",2*N-(2*len(marked)+len(bare))+1,"exact maximum",m)
            raise SystemExit(0)
raise AssertionError("no witness")
