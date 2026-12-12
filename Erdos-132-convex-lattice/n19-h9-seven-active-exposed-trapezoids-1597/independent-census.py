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
gc={7:set()}; found=set(); raw=Counter()
adj_now=adj
# The published less-than-eight graphs have at least four edges when covering eight,
# and the maximum graph size is nine (the standard planar diameter bound).
for k in range(4,10):
    for G,verts in counter_cliques(whole,0,k):
        sz=verts.bit_count()
        if sz!=7: continue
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
assert list(map(len,gc.values()))==[496]
assert len(found)==178


def pairs_in(x):
    return {E[i] for i in edges_of(x)}
def e(a,b):
    return tuple(sorted((a,b)))
counts=Counter()
for gm,um in found:
    G=pairs_in(gm)
    U=pairs_in(um)
    active=sorted({a for g in G for a in g})
    inactive=sorted(set(range(9))-set(active))
    active_marks=[ij for ij in U if set(ij)<=set(active)]
    if len(active_marks)>=6:
        counts['prior']+=1
        continue
    rows=[]
    for X in inactive:
        support={i for i in active if e(i,X) in U}
        nxt=next((i for i in active if i>X),active[0])
        prv=active[active.index(nxt)-1]
        ins={prv,nxt}
        legs=sum(e(b,q) in U for b in support for q in ins)
        # Each of the two diameters is a cross pair; the remaining cross pairs are the legs.
        assert sum(e(b,q) in G for b in support for q in ins)==2
        rows.append((support,ins,legs,X))
    a,b=rows
    both_recip = a[0]==b[1] and a[1]==b[0]
    if both_recip and a[2]==b[2]==2:
        counts['opposed']+=1
        continue
    full=[z for z in rows if z[2]==2]
    if not full:
        assert both_recip and a[2]==b[2]
        counts['no-full'+str(a[2])]+=1
        continue
    finish=False
    for supp,ins,_,X in full:
        placed=supp|ins|{X}
        while True:
            nxt={v for v in set(range(9))-placed if sum(e(v,u) in (G|U) for u in placed)>=2}
            if not nxt: break
            placed|=nxt
        finish |= len(placed)==9
    if finish:
        counts['solve']+=1
    else:
        assert len(G)==4
        counts['four']+=1
print(sorted(counts.items()))
assert counts=={'four':38,'no-full0':4,'no-full1':8,'opposed':18,'prior':88,'solve':22}
