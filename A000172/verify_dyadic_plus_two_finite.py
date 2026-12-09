#!/usr/bin/env python3
"""Exact local obstructions for Sun's Franel indices 2**t+2, t=11,...,40."""
from functools import lru_cache
from math import comb, isqrt

def prime(p):
    return p > 1 and all(p % q for q in range(2,isqrt(p)+1))

def digits(n,p):
    while n:
        n,d=divmod(n,p)
        yield d

def small_row(d,p):
    return [comb(d,j)**2*comb(2*d-2*j,d)%p for j in range(d//2+1)]

def eval_poly(c,x,p):
    y=0
    for z in reversed(c):
        y=(x*y+z)%p
    return y

def vp_fact(n,p):
    v=0
    while n:
        n//=p
        v+=n
    return v

def vp_coef(n,j,p):
    return (vp_fact(n,p)-2*vp_fact(j,p)-2*vp_fact(n-j,p)
            +vp_fact(2*n-2*j,p)-vp_fact(n-2*j,p))

def slope_minima(n,p):
    for sgn,i in [(1,0),(-1,n//2)]:
        h=vp_coef(n,i,p)
        w=[vp_coef(n,i+sgn*j,p)-h for j in range(h+2)]
        for e in range(1,h+1):
            u=[v+e*j for j,v in enumerate(w)]
            a=min(u)
            yield sgn*e,a,[j for j,v in enumerate(u) if v==a],u

def calc_p2(n,p,R):
    m=p*p
    pref=[1]
    for k in range(1,m):
        pref.append(pref[-1]*(k if k%p else 1)%m)
    assert pref[-1]==m-1
    @lru_cache(100000)
    def fact(n):
        if n==0:
            return 0,1
        v,u=fact(n//p)
        return v+n//p,u*pref[n%m]*(-1 if (n//m)%2 else 1)%m
    def C(n,k):
        v,u=fact(n); a,b=fact(k); c,d=fact(n-k)
        h=v-a-c
        assert h>=0
        if h>=2:
            return 0
        return p**h*u*pow(b*d,-1,m)%m
    def indices(n):
        if n==0:
            yield 0
            return
        for q in indices(n//p):
            for r in range(n%p+1):
                yield p*q+r
    y=[0]*len(R)
    for j in indices(n):
        if 2*j>n:
            continue
        c=C(2*n-2*j,n)
        if c==0:
            continue
        a=C(n,j)
        assert a%p
        c=c*a*a%m
        for k,r in enumerate(R):
            y[k]=(y[k]+c*pow(r,j,m))%m
    return y

def three_residual(n,e,a,I,u):
    d=n//2
    assert e==-1 and a==0 and I==[0,1,2]
    A=d*d*(2*d+1)*pow((d+1)//3,-1,9)%9
    B=A*(d-1)**2*(2*d+3)*pow(2*(d+2),-1,9)%9
    if d%9==5:
        assert all((1+A*r+B*r*r)%3 for r in (1,2))
    else:
        assert d%9==2 and min(u[3:])>1
        assert all((1+A*r+B*r*r)%9 for r in (1,2,4,5,7,8))

witness = [
    7,3,17,3,17,3,13,3,13,3,113,3,17,3,101,5,3,3,53,13,61,3,5,3,73,3,3,3,3,3
]
residual_three={27,37,39}
p2={29:([8,25],[477,1060]),31:([6,28,29,43],[1952,3111,122,2501]),33:([1],[15])}
for t,p in enumerate(witness,11):
    assert prime(p)
    n=(1<<t)+2
    rows=[small_row(d,p) for d in digits(n,p)]
    roots=[r for r in range(1,p) if any(eval_poly(row,r,p)==0 for row in rows)]
    if t in p2:
        R,S=p2[t]
        assert roots==R
        low=rows[0]
        deriv=[j*low[j]%p for j in range(1,len(low))]
        for r in R:
            assert eval_poly(deriv,r,p)==0 or any(eval_poly(q,r,p)==0 for q in rows[1:])
        assert calc_p2(n,p,R)==S and all(S)
        print('mod-p^2 certificate',t,p,R,S)
    else:
        assert roots==[]
    seen=0
    for e,a,I,u in slope_minima(n,p):
        if len(I)>1:
            assert p==3 and t in residual_three
            three_residual(n,e,a,I,u)
            seen+=1
    assert seen==(1 if t in residual_three else 0)
print('PASS: all 30 exponents t=11,...,40 are covered')
