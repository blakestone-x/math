#!/usr/bin/env python3
"""Exact HNF certificate for two-orbit disk-center packings."""
from fractions import Fraction
def N(x):
    a,b=x
    return a*a+a*b+b*b
def D(x,y):
    a,b=x;c,d=y
    return 2*a*c+a*d+b*c+2*b*d
def reduced(a,b,c):
    u,v=(a,0),(b,c)
    while True:
        if N(u)>N(v): u,v=v,u
        A=N(u);J=D(u,v)
        if abs(J)<=A: break
        k=(J+A)//(2*A)
        w=tuple(x-k*y for x,y in zip(v,u))
        assert N(w)<N(v)
        v=w
    if D(u,v)<0: v=tuple(-x for x in v)
    return u,v
def scan(lo,hi,threshold,strict):
    candidates=[];total=0
    for m in range(lo,hi+1):
        for a in range(1,m+1):
            if m%a: continue
            c=m//a
            for b in range(a):
                total+=1
                u,v=reduced(a,b,c)
                A,B=N(u),N(v)
                J=D(u,v)
                C=N(tuple(x-y for x,y in zip(u,v)))
                assert 0<=J<=A<=B and abs(u[0]*v[1]-u[1]*v[0])==m
                rr=Fraction(A*B*C,3*m*m)
                ok=lambda x: x>threshold if strict else x>=threshold
                if ok(A) and ok(rr):
                    candidates.append((m,a,b,c,A,B,C,rr,J))
    return total,candidates
t1,c1=scan(105,110,Fraction(52),True)
t2,c2=scan(83,84,Fraction(124,3),False)
t3,c3=scan(56,58,Fraction(28),False)
assert not c1 and not c2
assert [x[:4] for x in c3]==[(56,14,2,4),(56,14,8,4),(56,28,4,2),(56,28,8,2),(56,28,18,2),(56,28,22,2)]
assert all(x[4:]==(28,84,112,28,0) for x in c3)
print("HNF counts:",t1,t2,t3)
print("survivors:",len(c1),len(c2),len(c3))
print(*c3,sep="\n")
