#!/usr/bin/env python3
"""Independent finite-field enumeration of trace/norm fiber formulas."""
from collections import Counter

def chi(x,p):
    x%=p
    return 0 if not x else (1 if pow(x,(p-1)//2,p)==1 else -1)

def odd(p):
    nu=next(x for x in range(2,p) if chi(x,p)==-1)
    # F_{p²}={a+b sqrt(nu)}. Count trace/norm directly.
    counts=Counter(((2*a)%p,(a*a-nu*b*b)%p)
                   for a in range(p) for b in range(p))
    tiles=[]
    for tau in range(1,p):
        for u in range(p):
            assert counts[tau,u]==1-chi(tau*tau-4*u,p)
        if chi(tau*tau-4,p)==-1:
            const=all(counts[tau,u]+counts[tau,(1-u)%p]==2 for u in range(p))
            assert const==((tau*tau-2)%p==0 and chi(-1,p)==-1)
            if const:tiles.append(tau)
    print("odd q=",p,"nonsplit tiling trace lifts",tiles)

def rem(f,g):
    while f and f.bit_length()>=g.bit_length():
        f^=g<<(f.bit_length()-g.bit_length())
    return f

def irreducible(m):
    # exhaustive trial division by all monic polynomials through degree m//2
    for f in range((1<<m)+1,1<<(m+1),2):
        if all(rem(f,g)!=0 for k in range(1,m//2+1)
               for g in range(1<<k,1<<(k+1))):
            return f
    raise AssertionError("no irreducible polynomial")

def even(m):
    q=1<<m; size=q*q; f=irreducible(2*m)
    def mul(a,b):
        z=0
        while b:
            if b&1:z^=a
            b>>=1;a<<=1
            if a&size:a^=f
        return z
    def pow_(a,n):
        z=1
        while n:
            if n&1:z=mul(z,a)
            a=mul(a,a);n>>=1
        return z
    sub=[x for x in range(size) if pow_(x,q)==x]
    assert len(sub)==q
    def tr(a):
        z=0
        for _ in range(m):
            z^=a;a=mul(a,a)
        assert z in (0,1)
        return z
    # Count from F_{q²}, not by quadratic character criterion.
    counts=Counter((x^pow_(x,q),mul(x,pow_(x,q))) for x in range(size))
    nclasses=0
    for tau in sub:
        if not tau:continue
        invsq=pow_(tau,2*(size-2))
        for u in sub:
            assert counts[tau,u]==1-(-1)**tr(mul(u,invsq))
        if tr(invsq)==1:
            assert all(counts[tau,u]+counts[tau,1^u]==2 for u in sub)
            nclasses+=1
    assert nclasses==q//2
    print("even q=",q,"all",nclasses,"nonsplit traces tile correctly")

if __name__=="__main__":
    for p in [5,7,11,13,17,19,23,31,47,71,103]:
        odd(p)
    for m in range(2,7):
        even(m)
    print("ALL TRACE/NORM FIBER CHECKS PASSED.")
