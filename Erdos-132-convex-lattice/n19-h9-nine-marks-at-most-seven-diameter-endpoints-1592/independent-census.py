from itertools import combinations
from collections import Counter

def edges_of(mask):
    while mask:
        i=(mask & -mask).bit_length()-1
        yield i
        mask ^= 1<<i

E = tuple(combinations(range(9),2))
I = {e:i for i,e in enumerate(E)}
V = [(1<<a)|(1<<b) for a,b in E]
perm = [tuple(I[tuple(sorted(((s*a+j)%9,(s*b+j)%9)))] for a,b in E)
        for s in (1,-1) for j in range(9)]
whole = (1<<len(E))-1
rules = [[0]*36 for _ in E]
adj = [0]*36
for i,(a,b) in enumerate(E):
    for j,(c,d) in enumerate(E):
        if V[i]&V[j] or (a<c<b)!=(a<d<b):
            adj[i] |= 1<<j
        else:
            w,x,y,z=sorted((a,b,c,d))
            rules[i][j]=(1<<I[w,y])|(1<<I[x,z])
def transforms(S):
    plain=list(edges_of(S))
    return tuple(sum(1<<v[i] for i in plain) for v in perm)
def counter_cliques(active,S,k,vm=0):
    if k==0:
        yield S,vm; return
    while active.bit_count()>=k:
        bit=active & -active; active ^= bit
        i=bit.bit_length()-1
        yield from counter_cliques(active & adj_now[i],S|bit,k-1,vm|V[i])
gc={8:set(),9:set()}; found=set(); raw=Counter()
adj_now=adj
# The published less-than-eight graphs have at least four edges when covering eight,
# and the maximum graph size is nine (the standard planar diameter bound).
for k in range(4,10):
    for G,verts in counter_cliques(whole,0,k):
        sz=verts.bit_count()
        if sz<8: continue
        gc[sz].add(min(transforms(G)))
        J=tuple(edges_of(G))
        A=0
        for i in range(36):
            if not (G>>i&1) and all(not rules[i][j] or G & rules[i][j] == rules[i][j] for j in J):
                A |= 1<<i
        if A.bit_count()<9: continue
        adj_now=[whole ^ sum(1<<j for j in range(36) if rules[i][j] and not (G & rules[i][j])) for i in range(36)]
        for m in range(9,A.bit_count()+1):
            for U,_ in counter_cliques(A,0,m):
                found.add(min(zip(transforms(G),transforms(U))))
                raw[(sz,m)]+=1
        adj_now=adj
print(sorted((k,len(v)) for k,v in gc.items()))
print(len(found), sorted(raw.items()))
assert list(map(len,gc.values()))==[293,98]
assert len(found)==16

# Compare the entire set, not just its count, with the frozen chart ledger.
from pathlib import Path
import subprocess
import sys
ledger = subprocess.check_output([sys.executable, "-I", "-B", str(Path(__file__).with_name("scan.py")), "--ledger"], text=True)
def decode(text):
    return sum(1 << I[(int(a), int(b))] for a,b in zip(text[::2],text[1::2]))
reconstructed=set()
for line in ledger.splitlines():
    if line.startswith(("graphs", "labels")):
        continue
    d,u,chart,order = line.split()
    reconstructed.add(min(zip(transforms(decode(d)),transforms(decode(u)))))
assert found == reconstructed
print("All 16 canonical pairs match the frozen chart ledger.")
