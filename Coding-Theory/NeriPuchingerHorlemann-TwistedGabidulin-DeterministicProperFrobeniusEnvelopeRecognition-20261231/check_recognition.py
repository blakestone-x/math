#!/usr/bin/env python3
"""Exact envelope and recovery checks; independent numerical diagnostic only."""
from check import Field,irreducible
from random import Random
from math import gcd
def null(F,A):
    A=[list(a) for a in A];n=len(A[0]);piv=[];r=0
    for j in range(n):
        t=next((t for t in range(r,len(A)) if A[t][j]),None)
        if t is None:continue
        A[r],A[t]=A[t],A[r];z=F.inv(A[r][j]);A[r]=[F.mul(x,z) for x in A[r]]
        for i in range(len(A)):
            if i==r or not A[i][j]:continue
            z=A[i][j];A[i]=[F.add(x,F.neg(F.mul(z,y))) for x,y in zip(A[i],A[r])]
        piv.append(j);r+=1
        if r==len(A):break
    B=[]
    for j in range(n):
        if j in piv:continue
        b=[0]*n;b[j]=1
        for i,u in enumerate(piv):b[u]=F.neg(A[i][j])
        B.append(b)
    return B
def shift(F,A,d,s):return [[F.pow(x,F.p**((s*d)%F.m)) for x in a] for a in A]
def run():
    rng=Random(3309869);cases=0;multi=0
    for p,m,n in [(2,8,7),(2,9,8),(3,5,5),(3,6,5),(2,8,8)]:
        F=Field(p,irreducible(p,m))
        for _ in range(14):
            g=[];sp={0}
            while len(g)<n:
                x=rng.randrange(1,F.size)
                if x in sp:continue
                g.append(x);sp={F.add(y,F.mul(a,x)) for y in sp for a in range(F.p)}
            s=rng.choice([j for j in range(1,m) if gcd(j,m)==1])
            G=[shift(F,[g],i,s)[0] for i in range(n)]
            for k in range(2,n-2):
                for t in range(1,(n-k-1)//2+1):
                    for h in range(k):
                        eta=rng.randrange(1,F.size);C=[G[i] for i in range(k) if i!=h]
                        C.append([F.add(x,F.mul(eta,y)) for x,y in zip(G[h],G[k-1+t])])
                        S=[a for j in range(t+1) for a in shift(F,C,j,s)]
                        L=k+2*t;assert F.rank(S)==L and F.rank(S+G[:L])==L
                        Sdual=null(F,S)
                        D=null(F,[a for j in range(L) for a in shift(F,Sdual,-j,s)])
                        assert len(D)==1 and F.rank(D+[g])==1
                        if 0<h<k-1 and t>=2:
                            S=[a for j in range(t) for a in shift(F,C,j,s)]
                            assert F.rank(S)==L-1 and F.rank(S+G[:L-1])==L-1
                        cases+=1
            # Two twists with consecutive hooks and adjacent tails, cover using r=2.
            if n>=10:
                k=5;r=2;tm=2;hs=[1,2]
                C=[G[i] for i in range(k) if i not in hs]
                for h,t in zip(hs,[1,2]):
                    eta=rng.randrange(1,F.size)
                    C.append([F.add(x,F.mul(eta,y)) for x,y in zip(G[h],G[k-1+t])])
                S=[a for j in range(r+1) for a in shift(F,C,j,s)]
                L=k+tm+r;assert F.rank(S)==L and F.rank(S+G[:L])==L
                Sdual=null(F,S)
                D=null(F,[a for j in range(L) for a in shift(F,Sdual,-j,s)])
                assert len(D)==1 and F.rank(D+[g])==1
                multi+=1
        print(p,m,n,"passed")
    F=Field(2,irreducible(2,9));n=9;m=9;k=4;r=2;tm=2
    for rep in range(6):
        g=[];sp={0}
        while len(g)<n:
            x=rng.randrange(1,F.size)
            if x in sp:continue
            g.append(x);sp={F.add(y,F.mul(a,x)) for y in sp for a in range(F.p)}
        s=rng.choice([j for j in range(1,m) if gcd(j,m)==1])
        G=[shift(F,[g],i,s)[0] for i in range(n)]
        C=[G[0],G[3]]
        for h,t in [(1,1),(2,2)]:
            eta=rng.randrange(1,F.size)
            C.append([F.add(x,F.mul(eta,y)) for x,y in zip(G[h],G[k-1+t])])
        S=[a for j in range(r+1) for a in shift(F,C,j,s)]
        L=k+tm+r;assert F.rank(S)==L and F.rank(S+G[:L])==L
        Sdual=null(F,S);D=null(F,[a for j in range(L) for a in shift(F,Sdual,-j,s)])
        assert len(D)==1 and F.rank(D+[g])==1;multi+=1
    print("single-twist exact envelope+line cases:",cases,"multi:",multi)
if __name__=="__main__":run()
