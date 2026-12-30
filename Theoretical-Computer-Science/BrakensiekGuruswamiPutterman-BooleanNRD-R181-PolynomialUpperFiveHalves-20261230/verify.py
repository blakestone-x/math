#!/usr/bin/env python3
"""Small exact exhaustive diagnostic; the proof is the manuscript, not this test."""
from itertools import product, combinations
from collections import defaultdict, Counter
from fractions import Fraction
P={tuple(map(int,s)) for s in ('0000','0001','0010','0100','0111','1000','1011','1101','1111')}
bad=(1,1,1,0)
for x in product(range(2),repeat=4):
    q=sum(x)!=2
    w=sum(x[:3])+2*(1-x[3])
    assert q == (w*(w-2)%3==0) == (x in P or x==bad)
    if q:
        a,b,c,d=x
        assert a*b+c*d == a*c+b*d == a*d+b*c
        assert (a*(b-b*d)==1)==(x==bad)
def pair(u,v): return tuple(sorted((u,v)))
N=2
edges=list(product(*[range(i*N,(i+1)*N) for i in range(4)]))
cands=[[] for e in edges]
for a in range(1<<(4*N)):
    vals=[tuple(a>>u&1 for u in e) for e in edges]
    mask=sum(1<<i for i,x in enumerate(vals) if x not in P)
    for i,x in enumerate(vals):
        if x==bad: cands[i].append((mask,a))
def matrix_rows(F, repeated):
    groups=defaultdict(list)
    for a,b,c,d in F:
        groups[a,b,c].append(d)
    if not repeated:
        return [[(pair(a,b),1),(pair(c,d),1),(pair(a,c),-1),(pair(b,d),-1)]
                for a,b,c,d in F]+[
                [(pair(a,b),1),(pair(c,d),1),(pair(a,d),-1),(pair(b,c),-1)]
                for a,b,c,d in F]
    out=[]
    for (a,b,c),ds in groups.items():
        assert len(ds)>=2
        for d,h in zip(ds,ds[1:]):
            for z in (b,c):
                out.append([(pair(a,d),1),(pair(z,d),-1),(pair(a,h),-1),(pair(z,h),1)])
    return out
def trim(F, rep, k):
    old=set(F); current=set(F); cap=3 if rep else 6
    def pairs(e):
        return [pair(e[i],e[j]) for i,j in combinations(range(4),2) if not rep or j==3]
    counted=set()
    while True:
        degrees=Counter(p for e in current for p in pairs(e))
        cand=next((p for p,g in degrees.items() if g<k),None)
        if cand is None: break
        assert cand not in counted
        counted.add(cand)
        gone={e for e in current if cand in pairs(e)}
        assert len(gone)<k
        current-=gone
        if rep:
            groups=Counter(e[:3] for e in current)
            orphan={e for e in current if groups[e[:3]]==1}
            assert all(any(g[:3]==e[:3] for g in gone) for e in orphan)
            assert len(orphan)<=len(gone)
            current-=orphan
    assert len(counted)<=cap*N*N
    assert len(old-current)<=cap*N*N*k*(2 if rep else 1)
    return sorted(current)
checked=valid=rows_checked=unit_checked=trims=0
max_size=0; max_classes=[0,0]
for mask in range(1,1<<len(edges)):
    ids=[i for i in range(len(edges)) if mask>>i&1]
    checked+=1
    witness={}
    for i in ids:
        w=next((a for b,a in cands[i] if b&mask==1<<i),None)
        if w is None: break
        witness[edges[i]]=w
    else:
        valid+=1; max_size=max(max_size,len(ids))
        E=sorted(witness)
        for a,b,c,d in E:
            for i,j in ((a,b),(a,c),(b,c)):
                assert sum(d==g[3] and i in g and j in g for g in E)==1
        bylabel=defaultdict(set)
        for e in E: bylabel[e[3]].add(e[:3])
        for B,C in combinations(bylabel.values(),2):
            for s,t in combinations(B&C,2): assert not set(s)&set(t)
        mult=Counter(e[:3] for e in E)
        for rep in (False,True):
            F=[e for e in E if (mult[e[:3]]>1)==rep]
            max_classes[rep]=max(max_classes[rep],len(F))
            for k in (1,2,3):
                G=trim(F,rep,k);trims+=1
                rows=matrix_rows(G,rep)
                codeg=Counter(p for row in rows for p in combinations(sorted(x for x,c in row),2))
                assert max(codeg.values(),default=0)<=(4 if rep else 2)
                degrees=Counter(p for row in rows for p,c in row)
                for e in G:
                    for i,j in combinations(range(4),2):
                        if rep and j!=3: continue
                        p=pair(e[i],e[j])
                        inc=sum(p[0] in g and p[1] in g for g in G)
                        assert degrees[p]>=inc>=k
                for g in G:
                    w=witness[g]
                    for row in rows:
                        assert sum(c*(w>>p[0]&1)*(w>>p[1]&1) for p,c in row)==0
                        rows_checked+=1
                    for a,b,c,d in G:
                        z=(w>>a&1)*(w>>b&1)*(1-(w>>d&1))
                        assert z==((a,b,c,d)==g)
                        unit_checked+=1
print('truth-table: 16 tuples passed')
print(f'nonempty 2x2x2x2 edge subsets: {checked}; conditional nonredundant: {valid}; max edges: {max_size}')
print(f'max singleton class: {max_classes[0]}; max repeated class: {max_classes[1]}')
print(f'trimming/class checks: {trims}; exact real-pair row evaluations: {rows_checked}; exact unit entries: {unit_checked}')
print('all checks passed')
