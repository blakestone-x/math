#!/usr/bin/env python3
"""Direct exact diagnostics for p-rank-one nilpotence and p-adic bin packing.
Original binomial ideals are reduced over GF(p)(t), not the derived T,Y normal form.
"""
from sympy import symbols, GF, groebner, expand, Poly
from random import Random
from itertools import product
import json

def formula(p,b,heights,i0=None):
    c=[max(0,bj-hj) for bj,hj in zip(b,heights)]
    if not any(c): return 1+sum(p**bj-1 for bj in b)
    if i0 is None:i0=c.index(max(c))
    assert c[i0]==max(c)
    h0=heights[i0]
    C=[max([0]+[ci for i,ci in enumerate(c) if i!=i0 and ci>0 and heights[i]<=j]) for j in range(h0)]
    return 1+sum(p**bj-1 for i,bj in enumerate(b) if i!=i0)+(p-1)*sum(p**(j+Cj) for j,Cj in enumerate(C))

def knapsack(p,b,heights,i0):
    c=[max(0,bj-hj) for bj,hj in zip(b,heights)]
    if not any(c):return formula(p,b,heights)
    B=p**heights[i0]-1
    items=[(1,1)]+[(p**heights[i],p**b[i]) for i in range(len(b)) if i!=i0 and c[i]>0]
    best=[0]*(B+1)
    for z in range(1,B+1):
        best[z]=max(value+best[z-cost] for cost,value in items if cost<=z)
    return 1+sum(p**bj-1 for i,bj in enumerate(b) if i!=i0)+best[B]

def compositions(N,d):
    if d==1:
        yield (N,);return
    for i in range(N+1):
        for tail in compositions(N-i,d-1):yield (i,)+tail

def diagnostic(p,b,heights,i0=None):
    t=symbols('t');xs=symbols('x0:'+str(len(b)))
    K=GF(p).frac_field(t)
    c=[max(0,bj-hj) for bj,hj in zip(b,heights)]
    if any(c):
        if i0 is None:i0=c.index(max(c))
        assert c[i0]==max(c)
    v=[];ys=[]
    # Vary nonselected u_i; derivatives nonzero via coefficient of t.
    for i,(bi,hi,ci,xi) in enumerate(zip(b,heights,c,xs)):
        if ci==0:
            g=t+1 if i%2 else t
            v.append(g**(p**bi))
            ys.append(xi-g)
        elif i==i0:
            v.append(t**(p**hi));ys.append(xi**(p**ci)-t)
        else:
            u=1+t+t**(p+1 if i%2 else p)
            v.append(u**(p**hi))
            # p-basis expansion with selected u0=t.
            g=0
            for (j,), a in Poly(u,t,modulus=p).terms():
                k=j%(p**ci);q=j//(p**ci)
                g+=int(a)*t**q*xs[i0]**(p**(c[i0]-ci)*k)
            ys.append(xi-g)
    gb=groebner([xi**(p**bi)-vi for xi,bi,vi in zip(xs,b,v)],*xs,domain=K)
    pred=formula(p,b,heights,i0)
    # Build all distinct nonzero normalized products recursively. This is exact
    # independence from the predicted exponent; no transformed equation is used.
    current={Poly(1,*xs,domain=K).as_expr()}; sizes=[]
    for d in range(1,pred+1):
        nxt=set()
        for f,g in product(current,ys):
            rem=gb.reduce(expand(f*g))[1]
            if rem!=0:nxt.add(rem)
        sizes.append(len(nxt));current=nxt
        if not current:break
    assert len(sizes)==pred and sizes[-1]==0 and (pred==1 or sizes[-2]>0),(p,b,heights,pred,sizes)
    if any(c):
        assert all(formula(p,b,heights,i)==pred for i,v in enumerate(c) if v==max(c))
    return dict(p=p,b=b,h=heights,c=c,i0=i0,nu=pred,nonzero_product_counts=sizes)

examples=[]
for p,b,heights in [
    (2,[2],[1]),(2,[2,1],[1,0]),(2,[3,1],[1,0]),
    (2,[1,1],[0,0]),(2,[3,2],[2,0]),(2,[3,2,1],[1,2,0]),
    (2,[3,2,1],[2,1,0]),(2,[2,2,1],[2,2,1]),
    (2,[3,2,2],[2,1,0]),(3,[2,1],[1,0]),
    (3,[2,2],[1,1]),(3,[2,1],[2,1]),(3,[2,1,1],[1,1,0]),
]:
    examples.append(diagnostic(p,b,heights))
rng=Random(20270102)
checks=0
for _ in range(1000):
    p=rng.choice([2,3,5]); n=rng.randint(1,6)
    b=[rng.randint(0,6) for i in range(n)]
    h=[rng.randint(0,bi+1) for bi in b]
    c=[max(0,bi-hi) for bi,hi in zip(b,h)]
    if not any(c):continue
    idx=[i for i,v in enumerate(c) if v==max(c)]
    vals={}
    for i0 in idx:
        B=p**h[i0]-1
        if B>5000:continue
        v=formula(p,b,h,i0)
        assert v==knapsack(p,b,h,i0),(p,b,h,i0,v)
        vals[i0]=v;checks+=1
    assert len(set(vals.values()))<=1,(p,b,h,vals)
print(json.dumps(dict(groebner_cases=examples,exact_knapsack_checks=checks,
    status="all exact assertions passed"),indent=2))
