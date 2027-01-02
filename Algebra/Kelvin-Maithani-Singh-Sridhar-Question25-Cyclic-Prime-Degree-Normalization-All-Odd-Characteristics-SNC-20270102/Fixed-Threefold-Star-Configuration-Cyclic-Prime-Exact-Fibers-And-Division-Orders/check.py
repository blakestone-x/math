#!/usr/bin/env python3
"""Exact finite-extension geometry diagnostics and symbolic-degree identities."""
from itertools import product,combinations
from math import comb
count=0
for p in (3,5,7):
    q=p**3
    # A monic cubic is irreducible iff it has no root.
    c=next(c for c in product(range(p),repeat=3)
           if all((a**3+c[2]*a*a+c[1]*a+c[0])%p for a in range(p)))
    es=list(product(range(p),repeat=3))
    zero=(0,0,0); one=(1,0,0)
    def add(a,b):return tuple((x+y)%p for x,y in zip(a,b))
    def neg(a):return tuple((-x)%p for x in a)
    def sub(a,b):return add(a,neg(b))
    def mul(a,b):
        v=[0]*5
        for i,x in enumerate(a):
            for j,y in enumerate(b):v[i+j]=(v[i+j]+x*y)%p
        for j in (4,3):
            for k in range(3):v[j-3+k]=(v[j-3+k]-v[j]*c[k])%p
        return tuple(v[:3])
    def sc(a,u):return tuple(mul(a,x) for x in u)
    def va(a,b):return tuple(add(x,y) for x,y in zip(a,b))
    def vs(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
    def det(a,b,c):
        return add(sub(mul(a[0],sub(mul(b[1],c[2]),mul(b[2],c[1]))),
                       mul(a[1],sub(mul(b[0],c[2]),mul(b[2],c[0])))),
                   mul(a[2],sub(mul(b[0],c[1]),mul(b[1],c[0]))))
    def prop(a,b):
        return all(mul(a[i],b[j])==mul(a[j],b[i]) for i,j in combinations(range(3),2))
    for n in (3,4,5,6):
        L=[(one,t,mul(t,t)) for t in es[:n]]
        assert all(det(*a)!=zero for a in combinations(L,3));count+=1
        pencils=list(combinations(L,2))
        for i,(A,B) in enumerate(pencils):
            reps=[va(A,sc(t,B)) for t in es]+[B]
            def good(u):
                return all(j==i or det(u,*H)!=zero for j,H in enumerate(pencils))
            found=None
            for y in reps:
                if not good(y):continue
                for x in reps:
                    if prop(x,y) or not good(x):continue
                    for lam in es[1:]:
                        yy=sc(lam,y)
                        directions=[yy]+[vs(x,sc((a,0,0),yy)) for a in range(p)]
                        if all(good(t) for t in directions):
                            found=x,yy,directions;break
                    if found:break
                if found:break
            assert found is not None, (p,n,i)
            x,y,directions=found
            assert all(not prop(a,b) for a,b in combinations(directions,2));count+=1
            assert all(good(u) for u in directions);count+=1
            # Pick z outside the pencil.
            E=[(one,zero,zero),(zero,one,zero),(zero,zero,one)]
            z=next(v for v in E if det(x,y,v)!=zero)
            assert det(x,y,z)!=zero;count+=1
for s in range(3,101):
    r=comb(s,2)
    assert 4*r-s+1>0;count+=1
    for p in (3,5,7,11,17,31):
        g2=(p+1)*r+s-3
        for d in range(3,p):
            m=d-1
            alpha=(m//2)*s+(s-1 if m%2 else 0)
            assert (p+1)*r-d+alpha>=g2;count+=1
# Exact monomial multiplication in (k plus V_squarezero) tensor k[u]/u^p.
for p in (3,5,7,11):
    for n in (1,2,3,5,9):
        basis={(a,b) for a in range(n+1) for b in range(p)}
        rad=basis-{(0,0)}
        def mulbasis(x,y):
            a,b=x;c,d=y
            if (a and c) or b+d>=p:return None
            return (a or c,b+d)
        powers=[basis,rad]
        for j in range(2,p+2):
            powers.append({z for x in powers[-1] for y in rad if (z:=mulbasis(x,y)) is not None})
        assert [len(powers[j])-len(powers[j+1]) for j in range(p+1)]==[1]+[n+1]*(p-1)+[n];count+=1
        assert not powers[p+1] and powers[p];count+=1
# Direct triangular splitting-matrix characteristic law.
import sympy as sy
T=sy.Symbol('T')
for p in (3,5,7,11):
    J=sy.zeros(p)
    for i in range(p-1):J[i+1,i]=1
    for lam in range(min(p,4)):
        M=sum((sy.Integer((lam+j*j)%p)*J**j for j in range(p)),sy.zeros(p))
        cp=M.charpoly(T).as_expr()
        assert sy.Poly(cp-(T-lam)**p,T,modulus=p).is_zero;count+=1
# Exact fixed-threefold symbolic generator/Betti counts and sigma weight threshold.
for p in (3,5,7,11,17,31):
    h=(p-1)//2
    for s in range(3,101):
        r=s*(s-1)//2; W=(p+1)*r-1
        weights=[]; syz=[]
        for m in range(p-1):
            for q in range((m+1)//2):
                g=W+(m-q)*(s-2)
                weights += [g]*s
                syz += [g+1]*(s if m-2*q>=2 else s-1)
            if m%2==0:weights.append(W+(m-m//2)*(s-2))
        assert 1+len(weights)==1+s*h*h+h;count+=1
        assert len(syz)==s*h*h-h;count+=1
        assert all((g-W)%(s-2)==0 for g in weights);count+=1
        assert all((g-W-1)%(s-2)==0 for g in syz);count+=1
        assert 2*W>max(weights);count+=1
        if s>=p+2:
            assert all(ell%(s-2) for ell in range(1,p));count+=1
print(f"PASS: {count} exact checks; finite-extension geometry, symbolic degree/Betti weights, radical layers and splitting laws.")
