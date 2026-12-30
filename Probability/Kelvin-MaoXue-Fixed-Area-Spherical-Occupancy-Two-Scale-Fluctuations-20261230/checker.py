#!/usr/bin/env python3
"""Exact algebraic diagnostics for fixed-area spherical occupancy.
Run: python3 checker.py. All operations on rational numbers.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from collections import Counter
from math import comb

def multiply(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def rank(A):
    A=[x[:] for x in A]; r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]
        w=A[r][j]; A[r]=[x/w for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]:
                w=A[k][j]
                A[k]=[x-w*y for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A): break
    return r

nr=0
for T in range(2,9):
    for p in combinations_with_replacement([F(1,5),F(1,3),F(1,2),F(3,4)],T):
        V=[]
        for i,j in combinations(range(T),2):
            a=[F(1)]
            for k in range(T):
                if k!=i and k!=j:
                    a=multiply(a,[1-p[k],p[k]])
            V.append(a)
        c=Counter(p)
        assert rank(V)==len(c)+sum(x>=2 for x in c.values())-1
        nr+=1
print('exact rank cases',nr)

def b(T,t,j,p):
    n=T-j
    return sum(F(comb(n,k))*p**k*(1-p)**(n-k)*
               sum((-1)**(j-l)*comb(j,l) for l in range(j+1) if k+l>=t)
               for k in range(n+1))
nt=0; det=0
for T in range(3,41):
    for t in range(2,T):
        p=F(t-1,T-1)
        assert b(T,t,2,p)==0
        assert b(T,t,3,p)!=0
        nt+=1; det+=p==F(1,2)
print('threshold degeneracies',nt,'antipodal',det)
assert (nr,nt,det)==(490,741,19)
print('PASS')
