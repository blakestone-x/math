#!/usr/bin/env python3
from itertools import product, combinations
from sympy.polys.domains import QQ
from sympy import sqrt, I
from sympy.polys.densearith import dup_mul, dup_rem, dup_quo
from sympy.polys.euclidtools import dup_gcd
from sympy.polys.densetools import dup_diff
K=QQ.algebraic_field((-1+sqrt(3)*I)/2)
w=K.unit

def c(n):
    return {} if n==0 else {0:K(n)}
def lsum(*args):
    r={}
    for a in args:
        for k,v in a.items():
            r[k]=r.get(k,K.zero)+v
    return {k:v for k,v in r.items() if v}
def scale(a,x):
    return {k:x*v for k,v in a.items() if x*v}
def sub(a,b):
    return lsum(a,scale(b,-K.one))
def mul(a,b):
    t={}
    for i,x in a.items():
        for j,y in b.items():
            t[i+j]=t.get(i+j,K.zero)+x*y
    return {k:v for k,v in t.items() if v}
def shift(a,s):
    return {k+s:v for k,v in a.items()}
def dense(a):
    if not a:return []
    return [a.get(i,K.zero) for i in range(max(a),min(a)-1,-1)]
def gc(a,b):
    return dup_gcd(a,b,K)
def div(a,b):
    return dup_quo(a,b,K)
def remove(a,b):
    if not b:return [K.one]
    while len(a)>1:
        g=gc(a,b)
        if len(g)==1:break
        a=div(a,g)
    return a
def intersect(p,polys):
    v=[K.one]
    for f in polys:
        if not f:return p
        v=dup_rem(dup_mul(v,f,K),p,K)
        if not v:return p
    return gc(p,v)

def only_on_circle_or_degenerate(h):
    D=[c(3)]+[lsum(c(2),{j:-w**k,-j:-w**((-k)%3)}) for j,k in product((1,2),range(3))]
    D.append(lsum(c(2),{3:-w**h,-3:-w**((-h)%3)}))
    bad=[dense(d) for d in D]+[dense(sub(d,c(4))) for d in D]+[dense(sub(a,b)) for a,b in combinations(D,2)]
    if not all(bad):raise AssertionError('invalid template')
    ident,ident_bad,constant,excluded,candidates = (0,)*5
    honest=[]
    cover=[]
    for inds in product(range(8),repeat=3):
        ds=[D[i] for i in inds]
        Y=lsum(*ds)
        V=lsum(*(scale(d,w**j) for j,d in enumerate(ds)))
        Vb=lsum(*(scale(d,w**((-j)%3)) for j,d in enumerate(ds)))
        N=lsum(mul(V,Vb),scale(Y,K(-3)),c(9))
        circle=dense(sub(Y,c(6)))
        # If the norm equation is an identity, seed the polynomial using one
        # nontrivial remaining anchor membership, unless all are identities.
        tests=[]
        for u,j in [(1,0),(-2,-h),(-1,0),(-1,-1),(-1,-2)]:
            E=lsum(Y,shift(scale(V,w**(j%3)),u),shift(scale(Vb,w**((-j)%3)),-u))
            tests.append([dense(sub(E,scale(d,K(3)))) for d in D])
        p=dense(N)
        if not p:
            ident+=1
            if not circle:
                ident_bad+=1
                continue
            T=next((fs for fs in tests if all(fs)),None)
            if T is None:raise AssertionError(('unrestricted noncircle tuple',h,inds))
            p=[K.one]
            for fs in T:p=dup_mul(p,fs,K)
        elif len(p)==1:
            constant+=1
            continue
        p=remove(p,circle)
        for b in bad:
            if len(p)<=1:break
            p=remove(p,b)
        if len(p)<=1:
            excluded+=1
            continue
        for fs in tests:
            p=intersect(p,fs)
            if len(p)<=1:break
        if len(p)<=1:continue
        candidates+=1
        p=div(p,gc(p,dup_diff(p,1,K)))
        honest.append((inds,len(p)-1,not V))
        r=p
        new=[]
        for a,count in cover:
            g=gc(a,r)
            if len(g)==1:
                new.append((a,count))
                continue
            other=div(a,g)
            if len(other)>1:new.append((other,count))
            new.append((g,count+1))
            r=div(r,g)
        if len(r)>1:new.append((r,1))
        cover=new
    overlap=max((count for a,count in cover),default=0)
    print(h,512,ident,ident_bad,constant,excluded,512-ident-constant-excluded-candidates,candidates,overlap,flush=True)
    for inds,degree,iscenter in honest:
        print('candidate',inds,degree,'center' if iscenter else 'noncentral',flush=True)
    assert all(iscenter for inds,degree,iscenter in honest)
for h in (0,1):
    only_on_circle_or_degenerate(h)
