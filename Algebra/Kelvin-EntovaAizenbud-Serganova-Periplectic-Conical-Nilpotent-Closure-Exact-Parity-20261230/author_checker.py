#!/usr/bin/env python3
from fractions import Fraction as F
def zeros(n,m): return [[0]*m for _ in range(n)]
def tr(a): return list(map(list,zip(*a)))
def mul(a,b):
    c=zeros(len(a),len(b[0]))
    for i,row in enumerate(a):
        for j,x in enumerate(row):
            if x:
                for k,y in enumerate(b[j]):
                    if y:c[i][k]+=x*y
    return c
def rank(a):
    a=[list(map(F,row)) for row in a];n=len(a);m=len(a[0]);r=0
    for j in range(m):
        p=next((i for i in range(r,n) if a[i][j]),None)
        if p is None:continue
        a[r],a[p]=a[p],a[r]
        for i in range(r+1,n):
            if a[i][j]:
                q=a[i][j]/a[r][j]
                a[i]=[x-q*y for x,y in zip(a[i],a[r])]
        r+=1
    return r
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
checks=0
for n in range(3,27):
    k=1 if n%2 else 2;s=n-k
    J=zeros(s,s);N=zeros(s,s)
    for i in range(s):J[i][s-1-i]=(-1)**i
    for i in range(s-1):N[i+1][i]=1
    A=mul(N,[[-a for a in row] for row in J])
    assert A==tr(A) and mul(A,J)==N
    B=zeros(n,n);C=zeros(n,n)
    for i in range(s):
        for j in range(s):B[i][j]=A[i][j];C[i][j]=J[i][j]
    if k==1:B[s][s]=1
    else:B[0][s]=B[s][0]=1
    assert B==tr(B)
    assert C==[[-a for a in row] for row in tr(C)]
    assert rank(B)==n-1 and rank(C)==s
    X=[zeros(n,n)[i]+B[i] for i in range(n)]+[C[i]+zeros(n,n)[i] for i in range(n)]
    lengths=[2*n-2,2] if k==1 else [2*n-2,1,1]
    power=eye(2*n)
    for j in range(2*n+1):
        assert rank(power)==sum(max(l-j,0) for l in lengths),(n,j,rank(power))
        power=mul(power,X)
        checks+=1
print('PASS 24 explicit rational matrix pairs;',checks,'exact rank-of-power checks')
