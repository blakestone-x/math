# Standard-library Python 3 finite diagnostics for selector and forest matching ranks.
from fractions import Fraction as F
from functools import lru_cache
def rank(rows):
    basis={}
    for row in rows:
        v=list(map(F,row))
        for i,b in sorted(basis.items()):
            a=v[i]
            if a: v=[x-a*y for x,y in zip(v,b)]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None: basis[j]=[x/v[j] for x in v]
    return len(basis)
def best(N,edges):
    adj=[0]*N
    for i,j in edges:
        adj[i]|=1<<j
        adj[j]|=1<<i
    @lru_cache(None)
    def nu(m):
        if not m: return 0
        a=m&-m
        i=a.bit_length()-1
        m^=a
        out=nu(m)
        b=adj[i]&m
        while b:
            x=b&-b
            out=max(out,1+nu(m^x))
            b^=x
        return out
    return nu((1<<N)-1)
for r in (8,9,10):
    totals={}
    for mask in range(1<<(r-2)):
        marks=[j for j in range(1,r-1) if mask>>(j-1)&1]
        cols=[[int(i in (j-1,j+1)) for i in range(r)] for j in marks]
        assert rank(cols)==len(marks)
        split=[-1]+marks+[r]
        nu=len(marks)+sum((b-a-1)//2 for a,b in zip(split,split[1:]))
        e=[(i,i+1) for i in range(r-1)]+[(j,r+p) for p,j in enumerate(marks)]
        assert best(r+len(marks),e)==nu
        k=(len(marks),nu)
        totals[k]=totals.get(k,0)+1
    print(r,len(totals),sum(totals.values()),max(n for _,n in totals))
