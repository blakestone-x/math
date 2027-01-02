#!/usr/bin/env python3
"""Exact m-adic filtration in original pure binomial local algebras.
Sparse elimination over GF(p)(u_1,...,u_d), no use of derived weighted relations."""
from sympy import symbols, Poly, GF, diff
from itertools import product
from math import prod
import json

def compute(p,c,eps,extra):
    d=len(c);u=symbols('u0:'+str(d));F=GF(p).frac_field(*u)
    a=[u[i]**(p**eps[i]) for i in range(d)]+[f(u) for b,f in extra]
    b=[c[i]+eps[i] for i in range(d)]+[b for b,f in extra]
    bounds=[p**x for x in b];N=prod(bounds);n=len(b);zero=F.zero;one=F.one
    A=[F.from_sympy(x) for x in a]
    active=[j for j,v in enumerate(eps) if v]
    # exact differential greedy matroid
    piv={}
    weights=[]
    for w,vec in sorted([(p**bi,[F.from_sympy(diff(ai,u[j])) for j in active]) for bi,ai in zip(b[d:],a[d:])]+[(1,[one if j==k else zero for j in active]) for k in active],key=lambda x:-x[0]):
        v=list(vec)
        for k,q in sorted(piv.items()):
            if v[k]:
                z=v[k];v=[x-z*y for x,y in zip(v,q)]
        k=next((k for k,x in enumerate(v) if x),None)
        if k is not None:
            z=v[k];piv[k]=[x/z for x in v];weights.append(w)
    assert len(weights)==len(active)
    predicted=[1]
    for q,w in [(p**bi,1) for bi in b[d:]]+[(p,w) for w in weights]:
        ans=[0]*(len(predicted)+(q-1)*w)
        for j,z in enumerate(predicted):
            for r in range(q):ans[j+r*w]+=z
        predicted=ans
    # original binomial ring multiplication via monomial remainders.
    idxs=list(product(*[range(m) for m in bounds]))
    def mono(j,e):
        v=[0]*n;v[j]=e;return tuple(v)
    O=tuple([0]*n)
    def add(out,m,z):
        out[m]=out.get(m,zero)+z
        if not out[m]:out.pop(m,None)
    def mul(a,b):
        out={}
        for i,r in a.items():
            for j,s in b.items():
                m=[];z=r*s
                for k,(x,y) in enumerate(zip(i,j)):
                    q,e=divmod(x+y,bounds[k]);m.append(e)
                    if q:z*=A[k]**q
                add(out,tuple(m),z)
        return out
    gens=[{mono(j,p**c[j]):one,O:-F.from_sympy(u[j])} for j in active]
    # explicit residue lifts by p-basis monomial expansion, independent of weighted reduction.
    for i,(bi,f) in enumerate(extra):
        g={mono(d+i,1):one}
        for ex,coef in Poly(f(u),*u,modulus=p).terms():
            m=[0]*n;z=F.convert(int(coef))
            for j,e in enumerate(ex):
                if c[j]>=bi:e=e*p**(c[j]-bi)
                else:
                    assert e%(p**(bi-c[j]))==0
                    e//=p**(bi-c[j])
                q,e=divmod(e,p**c[j]);m[j]=e
                if q:z*=F.from_sympy(u[j])**q
            add(g,tuple(m),-z)
        gens.append(g)
    def insert(v,piv):
        while v:
            k=min(v)
            if k not in piv:
                z=v[k];piv[k]={j:x/z for j,x in v.items()};return
            z=v[k]
            for j,x in piv[k].items():add(v,j,-z*x)
    previous={m:{m:one} for m in idxs};dims=[len(previous)]
    while previous:
        new={}
        for e in previous.values():
            for g in gens:insert(mul(e,g),new)
        previous=new;dims.append(len(previous))
        if len(dims)>len(predicted)+2:raise AssertionError((dims,predicted))
    residue=p**sum(c)
    actual=[(x-y)//residue for x,y in zip(dims,dims[1:])]
    assert all((x-y)%residue==0 for x,y in zip(dims,dims[1:]))
    assert predicted==actual,(p,c,eps,a,b,weights,predicted,dims,actual)
    return dict(p=p,c=c,eps=eps,extra_exponents=b[d:],coefficients=[str(x) for x in a[d:]],greedy_weights=weights,field_dimension=N,filtration_dimensions_over_F=dims,hilbert_series_coefficients=actual,nilpotence_index=len(actual))

cases=[
(2,[1,1],[1,1],[(1,lambda u:u[0]),(1,lambda u:u[1])]),
(2,[1,1],[1,1],[(1,lambda u:u[0]),(1,lambda u:u[0]**3)]),
(2,[1,1],[1,1],[(1,lambda u:u[0]*u[1]),(1,lambda u:u[0]+u[1])]),
(2,[1,1],[1,0],[(1,lambda u:u[0]*u[1]),(1,lambda u:u[1])]),
(2,[2,1],[1,1],[(2,lambda u:u[0]+u[1]**2)]),
(2,[2,1],[1,0],[(2,lambda u:u[0]*u[1]**2),(1,lambda u:u[0]+u[1])]),
(3,[1,1],[1,0],[(1,lambda u:u[0]*u[1])]),
(3,[1,1],[1,0],[(1,lambda u:u[1]**2)]),
]
print(json.dumps(dict(cases=[compute(*case) for case in cases],status='all exact Hilbert coefficients and radical dimensions passed'),indent=2))
