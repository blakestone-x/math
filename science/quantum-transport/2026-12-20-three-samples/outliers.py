"""Exact conditioning bounds for punctured phase schedules."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb

def rows(n,m,a,b):
    c=Q(a*a-b*b,a*a+b*b)
    s=Q(2*a*b,a*a+b*b)
    assert c*c+s*s==1
    x,y=Q(1),Q()
    for j in range(n):
        yield [Q(j**l) for l in range(m)]+[x,-y,x*x-y*y,-2*x*y]
        x,y=c*x-s*y,s*x+c*y

def inverse(A):
    n=len(A)
    A=[row+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        k=next(k for k in range(i,n) if A[k][i])
        A[i],A[k]=A[k],A[i]
        A[i]=[x/A[i][i] for x in A[i]]
        for k in range(n):
            if k!=i:
                A[k]=[x-A[k][i]*y for x,y in zip(A[k],A[i])]
    return [row[n:] for row in A]

def normbound(A):
    X=inverse(A)
    return max(sum(map(abs,X[i]))+sum(map(abs,X[i+1])) for i in (-4,-2))

def certify(d,s,e,a,b,q):
    n=d+5+2*s+e
    m=d+1
    assert q>n and all(q%i for i in range(2,q))
    assert a*b%q!=0 and (a*a+b*b)%q==0
    R=list(rows(n,m,a,b))
    bound=max(normbound(list(A)) for A in combinations(R,m+4))
    upper=-(-bound.numerator//bound.denominator)
    print("degree",d,"replacements",s,"erasures",e,"scheduled",n,"subsets",comb(n,m+4),
          "a,b,q",a,b,q,"M <=",upper)

if __name__=='__main__':
    for d,s,e in [(0,1,0),(1,1,1),(2,1,0),(0,2,0),(1,2,1)]:
        certify(d,s,e,5,3,17)
