from itertools import product
from fractions import Fraction
from math import prod

def determinant(A):
    A=[list(map(Fraction,row)) for row in A]
    d=Fraction(1)
    for k in range(len(A)):
        p=next((i for i in range(k,len(A)) if A[i][k]),None)
        if p is None:return Fraction(0)
        if p!=k:A[p],A[k]=A[k],A[p];d=-d
        t=A[k][k];d*=t
        for i in range(k+1,len(A)):
            q=A[i][k]/t
            for j in range(k+1,len(A)):A[i][j]-=q*A[k][j]
            A[i][k]=0
    return d

def forest(A):
    n=len(A); p=list(range(n))
    def find(x):
        while p[x]!=x:x=p[x]
        return x
    for i in range(n):
        for j in range(i+1,n):
            if not A[i][j]:
                x,y=find(i),find(j)
                if x==y:return False
                p[x]=y
    return True

def vertices(m):
    A=[[0]*m for _ in range(m)]
    sums=[0]*m
    vals=(-1,1) if m%2 else (-1,0,1)
    def rec(i):
        if i==m:
            if forest(A):yield A
            return
        for row in product(vals, repeat=m-1-i):
            if sum(row)!=-sums[i]:continue
            for j,v in enumerate(row,i+1):A[i][j]=v;A[j][i]=-v;sums[j]-=v
            if all(abs(sums[j])<=m-i-2 for j in range(i+1,m)):
                yield from rec(i+1)
            for j,v in enumerate(row,i+1):sums[j]+=v
    # Need test degree feasibility only for next vertex? For each j, it still has m-i-2 unassigned edges among others: yes.
    yield from rec(0)

for m in range(1,7):
    mx=Fraction(0); count=ties=0
    for A in vertices(m):
        count+=1
        d=determinant([[m*(i==j)-A[i][j] for j in range(m)] for i in range(m)])/m**m
        if d>mx:mx=d;ties=1
        elif d==mx:ties+=1
    print(m,count,ties,mx,flush=True)
