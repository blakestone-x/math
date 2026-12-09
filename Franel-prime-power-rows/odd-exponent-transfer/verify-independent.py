#!/usr/bin/env python3
from functools import lru_cache

def units(p,n,M):
    # Successive factorial ratios after cancelling their common p-power.
    c=1
    yield c
    for k in range(1,n+1):
        x,y=n+1-k,k
        while y%p==0:
            assert x%p==0
            x//=p;y//=p
        assert x%p
        c=c*x*pow(y,-1,M)%M
        yield c

def branch_values(p,a,q,es,xs,m):
    M=p**m
    ans={(e,x):0 for e in es for x in xs}
    # c^{p^{m-1}} is the Teichmuller lift modulo p^m.
    @lru_cache(None)
    def w(c):return pow(c,p**(m-1),M)
    for c in units(p,a*p**q-1,M):
        t=w(c)
        W={x:pow(c,x,M) for x in xs}
        for e in es:
            for x in xs:
                ans[e,x]=(ans[e,x]+pow(t,(e-x)%(p-1),M)*W[x])%M
    return ans

checks=0
for p in (5,7,11,17,43):
    C=H=0
    sums=0
    for j in range(1,p):
        H=(H+pow(j,-1,p))%p
        sums=(sums+(-1)**j*H**2)%p
        if j%2==0:C=(C+pow(j,-1,p))%p
    assert sums==C*C%p
    es=tuple(range(1,p-1,2))
    for a in sorted({1,2,p-1}):
        for q in ((1,2,3) if p in (5,7,11) else (1,2) if p==17 else (1,)):
            m=q+2; M=p**m;xs=tuple(range(m))
            up=branch_values(p,a,q,es,xs,m)
            dn=branch_values(p,a,q-1,es,xs,m)
            R=pow(2,a*(p-1)*p**(q-1),M)
            for e in es:
                for x in xs:
                    assert (up[e,x]-pow(R,x,M)*dn[e,x])%M==0,(p,a,q,e,x)
                    checks+=1
print("odd character transfer: exact modular evaluations",checks)
for p,a,e in [(17,16,7),(43,42,13)]:
    M=p**2
    H=branch_values(p,a,0,(e,),(0,1),2)
    assert H[e,0]%p==H[e,1]%p==0
    c=H[e,0]//p
    d=(H[e,1]//p-c)%p
    assert (p,c,d) in [(17,13,16),(43,3,0)], (p,c,d)
    print("bottom affine branch",p,a,e,"constant",c,"slope",d,"root",(-c*pow(d,-1,p))%p if d else None)
for p,a,e,Q,L,root in [(43,32,21,5,28,3),(79,8,39,7,4,22)]:
    P=p**3
    for q in range(3):
        v=branch_values(p,a,q,(e,),(0,1,2),3)
        assert all(v[e,x]%p**2==0 for x in range(3))
        z0,z1,z2=[v[e,x]//p**2 for x in range(3)]
        qco=(z2-2*z1+z0)*pow(2,-1,p)%p
        lco=(z1-z0-qco)%p
        assert (z0,lco,qco)==(0,L,Q)
        assert {x for x in range(p) if (lco*x+qco*x*x)%p==0}=={0,root}
    # In these quadratic character branches the bottom constant is exactly ±1 summed.
    from math import comb
    assert sum(1 if pow(comb(a-1,k),e,p)==1 else -1 for k in range(a))==0
    print("quadratic character branch",p,a,e,"coefficients",(0,L,Q),"residue roots",(0,root),"levels 0, 1, 2")
for p,a,q,t in [(5,2,5,3),(7,2,5,3),(5,1,7,4)]:
    M=p**(2*q+1); es=tuple(range(1,p-1,2)); xs=(0,1,2,3)
    up=branch_values(p,a,q,es,xs,2*q+1)
    dn=branch_values(p,a,q-1,es,xs,2*q+1)
    R=pow(2,a*(p-1)*p**(q-1),M)
    assert all((up[e,x]-pow(R,x,M)*dn[e,x])%M==0 for e in es for x in xs)
    print("deeper transfer",p,a,q,"precision",2*q+1,"literal evaluations",len(es)*len(xs))
