#!/usr/bin/env python3
from itertools import product, combinations
from math import comb

class Field:
    def __init__(self,q,mod=0):
        self.q=q; self.mod=mod
        self.add=[[a^b if mod else (a+b)%q for b in range(q)] for a in range(q)]
        self.neg=[a if mod else (-a)%q for a in range(q)]
        def mul(a,b):
            if not mod:return a*b%q
            v=0
            while b:
                if b&1:v^=a
                b>>=1;a<<=1
                if a&q:a^=mod
            return v
        self.mul=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.inv=[0]+[next(b for b in range(1,q) if self.mul[a][b]==1) for a in range(1,q)]
    def sub(self,a,b):return self.add[a][self.neg[b]]
    def rank(self,A):
        if not A:return 0
        A=[row[:] for row in A];r=0
        for c in range(len(A[0])):
            z=next((j for j in range(r,len(A)) if A[j][c]),None)
            if z is None:continue
            A[r],A[z]=A[z],A[r]
            inv=self.inv[A[r][c]]
            A[r]=[self.mul[inv][v] for v in A[r]]
            for j in range(r+1,len(A)):
                f=A[j][c]
                if f:
                    A[j]=[self.sub(x,self.mul[f][y]) for x,y in zip(A[j],A[r])]
            r+=1
            if r==len(A):break
        return r
    def det(self,A):
        A=[row[:] for row in A];v=1
        for i in range(len(A)):
            j=next((j for j in range(i,len(A)) if A[j][i]),None)
            if j is None:return 0
            if j!=i:
                A[i],A[j]=A[j],A[i];v=self.neg[v]
            p=A[i][i];v=self.mul[v][p];pinv=self.inv[p]
            for j in range(i+1,len(A)):
                f=self.mul[A[j][i]][pinv]
                if f:
                    A[j]=[self.sub(x,self.mul[f][y]) for x,y in zip(A[j],A[i])]
        return v
    def dot(self,a,b):
        v=0
        for x,y in zip(a,b):v=self.add[v][self.mul[x][y]]
        return v

def H(F,cols):
    t=len(cols); pairs=list(combinations(range(t),2)); n=t+2
    U=[[int(i==j) for j in range(t)] for i in range(t)]+[list(row) for row in zip(*cols)]
    h=[]
    for i,j in combinations(range(n),2):
        # Direct complement determinants, not the projective formula.
        a=F.det([U[k] for k in range(n) if k not in (i,j)])
        if a:
            h.append([F.mul[a][F.sub(F.mul[U[i][k]][U[j][l]],F.mul[U[i][l]][U[j][k]])] for k,l in pairs])
    return h

def penalty(q,t):
    if t<=2*q:return 0
    a,b=divmod(t-2*q,q+1)
    return (q+1)*a*(a+1)//2+(a+1)*b

def expected(q,t): return comb(t,2)-penalty(q,t)

def direction(F,c):
    a,b=c
    if not a:return None if not b else (0,1)
    return (1,F.mul[F.inv[a]][b])

def factor_expected(F,cols):
    counts={}
    for c in cols:
        g=direction(F,c)
        if g is not None:counts[g]=counts.get(g,0)+1
    k=sum(counts.values())
    return comb(k,2)-sum(comb(v,2)-((v-1) if all(g) else 0) for g,v in counts.items())

def construct(F,t):
    q=F.q
    dirs=[(1,0),(0,1)]+[(1,i) for i in range(1,q)]
    cap=[1,1]+[2]*(q-1)
    if t<=2*q:
        cols=[g for g,k in zip(dirs,cap) for _ in range(k)][:t]
        return cols,cols[:]
    a,b=divmod(t-2*q,q+1); sizes=[k+a for k in cap]
    order=list(range(q+1))
    if q==2 and a%2==0:order=[2,0,1]
    for i in order[:b]:sizes[i]+=1
    cols=[g for g,k in zip(dirs,sizes) for _ in range(k)]
    if q==2:
        if a%2==0 and b==0:
            assert a>=2
            k=sizes[0]
            other=[(1,1)]*k+[(0,1)]*k+[(1,0)]*k+[(1,1)]
            assert len(other)==t
            return cols,other
        return cols,cols[:]
    other=cols[:];start=0
    for g,k in zip(dirs,sizes):
        if all(g):
            # scale final entry so the coordinate scalar vectors have nonzero dot
            lam=next(x for x in range(1,q) if F.dot([1]*k,[1]*(k-1)+[x]))
            other[start+k-1]=tuple(F.mul[lam][x] for x in g)
        start+=k
    return cols,other

exhaustive=constructions=0
for q,mod in [(2,0),(3,0),(4,7),(5,0),(7,0),(8,11)]:
    F=Field(q,mod)
    lim=5 if q==2 else 3 if q==3 else 2
    for t in range(2,lim+1):
        best=0
        for cols in product(list(product(range(q),repeat=2)),repeat=t):
            actual=F.rank(H(F,cols))
            assert actual==factor_expected(F,cols),(q,t,cols,actual)
            best=max(best,actual);exhaustive+=1
        assert best==expected(q,t)
    # Include F2 exceptional balanced sizes t=10 and t=16 and other field thresholds.
    for t in range(2,17 if q==2 else min(19,2*q+9)):
        D,E=construct(F,t);h=H(F,D);g=H(F,E);bound=expected(q,t)
        assert F.rank(h)==F.rank(g)==bound,(q,t,"factors")
        assert F.rank([[F.dot(x,y) for y in g] for x in h])==bound,(q,t,"pairing")
        constructions+=1
    print("field",q,"PASS")
print("exhaustive factor configurations",exhaustive,"sharp pairing constructions",constructions,"PASS")

