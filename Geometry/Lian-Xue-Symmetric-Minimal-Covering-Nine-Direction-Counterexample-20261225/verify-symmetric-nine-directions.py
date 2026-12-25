#!/usr/bin/env python3
"""Exact integer certificates for a symmetric Z^3 covering with no Kuhn family."""
from itertools import combinations, permutations, product
from collections import Counter
from math import gcd
ZERO=(0,0,0)
T=[
 ((0,0,0),(0,0,1),(0,1,-1),(1,0,0)),
 ((0,0,0),(0,1,-2),(0,1,-1),(1,0,-1)),
 ((0,0,0),(0,1,-1),(0,1,0),(1,0,0)),
 ((0,0,0),(0,1,-1),(0,1,0),(1,1,-1)),
 ((0,0,0),(0,1,-1),(1,0,-1),(1,1,-1)),
]
C=[(8,5,-1),(5,10,-20),(5,11,-5),(5,14,-7),(10,9,-14)]
Q=[1,-1,1,-1,1]
D=20
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def neg(x): return tuple(-a for a in x)
def mul(k,x): return tuple(k*a for a in x)
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def cross(x,y): return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def det(t): return dot(sub(t[1],t[0]),cross(sub(t[2],t[0]),sub(t[3],t[0])))
def can(x): return min(x,neg(x))
def normalize(pts): return tuple(sorted(sub(p,min(pts)) for p in pts))
def dirs(pts): return {can(sub(x,y)) for x,y in combinations(pts,2)}
def parity(seq): return (-1)**sum(seq[i]>seq[j] for i in range(len(seq)) for j in range(i+1,len(seq)))
def key(pts):
    # Oriented simplex, periodic modulo translations by 20Z^3.
    # Repeated vertices yield zero.
    if len(set(pts))<len(pts): return None,0
    pairs=sorted(enumerate(pts),key=lambda p:p[1])
    sign=parity([i for i,_ in pairs])
    shift=tuple(D*(a//D) for a in pairs[0][1])
    return tuple(sub(p,shift) for _,p in pairs),sign

V={sub(mul(D,v),c) for t,c in zip(T,C) for v in t}
V|={neg(v) for v in V}
assert len(V)==40
# K=conv(V)/20, clearly symmetric and contains a full-dimensional tetrahedron.
assert all(abs(det(t))==1 for t in T)

def cover_certificate():
    # Each 3-simplex in entries is a lattice tetrahedron in lex orientation.
    entries=[]
    for t,c,q in zip(T,C,Q):
        entries.append((t,c,q))
        nt=sorted(map(neg,t)); p0=nt[0]
        entries.append((normalize(nt),sub(neg(c),mul(D,p0)),-q))
    old=Counter()
    for t,c,q in entries:
        for i in range(4):
            old[normalize(t[:i]+t[i+1:])]+=(-1)**i*q
    assert not any(old.values())
    assert sum(det(t)*q for t,c,q in entries)==-6
    # For each nonempty face class select scaled common center from the first
    # incident tetrahedron (both orientations). Translation-equivariant choice.
    center={}
    for t,c,q in entries:
        for j in range(1,5):
            for F in combinations(t,j):
                center.setdefault(normalize(F),sub(c,mul(D,min(F))))
    image=Counter()
    cells=0
    for t,c,q in entries:
        for order in permutations(range(4)):
            pts=[]
            for i in range(1,5):
                F=[t[j] for j in order[:i]]
                pt=add(center[normalize(F)],mul(D,min(F)))
                pts.append(pt)
                # Actual inclusion: each image vertex minus one common
                # lattice center is a generator of 20K. By convexity the
                # whole image tetrahedron is contained in 20K+20*t[order[0]].
                assert sub(pt,mul(D,t[order[0]])) in V
            cells+=1
            a,s=key(pts)
            if s: image[a]+=q*parity(order)*s
    boundary=Counter()
    for t,q in image.items():
        if not q: continue
        for i in range(4):
            f,s=key(t[:i]+t[i+1:])
            if s: boundary[f]+=(-1)**i*q*s
    assert not any(boundary.values())
    degree=sum(det(t)*q for t,q in image.items())
    assert len(center)==40 and cells==240
    assert sum(q!=0 for q in image.values())==64
    assert degree==-6*D**3
    print("PASS actual covering certificate: 240 small cells, 64 nonzero image classes, closed periodic chain. Signed volume = -1.")

def support_rows():
    # All generated rows are VALID supporting inequalities; no hull-library
    # completeness assumption is needed for the exclusion argument.
    rows=set()
    for u,v,w in combinations(sorted(V),3):
        n=cross(sub(v,u),sub(w,u))
        if n==ZERO: continue
        h=dot(n,u); ds=[dot(n,x) for x in V]
        if max(ds)<=h: pass
        elif min(ds)>=h: n=neg(n); h=-h
        else: continue
        g=gcd(*n,h)
        rows.add((*[a//g for a in n],h//g))
    assert len(rows)==40
    assert all(dot(row[:3],v)<=row[3] for row in rows for v in V)
    return rows

def kuhn_certificate():
    rows=support_rows()
    # 2K=K-K; coordinate bounds are twice generator maxima / 20.
    bound=[2*max(abs(v[i]) for v in V)//D for i in range(3)]
    S={can(z) for z in product(*(range(-b,b+1) for b in bound))
       if z!=ZERO and all((D//2)*dot(row[:3],z)<=row[3] for row in rows)}
    expected={(-1,-1,1),(-1,0,0),(-1,0,1),(-1,1,-1),(-1,1,0),
              (0,-1,0),(0,-1,1),(0,-1,2),(0,0,-1)}
    # Upper bound uses valid supporting rows above; lower bound is exact
    # because each direction is realized by a difference within one of T_i.
    assert S==expected==set().union(*(dirs(t) for t in T))
    signed=S|{neg(s) for s in S}
    fam=set()
    for B in combinations(sorted(signed),3):
        if abs(det((ZERO,*B)))!=1: continue
        ts=set()
        for x,y,z in permutations(B):
            t=(ZERO,x,add(x,y),add(add(x,y),z))
            if not dirs(t)<=S: break
            ts.add(normalize(t))
        else:
            assert len(ts)==6
            fam.add(frozenset(ts))
    assert len(fam)==3
    # Farkas certificates: if U+t subset K then for every valid row n·y≤h
    # on 20K we have n·(20t) ≤ h−20 max_{u∈U}n·u.
    # Positive integer weights cancel coefficients of the translation and
    # sum the RHS to a strict negative integer.
    forb=[
     (((0,0,0),(0,0,1),(1,-1,1),(1,0,0)),
      [((-341,-185,-215,4155),49379),((2,11,10,139),2021605),
       ((13,20,-5,380),721833),((41,-331,-72,3925),83200)],-4168200),
     (((0,0,0),(0,0,1),(0,1,0),(1,0,0)),
      [((-179,-335,-305,3645),163),((-17,155,40,1805),396),
       ((0,-1,5,110),6775),((1,0,0,15),35909)],-30480)
    ]
    for t,cert,target in forb:
        assert all(row in rows and weight>0 for row,weight in cert)
        assert all(sum(weight*row[j] for row,weight in cert)==0 for j in range(3))
        rhs=sum(weight*(row[3]-D*max(dot(row[:3],p) for p in t))
                for row,weight in cert)
        assert rhs==target<0
    assert all(any(normalize(t) in f for t,cert,target in forb) for f in fam)
    print("PASS 19 total lattice points in K-K, 3 possible Kuhn families, all excluded by exact Farkas certificates.")

if __name__=="__main__":
    cover_certificate()
    kuhn_certificate()
