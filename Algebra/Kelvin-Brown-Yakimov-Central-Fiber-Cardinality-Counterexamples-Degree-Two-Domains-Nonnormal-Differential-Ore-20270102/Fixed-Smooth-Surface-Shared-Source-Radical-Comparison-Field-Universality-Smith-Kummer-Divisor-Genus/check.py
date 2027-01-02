#!/usr/bin/env python3
"""Exact finite diagnostic for degree-n mapping-cylinder Moore complexes.
No finite computation is used as a substitute for the general theorem.
"""
from itertools import combinations, product
from collections import Counter
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form
import json

def moore(n, offset=0):
    # mapping cylinder of winding-n cycle onto a triangle + cone on domain
    t=list(range(offset,offset+3))
    s=list(range(offset+3,offset+3+3*n))
    c=offset+3+3*n
    F=[]
    for i,a in enumerate(s):
        b=s[(i+1)%len(s)]
        j=i%3
        F += [tuple(sorted((a,b,t[(j+1)%3]))),
              tuple(sorted((a,t[j],t[(j+1)%3]))),
              tuple(sorted((c,a,b)))]
    assert len(set(F))==9*n
    return sorted(set(F)), c+1

def complex_for(ns):
    F=[]; off=0
    for n in ns:
        f,off=moore(n,off); F.extend(f)
    return sorted(F)

def data(F):
    V=sorted({a for f in F for a in f})
    E=sorted({e for f in F for e in combinations(f,2)})
    return V,E,F

def cycle_projection(V,E,F):
    parent={v:v for v in V}
    def root(v):
        while parent[v]!=v: v=parent[v]
        return v
    non=[]
    for a,b in E:
        x,y=root(a),root(b)
        if x==y: non.append((a,b))
        else: parent[x]=y
    # Coefficients of oriented cycle on edges outside spanning forest
    def boundary(f):
        a,b,c=f
        return {(b,c):1,(a,c):-1,(a,b):1}
    B=[boundary(f) for f in F]
    return Matrix([[b.get(e,0) for b in B] for e in non]),len({root(v) for v in V})

def torsion(M):
    D=smith_normal_form(M,domain=ZZ)
    d=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return [x for x in d if x>1],len(d)

def bary(F):
    V,E,F=data(F)
    A=[(0,a) for a in V]; B=[(1,e) for e in E]; C=[(2,f) for f in F]
    T=[((0,a),(1,e),(2,f)) for f in F for e in combinations(f,2) for a in e]
    E2=sorted({e for t in T for e in combinations(t,2)})
    return A,B,C,E2,sorted(T)

def normalize_diag(ns):
    return torsion(Matrix.diag(*ns))[0]

rows=[]
for ns in [[2],[3],[4],[5],[6],[7],[2,2],[2,3],[3,4]]:
    F=complex_for(ns); V,E,F=data(F)
    M,c=cycle_projection(V,E,F); t,r=torsion(M)
    assert t==normalize_diag(ns) and r==len(F)
    A,B,C,E2,T=bary(F)
    # Direct test of barycentric comparison face, all complete tripartite triples
    active=0; costs=Counter()
    for va,eb,fc in product(A,B,C):
        a,e,f=va[1],eb[1],fc[1]
        v=(1 if a in e else 3)+(1 if set(e)<=set(f) else 3)-(2 if a in f else 1)
        assert v>=0 and (v==0)==(a in e and set(e)<=set(f))
        costs[v]+=1
        active+=v==0
    assert active==len(T)
    # Independent Smith on boundary of selected small barycentric cases
    if sum(ns)<=4:
        M2,c2=cycle_projection(A+B+C,E2,T)
        t2,r2=torsion(M2)
        assert t2==t and r2==len(T) and c2==c
    else:t2=None
    rows.append(dict(ns=ns,original=(len(V),len(E),len(F)),torsion=t,
        labels=(len(A),len(B),len(C)),active=active,all_triples=sum(costs.values()),
        barycentric_smith=t2))
print(json.dumps(rows,indent=2))
