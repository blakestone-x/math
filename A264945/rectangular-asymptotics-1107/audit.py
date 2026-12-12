"""Exact contraction counts for fixed widths 2 and 3, independent of LLT."""
from math import factorial,comb
from decimal import Decimal,localcontext
from itertools import product

def count(m,k):
    F=[factorial(i) for i in range(k*m+1)]
    result=0
    for r in range(m+1):
        for t in range(m-r+1) if k==3 else (0,):
            # r one-edge rows and t both-edge rows. A pair consumes a
            # distinct color, and for k=3 a triple consumes the whole color.
            b=m-r-t
            rows=comb(m,r)*comb(m-r,t)*(2**r if k==3 else 1)
            colors=F[m]//F[b]
            slots=k*m-2*r-3*t
            ways=F[slots]//F[k]**b
            result+=(-1)**r*rows*colors*ways
    return result//F[m],F[k*m]//(F[k]**m*F[m])
# Both widths checked literally for small height, using fresh balanced words.
for m,k in product(range(1,4),(2,3)):
    c=[k]*m
    def literal(prev,pos):
        if pos==k*m:return 1
        ans=0
        for a,r in enumerate(c):
            if r and (pos%k==0 or a!=prev):
                c[a]-=1;ans+=literal(a,pos+1);c[a]+=1
        return ans
    a,b=count(m,k)
    assert a*factorial(m)==literal(-1,0)
print('PASS 6 literal balanced array checks.')
for k,coef in [(2,Decimal(-1)/4),(3,Decimal(-22)/27)]:
    with localcontext() as ctx:
        ctx.prec=45
        lam=Decimal((k-1)**2)/k
        for m in (24,48,96,192):
            a,b=count(m,k);r=Decimal(a)/b
            scaled=m*(r*lam.exp()-1)
            assert abs(scaled-coef)<=Decimal(5)/m
            print(f'width={k}, height={m}, scaled first correction={scaled:.9f}')
# Exact first three-row correction, using row resets in a literal state DP.
from functools import lru_cache
def height_three(k):
    @lru_cache(None)
    def go(a,b,c,last):
        s=a+b+c
        if s==0:return 1
        if s%k==0:last=3
        v=0
        if a and last!=0:v+=go(a-1,b,c,0)
        if b and last!=1:v+=go(a,b-1,c,1)
        if c and last!=2:v+=go(a,b,c-1,2)
        return v
    return go(k,k,k,3)//6
with localcontext() as ctx:
    ctx.prec=44
    pi=Decimal('3.141592653589793238462643383279502884197169399')
    for k in (8,16,24,40):
        norm=Decimal(27)*Decimal(3).sqrt()*Decimal(2)**(3*k-5)/(pi*k)
        actual=height_three(k)
        if k==8:assert actual==817280
        scaled=k*(actual/norm-1)
        assert abs(scaled+Decimal(14)/9)<Decimal(12)/k
        print(f'height=3, width={k}, scaled first correction={scaled:.9f}')
# General-graph triangle check: three one-edge subsets, and the signed
# sum for a triple component is +3−1=+2 in direct all-proper IE.
with localcontext() as ctx:
    ctx.prec=40
    for m in (24,48,96):
        F=[factorial(i) for i in range(3*m+1)]
        a=0
        for r in range(m+1):
            for t in range(m-r+1):
                b=m-r-t
                a+=(-3)**r*2**t*comb(m,r)*comb(m-r,t)*(F[m]//F[b])*(F[3*m-2*r-3*t]//6**b)
        norm=Decimal(F[3*m]//6**m)
        scaled=m*((Decimal(a)/norm)*Decimal(2).exp()-1)
        assert abs(scaled+Decimal(14)/9)<Decimal(15)/m
        print(f'triangle blocks={m}, scaled first correction={scaled:.9f}')
