"""Exact path support-rank and determinant upper checks for finite DAGs.
The analytical theorem proves the lower bound; checks are not a proof of it."""
from itertools import combinations
from random import Random
import sympy as sp
r=Random(20270101)

def paths(n, edges):
    adj=[[] for _ in range(n)]
    for k,(a,b) in enumerate(edges):adj[a].append((b,k))
    out=[]
    def visit(v,p):
        if v==n-1:out.append(p);return
        for w,k in adj[v]:visit(w,p+[k])
    visit(0,[])
    return out

def pencil(n,edges,vals,c):
    M=sp.eye(n-1);M[0,0]=c
    for (a,b),v in zip(edges,vals):
        if a==0 and b==n-1:M[0,0]+=v
        elif a==0:M[0,b]-=v
        elif b==n-1:M[a,0]+=v
        else:M[a,b]-=v
    return M

checks=identities=evals=parallel=0
for n in range(2,7):
    universe=list(combinations(range(n),2))
    masks=range(1,1<<len(universe)) if n<=5 else r.sample(range(1,1<<len(universe)),300)
    for mask in masks:
        edges=[e for k,e in enumerate(universe) if mask>>k&1]
        p=paths(n,edges);active={k for row in p for k in row}
        if len(active)!=len(edges) or {v for e in edges for v in e}!=set(range(n)):continue
        # occasional parallel edges are separate variables.
        if checks%7==0:
            edges=edges+[edges[0]];p=paths(n,edges);parallel+=1
        E=len(edges)
        supports=[[int(i in row) for i in range(E)] for row in p]
        assert sp.Matrix(supports).rank()==E-n+2
        checks+=1
        if n<=4:
            vals=list(sp.symbols("x0:"+str(E)))
            f=sum(sp.prod(vals[i] for i in row) for row in p)
            assert sp.expand(pencil(n,edges,vals,1).det(method='berkowitz')-f-1)==0
            identities+=1
        for mod in (2,3,5):
            vals=[r.randrange(mod) for _ in edges];c=mod-1
            f=sum(sp.prod(vals[i] for i in row) for row in p)
            assert (int(pencil(n,edges,vals,c).det())-f-c)%mod==0
            evals+=1
print("PASS:",checks,"exact path support ranks,",parallel,"with explicit parallel edges,",identities,"symbolic determinants,",evals,"prime-field evaluations")
