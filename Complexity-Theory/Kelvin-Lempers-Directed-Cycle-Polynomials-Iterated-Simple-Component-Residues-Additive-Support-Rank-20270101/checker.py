"""Exact support and SCC factor checks for directed graph determinant.
Lower bound is analytical, not inferred from finite tests."""
from random import Random
from itertools import permutations
import sympy as s
rng=Random(20270101)
def components(n,edges):
    R=[[i==j for j in range(n)]for i in range(n)]
    for i,j in edges:R[i][j]=True
    for k in range(n):
        for i in range(n):
            for j in range(n):R[i][j]|=R[i][k] and R[k][j]
    out=[];left=set(range(n))
    while left:
        i=min(left);c={j for j in left if R[i][j] and R[j][i]}
        out.append(c);left-=c
    return out,R

def detpoly(n,edges,variables):
    A=s.eye(n)
    for (i,j),x in zip(edges,variables):A[i,j]-=x
    return s.expand(A.det(method='berkowitz'))
# Verify symbolic support incl loops/parallel edges and exact SCC product.
tests=ranktests=acyclic=parallel=0
for n in range(1,5):
    all_edges=[(i,j)for i in range(n)for j in range(n)]
    graphs=[]
    if n<=2:
        for mask in range(1<<len(all_edges)):
            graphs.append([e for k,e in enumerate(all_edges)if mask>>k&1])
    else:
        for k in range(35):graphs.append([e for e in all_edges if rng.randrange(3)==0])
    for edges in graphs:
        if edges and tests%7==0:edges=edges+[edges[0]];parallel+=1
        vars=list(s.symbols("x0:"+str(len(edges))))
        comps,R=components(n,edges)
        f=detpoly(n,edges,vars)
        actual_edges={k for k,(i,j) in enumerate(edges)if i==j or R[j][i]}
        factors=[]
        for comp in comps:
            idx={i:k for k,i in enumerate(sorted(comp))}
            ee=[(idx[i],idx[j])for i,j in edges if i in comp and j in comp]
            vv=[v for v,(i,j) in zip(vars,edges)if i in comp and j in comp]
            factors.append(detpoly(len(comp),ee,vv))
        assert s.expand(f-s.prod(factors))==0
        assert {k for k,v in enumerate(vars) if v in f.free_symbols}==actual_edges
        tests+=1
        if not actual_edges:
            assert f==1;acyclic+=1;continue
        cyclic_comps=[c for c in comps if len(c)>1 or any(i==j and i in c for i,j in edges)]
        cyc_vertices=sum(len(c)for c in cyclic_comps)
        h=len(actual_edges)-cyc_vertices+len(cyclic_comps)
        p=s.Poly(f,*vars)
        supp=p.monoms()
        assert all(max(e,default=0)<=1 for e in supp)
        assert all(abs(c)==1 for c in p.coeffs())
        assert s.Matrix(supp).rank()==h
        ranktests+=1
print("PASS",tests,"symbolic SCC product/edge-support checks;",ranktests,"circulation ranks;",acyclic,"acyclic cases;",parallel,"parallel-edge cases.")
