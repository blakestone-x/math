"""Exact independent diagnostic: labeled branch enumeration, renewal and Hankel determinants."""
from collections import defaultdict
from fractions import Fraction
from math import comb

def direct(a,b,P,Q,n=6):
    d={(a,b):1}
    hs=[1]
    for t in range(1,3*n+1):
        nxt=defaultdict(int)
        for (x,y),w in d.items():
            nxt[y,x+y]+=P*w
            nxt[y,abs(x-y)]+=Q*w
        d=nxt
        if t%3==0:
            hs.append(d.get((a,b),0))
        else:
            assert d.get((a,b),0)==0
    return hs

def series(P,Q,n):
    # weighted integer counts; q-detour has two free labels
    r=P*Q**2
    q=Q*(P+Q)**2
    F=[comb(3*k,k)//(2*k+1)*r**k for k in range(n+1)]
    F2=[sum(F[j]*F[k-j] for j in range(k+1)) for k in range(n)]
    h=[0]+[r*(F2[k-1]+sum(F[j]*q**(k-1-j) for j in range(k))) for k in range(1,n+1)]
    B=[1]
    for k in range(1,n+1):
        B.append(sum(h[j]*B[k-j] for j in range(1,k+1)))
    return B

def det(A):
    A=[list(map(Fraction,r)) for r in A]
    D=Fraction(1)
    for i in range(len(A)):
        j=next((j for j in range(i,len(A)) if A[j][i]),None)
        if j is None:
            return 0
        if j!=i:
            A[i],A[j]=A[j],A[i]
            D=-D
        p=A[i][i]
        D*=p
        for j in range(i+1,len(A)):
            k=A[j][i]/p
            for l in range(i+1,len(A)):
                A[j][l]-=k*A[i][l]
    return D

for P,Q in [(1,10),(1,4),(1,1),(4,1),(10,1)]:
    a=direct(1,2,P,Q); b=direct(2,1,P,Q); c=series(P,Q,6)
    assert a==b==c
    print(f"bias {P}/{P+Q}: both starts through 18 steps and off-period zeros PASS")
a=series(1,1,12)
assert a[:8]==[1,2,11,66,403,2480,15348,95446]
ds=[int(det([[a[i+j] for j in range(k)] for i in range(k)])) for k in range(1,8)]
assert ds==[1,7,38,1114,32901,6119010,-246751836]
print("fair counts:",a[:8])
print("fair Hankel determinants:",ds)
