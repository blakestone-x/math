#!/usr/bin/env python3
"""Shifted-reflection AP4: necessary exact finite phase ledger."""
from collections import Counter, defaultdict
from math import comb, lcm
from functools import lru_cache
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

P,t=ring('t', QQ)
T=(1+t*t)**4
def trig(k):
    q=abs(k)
    a,b=P.one,P.zero
    for _ in range(q):
        a,b=(1-t*t)*a-2*t*b,2*t*a+(1-t*t)*b
    D=(1+t*t)**(4-q)
    return a*D,b*D if k>=0 else -b*D
SS=[trig(k)[1] for k in (-4,-2,0,2,4)]
CC=[trig(k)[0] for k in (-4,-2,0,2,4)]
sz=[4*trig(k)[1]**2 for k in (1,2,3)]+[T*T]
rbound=sp.Rational(33,500)
factors={}
def possible(f):
    """Descartes on t=33*x/(500*(1+x)); overinclusive across the open interval."""
    key=tuple(sorted(f.terms()))
    if key not in factors:
        d=f.degree()
        c=[0]*(d+1)
        for (i,),a in f.items():
            c[i]=a
        l=lcm(*[int(getattr(a,"denominator",1)) for a in c])
        v=[int(a*l)*33**i*500**(d-i) for i,a in enumerate(c)]
        q=[sum(v[i]*comb(d-i,j-i) for i in range(j+1)) for j in range(d+1)]
        factors[key]=min(q)<0<max(q)
    return factors[key]
@lru_cache(maxsize=65536)
def clean(g):
    for p in (t,1+t*t,1-t,1+t):
        while g and not g.rem(p): g=g.exquo(p)
    return g
def nonzero_factors(g):
    if not g or g.degree()<=0 or not possible(g): return []
    return [f for f,_ in g.factor_list()[1] if f!=t and f!=1+t*t and possible(f)]

HITS=[(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,1),(2,2),(3,2),(4,3)]

def oldeq(k,j,Num,Den):
    # h=N/D. D nonzero in the open phase interval.
    return (5*T*T/4+SS[k]*T-sz[j])*Den*Den+T*T*Num*Num-2*CC[k]*T*Num*Den

def relevant(g):
    g=clean(g)
    assert g
    ans=[]
    for f in nonzero_factors(g):
        # Use exact Sturm counting after the safe quick Descartes gate.
        if sp.Poly(f.as_expr()).count_roots(0,rbound):
            ans.append(f.monic())
    return ans

def h_2old():
    roots=defaultdict(set)
    rows=0
    for k,j in HITS:
        for l,m in HITS:
            if not (k<l and j<m):
                continue
            rows+=1
            W=sz[j]-sz[m]+(SS[l]-SS[k])*T
            E=2*(CC[l]-CC[k])*T
            g=W if not E else oldeq(k,j,W,E)
            for f in relevant(g):
                roots[f].add((k,j,l,m))
    return rows,roots

def h_1old():
    roots=defaultdict(set)
    rows=0
    for k,j in HITS:
        for m in (1,2):
            # h=(1+S_m+sin gamma_k-S_j)/(2 cos gamma_k).
            Num=T*T+sz[m]+SS[k]*T-sz[j]
            Den=2*CC[k]*T
            g=T*T*Num*Num-(sz[m]-T*T/4)*Den*Den
            rows+=1
            for f in relevant(g): roots[f].add((k,j,'old',m))
        for l in range(5):
            if l==k: continue
            Num=T+SS[l]
            Den=2*CC[l]
            g=oldeq(k,j,Num,Den)
            rows+=1
            for f in relevant(g): roots[f].add((k,j,'arc',l))
    return rows,roots

def summary(name,result):
    rows,roots=result
    counts=Counter(len(x) for x in roots.values())
    print(name, rows, len(roots),sum(map(len,roots.values())),sorted(counts.items()))
    # Also bound number of candidate phase rows with multiplicity.
    print("Sturm-weighted roots",sum(sp.Poly(f.as_expr()).count_roots(0,rbound)*len(x) for f,x in roots.items()))
    return set(roots)

if __name__=='__main__':
    a=summary("at least two old arc hits among five",h_2old())
    b=summary("exactly one old arc hit among five, radial tie",h_1old())
    print("union",len(a|b),"max degree",max(f.degree() for f in a|b))

