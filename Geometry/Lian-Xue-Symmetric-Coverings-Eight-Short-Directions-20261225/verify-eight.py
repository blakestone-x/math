#!/usr/bin/env python3
"""Finite, exact verification for the eight-direction Kuhn covering theorem.
No external dependencies; coordinates are integers and ranks use Fraction.
"""
from itertools import combinations, permutations, product
from fractions import Fraction

ZERO = (0, 0, 0)
E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
T = tuple([ZERO] + E)
MISSING_PARITY = (1, 1, 1)

def add(x, y): return tuple(a+b for a,b in zip(x,y))
def sub(x, y): return tuple(a-b for a,b in zip(x,y))
def neg(x): return tuple(-a for a in x)
def canon(x): return min(x, neg(x))
def parity(x): return tuple(a%2 for a in x)
def normalize(ps):
    """Translation class, orientation by lexicographic increasing vertices."""
    p0=min(ps)
    return tuple(sorted(sub(p,p0) for p in ps))
def directions(ps):
    return {canon(sub(x,y)) for x,y in combinations(ps,2)}
def signed(S): return set(S) | {neg(s) for s in S}
def determinant(ps):
    a,b,c=(sub(p,ps[0]) for p in ps[1:])
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def tetrahedra(S):
    return {normalize(ps) for q in combinations(signed(S),3)
            for ps in [(ZERO, *q)] if directions(ps)<=S}
def candidate_apices(F,S):
    return {add(p,v) for p in F for v in signed(S)}-set(F)
def rank(rows, n):
    A=[list(map(Fraction,row)) for row in rows]
    r=0
    for j in range(n):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]
        t=A[r][j]
        A[r]=[x/t for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]:
                q=A[k][j]
                A[k]=[x-q*y for x,y in zip(A[k],A[r])]
        r+=1
    return r

def kuhn_families(S):
    fam=set()
    for B in combinations(sorted(signed(S)),3):
        if abs(determinant((ZERO,*B)))!=1: continue
        fs=set()
        for p in permutations(B):
            pts=(ZERO,p[0],add(p[0],p[1]),add(add(p[0],p[1]),p[2]))
            if not directions(pts)<=S: break
            fs.add(normalize(pts))
        else:
            assert len(fs)==6
            fam.add(frozenset(fs))
    return fam

def case_sets():
    S0=directions(T)
    cases=set()
    standard=set()
    # Initial apex of another nondegenerate tetrahedron sharing one face.
    # Three apex-edge directions are distinct; with at most two new directions,
    # at least one is in S0, so this is an exhaustive finite list.
    for F in combinations(T,3):
        for x in candidate_apices(F,S0)-set(T):
            if determinant((*F,x))==0: continue
            D=directions((*F,x))-S0
            if len(D)>2: continue
            assert D, (F,x)
            # Global 7 nonzero parity classes and at most 8 directions imply
            # any two extra directions must include the missing parity.
            if len(D)==2 and MISSING_PARITY in map(parity,D):
                cases.add(frozenset(S0|D))
            if len(D)==1 and MISSING_PARITY in map(parity,D):
                standard.add(frozenset(S0|D))
            # A single new direction which is not the missing parity is only
            # possible for degenerate tetrahedra (already excluded).
            if len(D)==1: assert MISSING_PARITY in map(parity,D)
    assert len(cases)==12 and len(standard)==3
    # In the seven-direction case check every tetrahedron is a member of
    # one standard Kuhn family. If another face-connected support tetrahedron
    # leaves this set, its new apex has an old edge, and precisely one extra
    # direction is needed.
    for SF in standard:
        S=set(SF)
        ts=tetrahedra(S)
        assert len(ts)==6 and kuhn_families(S)=={frozenset(ts)}
        for tet in ts:
            for F in combinations(tet,3):
                for x in candidate_apices(F,S)-set(tet):
                    # Include even degenerate possibilities, a harmless superset.
                    D=directions((*F,x))-S
                    if len(D)==1: cases.add(frozenset(S|D))
        cases.add(SF)
    assert len(cases)==54
    return cases

def verify(S):
    ts=sorted(tetrahedra(S))
    fs=sorted({normalize(F) for t in ts for F in combinations(t,3)})
    fi={f:i for i,f in enumerate(fs)}
    ti={t:i for i,t in enumerate(ts)}
    n=len(ts)
    M=[[0]*n for _ in range(len(fs)+n)]
    d=[determinant(t) for t in ts]
    for j,t in enumerate(ts):
        for k in range(4):
            M[fi[normalize(t[:k]+t[k+1:])]][j]+=(-1)**k
        M[len(fs)+j][j]+=1
        M[len(fs)+j][ti[normalize([neg(x) for x in t])]]+=1
    # Boundary = 0; reflection reverses the order of 4 vertices, even sign.
    # Antisymmetry is therefore expressed by the final n equations.
    r=rank(M,n)
    if rank(M+[d],n)==r:
        return n-r,0
    fam=kuhn_families(S)
    assert fam
    tests=0
    # If a chain lacks a full family, choose at least one absent tetrahedron
    # from each feasible family. Zero these columns; degree must then vanish
    # on the kernel exactly when appending the degree row preserves rank.
    for omitted in {frozenset(q) for q in product(*fam)}:
        inds=[j for j,t in enumerate(ts) if t not in omitted]
        A=[[row[j] for j in inds] for row in M]
        dd=[d[j] for j in inds]
        assert rank(A+[dd],len(inds))==rank(A,len(inds)), (S,omitted)
        tests+=1
    return n-r,tests

def main():
    hist={}
    tests=0
    cases=case_sets()
    for S in cases:
        nul,ct=verify(set(S)); hist[nul]=hist.get(nul,0)+1; tests+=ct
    assert hist=={1:39,2:15},hist
    print("PASS: 12 initial eight-direction sets; 3 standard seven-direction sets.")
    print("PASS: all 54 finite direction sets, exact rational rank.")
    print("Antisymmetric cycle nullities:",dict(sorted(hist.items())))
    print("Omitted-family rank tests:",tests)

if __name__=="__main__": main()
