#!/usr/bin/env python3
"""Exact rational verifier. No optimizer or floating-point arithmetic."""
import json
from fractions import Fraction as F
from math import prod
from pathlib import Path

def L(x):
    return x**10+x**9-x**7-x**6-x**5-x**4-x**3+x+1

def discrete(data):
    N=data['N']; ia,ib,grid=data['radius_interval']; w=data['witnesses']
    assert N==240 and (ia,ib,grid)==(8501,8502,10000)
    a,b=F(ia,grid),F(ib,grid)
    x=(a+b)/2;h=(b-a)/2
    D=max(len(T) for T,C in w)-1
    assert D==23 and len(w)==75
    XP=[F(1)];BP=[F(1)]
    for i in range(N+D+1):
        XP.append(XP[-1]*x);BP.append(BP[-1]*b)
    rho=b*F(N+2,N+1)**5
    assert rho<1
    witnesses={tuple(T):C for T,C in w}
    assert len(witnesses)==len(w)
    visited=set();nodes=[(1,)]
    for k in range(1,D+1):
        nxt=[]
        for pre in nodes:
            for v in (-1,0,1):
                T=pre+(v,)
                C=witnesses.get(T)
                if C is None:
                    nxt.append(T);continue
                visited.add(T)
                assert len(C)==6 and all(isinstance(c,int) for c in C)
                cs=[c*20**(5-j) for j,c in enumerate(C)]
                q=lambda i:sum(c*i**j for j,c in enumerate(cs))
                coeff=[v*q(i-k) for i,v in enumerate(T)]+[abs(q(j)) for j in range(1,N+1)]
                f=sum(c*XP[i] for i,c in enumerate(coeff))
                df=sum(i*c*XP[i-1] for i,c in enumerate(coeff) if i)
                d2=sum(i*(i-1)*abs(c)*BP[i-2] for i,c in enumerate(coeff) if i>=2)
                tail=sum(abs(c) for c in cs)*(N+1)**5*BP[k+N+1]/(1-rho)
                assert f+abs(df)*h+d2*h*h/2+tail<0,T
        nodes=nxt
        print('depth',k,'survivors',len(nodes))
    assert not nodes and visited==set(witnesses)
    print('PASS discrete interval [8501/10000,8502/10000], 75 leaves')

def contrast():
    lo=F(85013713092704235249,10**20)
    hi=F(85013713092704235250,10**20)
    assert L(lo)>0>L(hi)
    assert F(8501,10000)<lo<hi<F(8502,10000)
    S=[4,10,18,31,49];N=100
    q=lambda i:prod(i-j for j in S)
    sig=lambda i:1 if q(i)>0 else -1
    def interval(poly):
        low=high=F(0)
        for i,c in poly:
            low+=c*(lo**i if c>=0 else hi**i)
            high+=c*(hi**i if c>=0 else lo**i)
        return low,high
    A,B=interval([(i,abs(q(i))) for i in range(1,N+1) if i not in S])
    assert q(0)<0<A<=B
    lam=(F(-q(0))/B,F(-q(0))/A)
    cap=F(889,1000)
    assert 0<lam[0]<=lam[1]<cap
    for j in S:
        ell=lambda i:F(prod(i-h for h in S if h!=j),prod(j-h for h in S if h!=j))
        a,b=interval([(i,sig(i)*ell(i)) for i in range(1,N+1) if i not in S])
        mul=[u*v for u in lam for v in (a,b)]
        vlo,vhi=-ell(0)-max(mul),-ell(0)-min(mul)
        vals=[u/v for u in (vlo,vhi) for v in (lo**j,hi**j)]
        assert -cap<min(vals)<=max(vals)<cap
    print('PASS continuous degree 100, all nonconstant abs < 889/1000')
if __name__=='__main__':
    import sys
    discrete(json.loads(Path(sys.argv[1] if len(sys.argv)>1 else 'certificate.json').read_text()))
    contrast()
