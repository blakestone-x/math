#!/usr/bin/env python3
"""Direct nil-ideal filtration for higher additive layers, independently of Smith reduction."""
from itertools import product
from sympy import Matrix, symbols, GF, Poly
from sympy.matrices.normalforms import smith_normal_form
import json
def compute(p,h,b,A):
    t=symbols('t');s=len(h);m=len(b);n=s+m;d=s+m
    assert len(A)==m and all(len(row)==s for row in A)
    M=Matrix.zeros(n)
    for j,r in enumerate(h):M[j,j]=t**r
    for i,r in enumerate(b):
        M[s+i,s+i]=t**r
        for j,a in enumerate(A[i]):M[s+i,j]=sum(c*t**r for r,c in enumerate(a))
    D=smith_normal_form(M,domain=GF(p).poly_ring(t))
    e=[]
    for i in range(n):
        terms=Poly(D[i,i],t,modulus=p).terms();assert len(terms)==1
        e.append(terms[0][0][0])
    pred=[1]
    for ei in e:
        q=p**ei
        new=[0]*(len(pred)+q-1)
        for j,v in enumerate(pred):
            for r in range(q):new[j+r]+=v
        pred=new
    bounds=[p**x for x in h+b]
    basis=list(product(*[range(q) for q in bounds]))
    def add(out,key,v):
        v=(out.get(key,0)+v)%p
        if v:out[key]=v
        else:out.pop(key,None)
    def step(poly,j):
        out={}
        for key,val in poly.items():
            key=list(key);key[j]+=1
            if key[j]<bounds[j]:add(out,tuple(key),val)
            elif j<s:continue
            else:
                key[j]-=bounds[j]
                for k,a in enumerate(A[j-s]):
                    for r,c in enumerate(a):
                        if not c%p:continue
                        key[k]+=p**r
                        if key[k]<bounds[k]:add(out,tuple(key),-c*val)
                        key[k]-=p**r
        return out
    def insert(v,piv):
        while v:
            k=min(v);c=v[k]
            if k not in piv:
                inv=pow(c,-1,p);piv[k]={j:x*inv%p for j,x in v.items()};return
            for j,x in piv[k].items():add(v,j,-c*x)
    previous={key:{key:1} for key in basis};dims=[len(previous)]
    while previous:
        new={}
        for vec in previous.values():
            for j in range(n):insert(step(vec,j),new)
        previous=new;dims.append(len(previous))
    actual=[x-y for x,y in zip(dims,dims[1:])]
    assert actual==pred,(p,h,b,A,e,pred,actual)
    return dict(p=p,h=h,b=b,A=A,smith_exponents=e,filtration_dimensions=dims,nil_index=len(actual),hilbert=actual)
cases=[
(2,[2,2],[2,2],[[[1],[]],[[1],[0,1]]]),
(2,[2,2],[2,2],[[[1],[]],[[1],[0,0,1]]]),
(2,[0,2],[1,2],[[[1],[0,1]],[[0,1],[1,1]]]),
(2,[1,3],[1,2],[[[0,1],[0,1]],[[1],[1,0,1]]]),
(3,[2],[1],[[[0,1]]]),
(3,[2],[2],[[[0,1]]]),
(3,[2,1],[1],[[[0,1],[1]]]),
]
print(json.dumps(dict(cases=[compute(*c) for c in cases],status="exact direct nil-layer radical dimensions passed"),indent=2))
