#!/usr/bin/env python3
"""Exact finite corroboration of the congruence and hypergraph counts.
The proofs in the manuscript do not depend on this enumeration.
"""
from itertools import combinations, product
from collections import Counter

def rank(vecs):
    basis={}
    for v in vecs:
        while v:
            i=v.bit_length()-1
            if i in basis: v^=basis[i]
            else:
                basis[i]=v
                break
    return len(basis)

def vectors(E):
    E=list(E)
    return [(1<<E[0])^(1<<x) for x in E[1:]]

def check_hypergraph(d,edges):
    t=len(edges); full=(1<<t)-1
    W=[vectors(E) for E in edges]
    dim=rank(v for Wi in W for v in Wi)
    subrank={S:rank(v for i,Wi in enumerate(W) if S>>i&1 for v in Wi)
             for S in range(full+1)}
    c=Counter()
    for a in range(1<<d):
        S=0
        for i,E in enumerate(edges):
            if len({a>>j&1 for j in E})>1: S|=1<<i
        c[S]+=1
    point=c[0]
    assert point==1<<(d-dim)
    assert all(v%point==0 for v in c.values())
    h={S:c[S]//point for S in range(full+1)}
    for S in range(full+1):
        expected=sum((-1)**T.bit_count() * (1<<(dim-subrank[(full^S)|T]))
                     for T in range(full+1) if T&S==T)
        assert h[S]==expected
    f_mult=all(bool(h[x|y])==bool(h[x] and h[y])
               for x in range(full+1) for y in range(full+1) if x&y==0)
    i_mult=all(h[x|y]==h[x]*h[y]
               for x in range(full+1) for y in range(full+1) if x&y==0)
    assert f_mult==all(subrank[full^(1<<i)]<dim for i in range(t))
    assert i_mult==(dim==sum(len(E)-1 for E in edges))
    return h

n=0
for d in range(2,6):
    avail=[E for k in range(2,d+1) for E in combinations(range(d),k)]
    # Repeated supports at distinct primes are allowed.
    from itertools import combinations_with_replacement
    for t in range(1,4):
        for E in combinations_with_replacement(avail,t):
            check_hypergraph(d,E); n+=1
print("Hypergraph rank/formula/multiplicativity equivalences PASS:",n,"cases")
for r in range(2,5):
    for t in range(2,5):
        edges=[tuple(range(r))+(r+i,) for i in range(t)]
        h=check_hypergraph(r+t,edges)
        assert all(v==1 for S,v in h.items() if S!=(1<<t)-1)
        assert h[(1<<t)-1]==1+((1<<(r-1))-1)*(1<<t)
print("Unbounded-defect shared/exclusive family PASS: 9 cases")

# Direct intersection calculation modulo 15 in the lattice example:
L={x for x in product(range(15),repeat=4)
   if x[0]%3==x[1]%3==x[2]%3 and x[0]%5==x[1]%5==x[3]%5}
counts=Counter(); CSLs={}
for eps in product((-1,1),repeat=4):
    R={tuple(e*z%15 for e,z in zip(eps,x)) for x in L}
    C=frozenset(L&R)
    assert len(L)%len(C)==0
    m=len(L)//len(C); counts[m]+=1
    CSLs.setdefault(m,set()).add(C)
point=counts[1]
assert len(L)==225 and point==2
assert {m:c//point for m,c in counts.items()}=={1:1,3:1,5:1,15:5}
assert {m:len(c) for m,c in CSLs.items()}=={1:1,3:1,5:1,15:1}
print("Modulo 15 explicit intersection PASS:",len(L),"lattice residues,",sum(counts.values()),"signs")
print("m f f_iso")
for m in sorted(counts): print(m,len(CSLs[m]),counts[m]//point)
