#!/usr/bin/env python3
"""Exact finite checks for Farey first-hit and normalized gap coordinates."""
from fractions import Fraction as F
from math import gcd

def farey(n):
    a,b,c,d=0,1,1,n
    out=[F(a,b)]
    while c<=n:
        out.append(F(c,d))
        if c==d==1: break
        k=(n+b)//d
        a,b,c,d=c,d,k*c-a,k*d-b
    return out

def parent(p,q):
    r=pow(p,-1,q); s=q-r
    return F((p*r-1)//q,r),F((p*s+1)//q,s)

def transform(t,u,v):
    a,b=u.numerator,u.denominator
    c,d=v.numerator,v.denominator
    p,q=t.numerator,t.denominator
    x=a*(q-p)+c*p
    y=b*(q-p)+d*p
    assert gcd(x,y)==1
    return F(x,y)

gaps=blocks=parent_transfers=0
for N in range(3,75):
    seq=farey(N-1)
    levels={}
    for u,v in zip(seq,seq[1:]):
        r,s=u.denominator,v.denominator
        q=r+s; p=u.numerator+v.numerator
        assert parent(p,q)==(u,v)
        assert p*r%q==1
        assert v-u==F(1,r*s)
        levels[q]=levels.get(q,F(0))+v-u
        gaps+=1
    for H in range(N-1):
        computed=sum(levels.get(N+j,F(0)) for j in range(H+1))
        formula=sum((F(1,r*(N+j-r))
                     for j in range(H+1) for r in range(j+1,N)
                     if gcd(r,N+j)==1),F(0))
        assert computed==formula
        blocks+=1
for m in range(3,17):
    seq=farey(m-1)
    for u,v in zip(seq,seq[1:]):
        for q in range(2,18):
            for p in range(1,q):
                if gcd(p,q)!=1:continue
                t=F(p,q);l,h=parent(p,q)
                y=transform(t,u,v)
                a,b=transform(l,u,v), transform(h,u,v)
                assert parent(y.numerator,y.denominator)==(a,b)
                assert y.denominator==u.denominator*(q-p)+v.denominator*p
                assert a<y<b
                parent_transfers+=1
print("Farey gaps:",gaps)
print("first-hit block identities:",blocks)
print("unimodular parent transfers:",parent_transfers)
print("PASS")
