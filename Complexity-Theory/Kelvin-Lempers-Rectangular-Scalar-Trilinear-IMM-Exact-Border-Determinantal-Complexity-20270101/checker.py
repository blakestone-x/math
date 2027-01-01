"""Exact IMM layered cut and determinant-upper diagnostics; not a proof of lower bound."""
from itertools import combinations
import sympy as s
from random import Random
rng=Random(20270101)
def path_support(a,b):
    return [frozenset([('u',i),('M',i,j),('v',j)]) for i in range(a) for j in range(b)]
def cuts(a,b):
    out=set()
    for mask in range(1<<a):
        I={i for i in range(a) if mask>>i&1}
        out.add(frozenset([('u',i) for i in range(a) if i not in I]+[('M',i,j) for i in I for j in range(b)]))
    for mask in range(1<<b):
        J={j for j in range(b) if mask>>j&1}
        out.add(frozenset([('M',i,j) for i in range(a) for j in range(b) if j not in J]+[('v',j) for j in J]))
    return list(out)
nc=npair=ntriple=neval=0
for a in range(2,8):
    for b in range(2,8):
        S=path_support(a,b);C=cuts(a,b)
        assert all(all(len(x&y)==1 for y in S) for x in C)
        nc+=len(C)
        if min(a,b)>=3:
            budget=a*b
            for x,y in combinations(C,2):
                if not x&y and len(x)+len(y)-2<=budget:
                    assert frozenset(('u',i) for i in range(a)) in (x,y) or frozenset(('v',j) for j in range(b)) in (x,y)
                    npair+=1
        if min(a,b)==2 and max(a,b)>=3:
            for x,y,z in combinations(C,3):
                if not(x&y or x&z or y&z):
                    assert len(x)+len(y)+len(z)-3>a*b+1
                    ntriple+=1

def matrix(a,b,u,M,v):
    if a>b:return matrix(b,a,v,M.T,u)
    if a>=3:
        return s.BlockMatrix([[s.zeros(1),u.T,s.zeros(1,b)],
                              [s.zeros(a,1),s.eye(a),-M],
                              [-v,s.zeros(b,a),s.eye(b)]]).as_explicit()
    if a==2 and b>=3:
        return s.BlockMatrix([[s.Matrix([[u[0],-u[1]],[0,0]]),s.Matrix([[0]*b,list(v)])],
                             [s.Matrix([[-M[1,j],-M[0,j]] for j in range(b)]),s.eye(b)]]).as_explicit()
    if a==2 and b==2:
        return s.BlockMatrix([[-M.T.adjugate(),u],[v.T,s.zeros(1)]]).as_explicit()
    # a==1, sum of b disjoint products.
    if b==1:return s.diag(u[0],M[0,0],v[0])
    if b==2:return s.diag(u[0],s.Matrix([[M[0,0],-M[0,1]],[v[1],v[0]]]))
    # Schur closure of sum row products, plus independent gate.
    return s.diag(u[0],s.BlockMatrix([[s.zeros(1),M],[-v,s.eye(b)]]).as_explicit())
for a in range(1,6):
    for b in range(1,6):
        size=a+b+1 if min(a,b)>=3 else max(a,b)+2 if max(a,b)>=3 else 3
        for p in (2,3,5,7):
            for _ in range(3):
                u=s.Matrix([rng.randrange(p)for i in range(a)])
                v=s.Matrix([rng.randrange(p)for j in range(b)])
                M=s.Matrix(a,b,[rng.randrange(p)for i in range(a*b)])
                D=matrix(a,b,u,M,v)
                assert D.rows==size,(a,b,D.rows,size)
                assert (int(D.det())-int((u.T*M*v)[0]))%p==0,(a,b,p)
                neval+=1
print("PASS",nc,"explicit balanced cuts;",npair,"budget-feasible mixed pairs;",ntriple,"same-type-containing disjoint triples;",neval,"prime-field determinant upper evaluations.")
