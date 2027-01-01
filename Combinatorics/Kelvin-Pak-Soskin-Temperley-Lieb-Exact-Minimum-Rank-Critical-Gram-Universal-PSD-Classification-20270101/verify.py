#!/usr/bin/env python3
from functools import lru_cache
from itertools import combinations
from fractions import Fraction
@lru_cache(None)
def matchings(l):
    if not l:return ((),)
    return tuple(((l[0],l[i]),)+a+b for i in range(1,len(l),2) for a in matchings(l[1:i]) for b in matchings(l[i+1:]))
def det(M):
    n=len(M);A=[list(r) for r in M];s=1;p=1
    for i in range(n-1):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None:return 0
        if j!=i:A[j],A[i]=A[i],A[j];s=-s
        a=A[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                assert (A[j][k]*a-A[j][i]*A[i][k])%p==0
                A[j][k]=(A[j][k]*a-A[j][i]*A[i][k])//p
        for j in range(i+1,n):A[j][i]=0
        p=a
    return s*A[-1][-1] if n else 1
def rank(X):
    A=[[Fraction(x) for x in row] for row in X];r=0
    for i in range(len(A[0]) if A else 0):
        j=next((j for j in range(r,len(A)) if A[j][i]),None)
        if j is None:continue
        A[j],A[r]=A[r],A[j];z=A[r][i];A[r]=[x/z for x in A[r]]
        for k in range(r+1,len(A)):
            z=A[k][i];A[k]=[a-z*b for a,b in zip(A[k],A[r])]
        r+=1
        if r==len(A):break
    return r
def trans(A):return list(map(list,zip(*A)))
def mul(A,B):return [[sum(a*b for a,b in zip(u,v)) for v in trans(B)] for u in A]
def minor(X,I,J):return det([[X[i][j] for j in J] for i in I])
def setup(n):
    M=list(matchings(tuple(range(2*n))))
    def heights(t):
        S={a for a,b in t};return tuple(2*len(S.intersection(range(k)))-k for k in range(1,2*n+1))
    M.sort(key=heights,reverse=True)
    comp=[];sets=[];blocks={}
    for k,t in enumerate(M):
        S={a for a,b in t}
        I=sorted(i for i in S if i<n);J=sorted(2*n-1-i for i in range(n,2*n) if i not in S)
        Ib=sorted(set(range(n))-set(I));Jb=sorted(set(range(n))-set(J))
        sets.append((I,J,Ib,Jb))
        comp.append([j for j in range(k) if all((a in S)!=(b in S) for a,b in M[j])])
        assert all(not all((a in S)!=(b in S) for a,b in rho) for rho in M[k+1:])
        l=tuple(sorted((a,b) for a,b in t if b<n));r=tuple(sorted((2*n-1-b,2*n-1-a) for a,b in t if a>=n))
        blocks.setdefault(len(l),[]).append((k,l,r))
    maps={}
    for m,data in blocks.items():
        patterns=sorted({a for _,a,b in data});dic={a:i for i,a in enumerate(patterns)}
        maps[m]=(patterns,[(k,dic[a],dic[b]) for k,a,b in data])
    return M,sets,comp,maps
def vals(X,sets,comp):
    v=[]
    for (I,J,Ib,Jb),c in zip(sets,comp):
        v.append(minor(X,I,J)*minor(X,Ib,Jb)-sum(v[i] for i in c))
    return v
def Y(v,mp):
    d=len(mp[0]);A=[[0]*d for _ in range(d)]
    for k,a,b in mp[1]:A[a][b]=v[k]
    return A
def witness(n,t):
    top=sorted((a,b) for a,b in t if b<n);bottom=sorted((2*n-1-b,2*n-1-a) for a,b in t if a>=n)
    A=[[0]*n for _ in range(n)]
    for (a,b),(c,d) in zip(top,bottom):
        for i in (a,b):
            for j in (c,d):A[i][j]=1
    for a,b in t:
        if a<n<=b:A[a][2*n-1-b]=1
    return A,n-len(top)
witnesses=coeffs=sharp=0
for n in range(1,7):
    M,S,C,P=setup(n)
    for k,t in enumerate(M):
        X,r=witness(n,t);assert rank(X)==r
        v=vals(X,S,C);assert abs(v[k])==1 and all(z==0 for j,z in enumerate(v) if j!=k)
        witnesses+=1;coeffs+=len(v)
    for m,mp in sorted(P.items()):
        t=n-m
        # U=[I; D] with D Vandermonde rows powers 0..m-1.
        U=[[int(i==j) for j in range(t)] for i in range(t)]+[[(j+1)**i for j in range(t)] for i in range(m)]
        X=mul(U,trans(U));assert rank(X)==t
        v=vals(X,S,C);A=Y(v,mp);assert rank(A)==len(list(combinations(range(t),m)))
        # All larger through counts vanish.
        for m2 in range(m):assert all(v[k]==0 for k,_,_ in P[m2][1])
        # Symmetric PSD via all principal minors for inexpensive n.
        assert A==trans(A)
        # PSD by exact rational pivot elimination with zero row test
        B=[[Fraction(z) for z in row] for row in A]
        while B:
            j=next((i for i in range(len(B)) if B[i][i]>0),None)
            if j is None:assert all(z==0 for row in B for z in row);break
            B[0],B[j]=B[j],B[0]
            for row in B:row[0],row[j]=row[j],row[0]
            z=B[0][0];B=[[B[i][k]-B[i][0]*B[0][k]/z for k in range(1,len(B))] for i in range(1,len(B))]
            assert all(B[i][i]>=0 for i in range(len(B)))
        sharp+=1
print('isolating witnesses',witnesses,'coefficients',coeffs,'sharp Gram ranks',sharp)
Z=[[1,0,1],[1,1,0],[1,1,1],[1,0,1]]
X=mul(Z,trans(Z));assert rank(X)==3
M,S,C,P=setup(4);v=vals(X,S,C);A=Y(v,P[2]);assert A==[[-4,2],[2,4]]
print('PSD rank-3 counterexample',X,'link matrix',A,'PASS')

