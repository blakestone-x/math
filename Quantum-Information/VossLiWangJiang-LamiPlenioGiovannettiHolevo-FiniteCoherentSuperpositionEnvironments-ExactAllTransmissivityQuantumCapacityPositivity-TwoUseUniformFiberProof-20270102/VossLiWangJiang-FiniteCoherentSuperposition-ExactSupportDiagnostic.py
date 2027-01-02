#!/usr/bin/env python3
"""Exact finite-coordinate checks for the coherent-superposition support proofs.

Uses rational coordinates, never Gram-matrix numerical orthogonality. For two
uses, project onto the direction w=(shortest,longest differences). We scale its
active coordinate by ||w|| and use an equivalent linear quotient for the
auxiliary labels; this preserves all exact label coincidences. Coefficients
are signed integers (normalization does not change either support).
"""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
import random

Z=(F(0),F(0))
def z(x): return tuple(F(a) for a in x)
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def conj(a): return (a[0],-a[1])
def scl(a,t): return (a[0]*t,a[1]*t)
def n2(a): return a[0]**2+a[1]**2
def vs(a,b): return tuple(sub(x,y) for x,y in zip(a,b))
def vn(a): return sum(map(n2,a))
def dot(a,b):
    s=Z
    for x,y in zip(a,b): s=add(s,mul(conj(x),y))
    return s
def aplus(a,b): return tuple(add(x,y) for x,y in zip(a,b))
def amin(a,b): return tuple(sub(x,y) for x,y in zip(a,b))
def ascale(a,k): return tuple(scl(x,k) for x in a)

def basis(vectors):
    piv={}
    for v in vectors:
        v={k:F(c) for k,c in v.items() if c}
        while v:
            i=min(v)
            if i not in piv:
                c=v[i]; piv[i]={j:x/c for j,x in v.items()}; break
            c=v[i]
            for j,x in piv[i].items():
                t=v.get(j,F(0))-c*x
                if t: v[j]=t
                elif j in v: del v[j]
    return piv

def contains(piv,i):
    v={i:F(1)}
    while v:
        i=min(v)
        if i not in piv: return False
        c=v[i]
        for j,x in piv[i].items():
            t=v.get(j,F(0))-c*x
            if t: v[j]=t
            elif j in v: del v[j]
    return True

def coeffs(fibers,D,k,cp):
    """Active labels as tuples of exact complex numbers; aux as quotient tuple."""
    D=sorted(D)
    d={x:(-1)**i*(i+1) for i,x in enumerate(D)}
    rows=defaultdict(lambda: defaultdict(int))
    counts=defaultdict(int)
    for g, A in fibers.items():
        for a in A:
            for delta in D:
                B=(aplus(a,ascale(delta,k)),g)
                C=(amin(a,delta),g)
                rows[B][C]+=d[delta]*cp[(a,g)]
                counts[B]+=1
    rnames={v:i for i,v in enumerate(sorted(rows))}
    cnames={v:i for i,v in enumerate(sorted({x for row in rows.values() for x in row}))}
    ri=[{cnames[c]:x for c,x in row.items() if x} for row in rows.values()]
    ci=[{} for _ in cnames]
    for B,row in rows.items():
        for C,x in row.items():
            if x: ci[cnames[C]][rnames[B]]=x
    rb=basis(ri); cb=basis(ci)
    return rows,counts,rb,cb,rnames,cnames

def check(S,k,twouse):
    s=len(S[0]); c={a:(-1)**i*(i+2) for i,a in enumerate(S)}
    if twouse:
        dif=[vs(a,b) for a in S for b in S if a!=b]
        dmin=min(dif,key=vn); dmax=max(dif,key=vn)
        w=dmin+dmax; ii=next(i for i,x in enumerate(w) if x!=Z)
        L2=vn(w)
        def label(v):
            a=(dot(w,v),)
            g=tuple(sub(mul(v[j],w[ii]),mul(v[ii],w[j])) for j in range(2*s) if j!=ii)
            return a,g
        fibers=defaultdict(list); cp={}
        for x,y in product(S,repeat=2):
            a,g=label(x+y); fibers[g].append(a); cp[(a,g)]=c[x]*c[y]
        for A in fibers.values():
            assert len(A)==len(set(A))
            assert all(vn(vs(a,b))==L2*L2 for a,b in product(A,repeat=2) if a!=b)
        assert any(len(A)>1 for A in fibers.values())
        D={vs(a,b) for A in fibers.values() for a,b in product(A,repeat=2)}
    else:
        g=(); fibers={g:S}; cp={(a,g):x for a,x in c.items()}
        D={vs(a,b) for a,b in product(S,repeat=2)}
    rows,counts,rb,cb,rnames,cnames=coeffs(fibers,D,k,cp)
    assert all(contains(rb,cnames[(a,g)]) for g,A in fibers.items() for a in A)
    bad=0
    for g,A in fibers.items():
        if len(A)<2: continue
        for a in A:
            assert counts[(a,g)]==1
            b=next(x for x in A if x!=a)
            delta=vs(b,a)
            B=(aplus(b,ascale(delta,k)),g)
            assert counts[B]==1 and set(rows[B])=={(a,g)}
            assert not contains(cb,rnames[(a,g)])
            bad+=1
    assert bad
    return len(rows),len(cnames),len(rb),len(cb),bad

def S1(items): return tuple((z(a),) for a in items)
examples=[
 S1([(0,0),(1,0)]),
 S1([(0,0),(1,0),(2,0),(3,0)]),
 S1([(0,0),(1,0),(3,0),(8,0)]),
 S1([(0,0),(1,0),(0,1),(2,2)]),
 tuple(tuple(z(a) for a in p) for p in [((0,0),(0,0)),((1,0),(0,0)),((0,0),(0,2)),((1,1),(3,1))])
]
ks=[F(1,50),F(1,3),F(1,2),F(2,3),F(3,4),F(4,3),F(2),F(3),F(19)]
cases=0
for S in examples:
    for k in ks:
        B,C,rb,cb,bad=check(S,k,True)
        cases+=1
# One-use equidistant: a pair, including every exact collision below balance.
for k in ks:
    check(examples[0],k,False); cases+=1
# One-use generic: choose large rational k avoiding the finite collision set.
for S in examples[1:]:
    k=F(123,1009)
    check(S,k,False); cases+=1
print("PASS",cases,"exact rational coefficient-space support cases")
