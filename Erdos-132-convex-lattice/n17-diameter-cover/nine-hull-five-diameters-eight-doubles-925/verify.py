"""Exact eight-corner / five-diameter certificate. Python 3, standard library.
All edge sets are sets of sorted endpoint tuples; there is no coordinate rounding.
"""
from itertools import combinations
from functools import lru_cache

H = list(range(9))
I = list(range(9,17))
E = list(combinations(H+I,2))
U = {(0,4),(0,5),(1,6),(2,7),(3,8)}
def subsets(seq):
    for k in range(len(seq)+1):
        yield from combinations(seq,k)
def edge(a,b):
    return tuple(sorted((a,b)))
def diagonals(order,e,f):
    if len(set(e+f))<4: return None
    a,b,c,d=sorted(e+f,key=order.index)
    diag=(edge(a,c),edge(b,d))
    return None if e in diag else diag
def convex_single(order,e,marked):
    return all(q is None or set(q)<=marked
               for f in marked for q in [diagonals(order,e,f)])

@lru_cache(None)
def structure(S,J,ds):
    """Enumerate the oriented circular interleavings, without fixing a relative cut."""
    ds=set(ds); local=list(combinations(sorted(S+J),2))
    rows=[]
    for cut in range(len(J)):
        inner=J[cut:]+J[:cut]
        for ix in combinations(range(1,len(S)+len(J)),len(S)-1):
            a=iter(S); b=iter(inner); pos=set((0,)+ix)
            order=tuple(next(a) if i in pos else next(b) for i in range(len(S)+len(J)))
            if any(diagonals(order,e,f) for e,f in combinations(ds,2)): continue
            opp={e:{} for e in local}
            for e,f in combinations(local,2):
                q=diagonals(order,e,f)
                if q: opp[e][f]=q; opp[f][e]=q
            rows.append(opp)
    return local,rows

def find_clique(V,compatible,n):
    if n==0: return True
    for i,e in enumerate(V):
        if len(V)-i<n: break
        if find_clique([f for f in V[i+1:] if f in compatible[e]],compatible,n-1): return True
    return False

def run(missing):
    # Counterclockwise inner order is the support-edge order.
    A=[a for a in H if a!=missing]
    P={edge(a,x) for a0,x in zip(A,I) for a in (a0,(a0+1)%9)}
    polygons=[]
    for S in subsets(H):
        if any(set(e)<=set(S) for e in U): continue
        if any(all(not set(e)<=set(S+(a,)) for e in U) for a in H if a not in S): continue
        J=tuple(i for i in I if any((h,i) in P for h in S))
        ds=tuple(e for e in P if e[0] in S)
        polygons.append(structure(S,J,ds))
    pool=[e for e in combinations(H,2) if e not in U and convex_single(H,e,U)]
    masks=capacity=cliques=0
    for tD in subsets(pool):
        D=set(tD)
        if len(D)<2: continue
        if any(q and not set(q)&U for e,f in combinations(D,2) for q in [diagonals(H,e,f)]): continue
        masks+=1; marked=D|P
        V=set(E)-U-marked
        for e in list(V):
            if e[1]>=9: continue
            for f in U|D:
                q=diagonals(H,e,f)
                if q and not(set(q)<=U|D or (f in D and set(q)&U)):
                    V.remove(e); break
        decisions=[]
        for local,orders in polygons:
            local=set(local); ds=local&marked
            valid=[]
            for opp in orders:
                if any(f in opp[e] for e,f in combinations(ds,2)): continue
                ok={e for e in V&local if all(f not in opp[e] or set(opp[e][f])<=ds for f in ds)}
                valid.append((ok,opp))
            if not valid: V.clear(); break
            V-=local-set.union(*(ok for ok,_ in valid))
            decisions.append((local,ds,valid))
        if len(V)<18: continue
        capacity+=1; comp={e:set() for e in V}
        for e,f in combinations(V,2):
            if e[1]<9 and f[1]<9:
                q=diagonals(H,e,f)
                if q and not set(q)&(U|D): continue
            if e[0]>=9 and f[0]>=9 and diagonals(I,e,f): continue
            if any(e in L and f in L and not any(
                e in ok and f in ok and (f not in op[e] or set(op[e][f])&ds)
                for ok,op in valid) for L,ds,valid in decisions): continue
            comp[e].add(f);comp[f].add(e)
        if find_clique(sorted(V,key=lambda e:-len(comp[e])),comp,18): cliques+=1
    return masks,capacity,cliques

if __name__=='__main__':
    import sys
    for m in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(9)):
        ans=run(m)
        print(m,*ans,flush=True)
        assert ans==(247,[20,18,15,24,23,24,15,18,20][m],0)
