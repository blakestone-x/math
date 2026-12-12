"""Independent literal crossing-tree census on nine labeled vertices."""
from itertools import combinations
N = 9
edges = list(combinations(range(N), 2))
def compatible(e,f):
    if len(set(e+f)) < 4:
        return True
    a,b=e
    c,d=f
    return (a<c<b) != (a<d<b)
adj = {e: {f for f in edges if compatible(e,f)} for e in edges}
masks = [sum(1<<v for v in tri) for tri in combinations(range(N),3)]
def canonical(es):
    return min(tuple(sorted(tuple(sorted(((x*s+t)%N,(y*s+t)%N))) for x,y in es)) for s in (1,-1) for t in range(N))
def count(m):
    labeled=0
    rep=set()
    def go(pool,selected,deg,dsu):
        nonlocal labeled
        k=m-len(selected)
        if not k:
            eb=[(1<<i)|(1<<j) for i,j in selected]
            if all(deg) and not any(all(q&e for e in eb) for q in masks):
                labeled+=1
                rep.add(canonical(selected))
            return
        for z,e in enumerate(pool):
            if len(pool)-z<k: break
            a,b=e
            if deg[a]>=3 or deg[b]>=3 or dsu[a]==dsu[b]: continue
            d=deg.copy()
            d[a]+=1
            d[b]+=1
            root=dsu[b]
            ff=[dsu[a] if q==root else q for q in dsu]
            go([p for p in pool[z+1:] if p in adj[e]],selected+[e],d,ff)
    go(edges,[],[0]*N,list(range(N)))
    return labeled,sorted(rep)
for m,want in [(7,11),(8,9)]:
    labeled,L=count(m)
    assert len(L)==want
    print(m,labeled,len(L))
    for r in L:
        print(' '.join(f'{a}{b}' for a,b in r),max(sum(v in e for e in r) for v in range(N)))
