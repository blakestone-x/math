#!/usr/bin/env python3
"""Finite diagnostics for the fixed-coordinate codim-2 grid obstruction.

These exact computations are examples, not proofs of the universal
nonextension statement or the reflexive-hull criterion.
"""
from math import factorial
from itertools import product

def poly_mul(a,b,p,limit=None):
    out={}
    for e,c in a.items():
        for f,d in b.items():
            g=e+f
            if limit is None or g<limit:
                out[g]=(out.get(g,0)+c*d)%p
    return {e:c for e,c in out.items() if c}

def poly_pow(a,n,p,limit=None):
    out={0:1}
    for _ in range(n):
        out=poly_mul(out,a,p,limit)
    return out

def rank(columns,p):
    piv={}
    for col in columns:
        v=[x%p for x in col]
        for i,x in enumerate(v):
            if not x:
                continue
            if i in piv:
                v=[(a-x*b)%p for a,b in zip(v,piv[i])]
            else:
                inv=pow(x,-1,p)
                piv[i]=[(inv*a)%p for a in v]
                break
    return len(piv)

def vec_add(x,y,p):
    return [(a+b)%p for a,b in zip(x,y)]

def finite_graph_test(p,m):
    mons=[(a,b,c) for a,b,c in product(range(m),repeat=3)
          if a+b+c<m]
    pos={xyz:i for i,xyz in enumerate(mons)}
    D=len(mons)
    f={factorial(n):1 for n in range(1,m+1) if factorial(n)<m}
    def basis(a,b,c):
        out=[0]*D
        if a+b+c<m:
            out[pos[(a,b,c)]]=1
        return out
    def eval_monomial(a,b,c):
        if a:
            return [0]*m
        pol=poly_mul(poly_pow(f,b,p,m),{c:1},p,m)
        return [pol.get(i,0) for i in range(m)]
    evcols=[eval_monomial(*xyz) for xyz in mons]
    evrank=rank(evcols,p)
    assert evrank==m                      # z^i maps to z^i
    def image(v):
        return [sum(v[j]*evcols[j][i] for j in range(D))%p
                for i in range(m)]
    cols=[]
    ucols=[]
    for a,b,c in mons:
        uv=basis(a+1,b,c)
        yy=basis(a,b+1,c)
        for exponent,coef in f.items():
            if a+b+c+exponent<m:
                at=pos[(a,b,c+exponent)]
                yy[at]=(yy[at]-coef)%p
        ucols.append(uv)
        cols.extend([uv,yy])
    assert all(not any(image(v)) for v in cols)
    irank=rank(cols,p)
    assert irank==D-m                     # exact I_m kernel
    def in_u(v):
        return rank(ucols+[v],p)==rank(ucols,p)
    def in_i(v):
        return not any(image(v))          # exact by rank above
    def mul(v,w):
        out=[0]*D
        for i,c in enumerate(v):
            if not c: continue
            a,b,d=mons[i]
            for j,e in enumerate(w):
                if not e: continue
                A,B,C=mons[j]
                h=(a+A,b+B,d+C)
                if h in pos:
                    out[pos[h]]=(out[pos[h]]+c*e)%p
        return out
    one=basis(0,0,0)
    u=basis(1,0,0)
    yf=basis(0,1,0)
    for exponent,c in f.items():
        yf[pos[(0,0,exponent)]]=(yf[pos[(0,0,exponent)]]-c)%p
    # R_m-algebra generators of the two matrices' slots.
    gens=[(0,0,one),(1,1,one),(0,1,u),(1,0,u),(1,0,yf)]
    tests=0
    for i,j,v in gens:
        for J,k,w in gens:
            tests+=1
            if j!=J: continue
            vw=mul(v,w)
            if i==0 and k==1:
                assert in_u(vw)
            if i==1 and k==0:
                assert in_i(vw)
    # z^{m-1} survives in the quotient at every truncated level.
    assert image(basis(0,0,m-1))[m-1]==1
    # On each truncated quotient, I_m is precisely the annihilator
    # because a scalar annihilates A/I_m iff it kills the class of 1.
    return D,irank,tests

def graph_nonrelation_test(p,bound):
    N=bound+2
    D=factorial(N)
    cutoff=factorial(N+1)
    f={factorial(n):1 for n in range(1,N+1)}
    leading=set()
    tests=0
    for b in range(bound+1):
        fb=poly_pow(f,b,p,cutoff)
        for a in range(bound+1):
            pol=poly_mul(fb,{a:1},p,cutoff)
            assert pol
            lead=max(pol)
            assert lead==a+b*D and lead<cutoff
            assert pol[lead]==1
            assert lead not in leading
            leading.add(lead)
            tests+=1
    return tests

total_mons=total_matrix=total_relations=0
for p in (2,3,5):
    for m in (3,4,5,6,7):
        D,irank,tests=finite_graph_test(p,m)
        print(f"p={p} truncation={m} dimension={D} kernel_rank={irank} matrix_pairs={tests} PASS")
        total_mons+=D
        total_matrix+=tests
    for b in (1,2,3,4):
        checks=graph_nonrelation_test(p,b)
        print(f"p={p} polynomial_bidegree_bound={b} distinct_leading_terms={checks} PASS")
        total_relations+=checks
print(f"PASS: {total_mons} monomials; {total_matrix} matrix generator pairs; {total_relations} finite nonrelation checks.")
