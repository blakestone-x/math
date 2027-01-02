#!/usr/bin/env python3
"""Exact rational Gram checks for endpoint configurations; not a proof or a body construction."""
from fractions import Fraction as F
from itertools import combinations
import json

def add(a,b):
    out=dict(a)
    for k,v in b.items():
        out[k]=out.get(k,F(0))+v
    return {k:v for k,v in out.items() if v}

def scale(a,c):
    return {k:v*c for k,v in a.items() if v*c}

def difference(a,b):
    return add(a,scale(b,-1))

def verify(m,kind):
    T=F(1,m*m) if kind=="simplex" else F(1,m)
    G=T*(1-T)
    def gram(i,j):
        if i==-2 and j==-2: return F(1)  # e
        if i==-1 and j==-1: return T     # h=t*u
        if i<0 or j<0: return F(0)
        return G if i==j else -G/(m-1)  # g_i=t*sqrt(1-t^2)*f_i
    def dot(a,b):
        return sum((v*w*gram(i,j) for i,v in a.items() for j,w in b.items()),F(0))
    e={-2:F(1)}
    h={-1:F(1)}
    x=scale(add(e,h),F(1,2))
    normals=[e]+[add(add(scale(e,1-T),{j:F(1)}),h) for j in range(m)]
    P=[x]+[difference(x,n) for n in normals]
    R2=(1+T)/4
    assertions=0
    def check(z):
        nonlocal assertions
        assert z, (m,kind,assertions)
        assertions+=1
    for n in normals: check(dot(n,n)==1)
    for a,b in combinations(normals,2): check(dot(a,b)>=F(1,2))
    for p in P: check(dot(p,p)==R2)
    for q,p in combinations(P,2):
        d=difference(q,p); check(dot(d,d)<=1)
    for p in P[1:]:
        d=difference(x,p); check(dot(d,d)==1)
    weights=[(1-T)/2,T/2]+[F(1,2*m)]*m
    check(sum(weights)==1 and min(weights)>0)
    bary={}
    for p,w in zip(P,weights): bary=add(bary,scale(p,w))
    check(dot(bary,bary)==0)
    # W_j = t*w_j, so all Gram and zero/failure signs remain exact.
    W=[add(scale(e,-T),{j:F(1)}) for j in range(m)]
    for j,w in enumerate(W):
        check(dot(w,w)==T)
        check(dot(w,normals[j+1])==0)
        if kind=="simplex": check(dot(e,w)==-T and T==F(1,m*m))
        else: check(dot(scale(w,-1),e)>0)
    for a,b in combinations(W,2):
        check(dot(a,b)==(-T/m if kind=="simplex" else 0))
    check(dot(e,e)>0)
    return assertions,len(P),str(R2)

def main():
    rows=[]
    for m in range(2,65):
        for kind in ("simplex","cross"):
            assertions,points,radius_squared=verify(m,kind)
            rows.append(dict(m=m,d=m+1,kind=kind,assertions=assertions,points=points,radius_squared=radius_squared))
    print(json.dumps(dict(cases=len(rows),assertions=sum(r["assertions"] for r in rows),rows=rows),indent=2))
if __name__=="__main__": main()
