from fractions import Fraction as F
from math import factorial

n = 12
def cf(A,j):
    return A[j] if 0<=j<len(A) else F(0)
def plus(*lists):
    return [sum(cf(A,j) for A in lists) for j in range(n)]
def prod(A,B):
    return [sum(cf(A,j)*cf(B,k-j) for j in range(k+1)) for k in range(n)]
def addcoef(A,v):
    return [a*v for a in A]
def pw(A,j):
    return [F(1)] if not j else prod(A,pw(A,j-1))
def inv(A):
    B = [1/A[0]]
    for k in range(1,n):
        B.append(-sum(A[i]*B[k-i] for i in range(1,k+1))/A[0])
    return B
def compose(A,T):
    return plus(*(addcoef(pw(T,j), A[j]) for j in range(n)))
def ratio(A):
    B=inv(A)
    G=[F(0)]*n
    Y=[F(0),F(1)]
    G[2]=-A[1]/2
    for k in range(2,n-2):
        G[k+1]=-(compose(G,plus(Y,G))[k+2]-prod(G,compose(B,plus(Y,G)))[k+2])/(F(k+1)*G[2])
    # solve theta(Y+G)-theta(Y) degree by degree as Laurent difference
    U=[F(1)]+G[2:]+[F(0)]
    V=plus(U,[F(-1)])
    pole=addcoef(inv(U)[1:],-1/G[2])
    log=plus(*(addcoef(pw(V,j),F((-1)**(j+1),j)) for j in range(1,n)))
    h=-pole[1]/log[1]
    residual=plus(pole,addcoef(log,h))
    dtheta=[1/G[2],h]
    for j in range(1,n-4):
        b=-residual[j+1]/(j*G[2])
        dtheta.append(j*b)
        residual=plus(residual,addcoef(plus(pw(plus(Y,G),j),addcoef(pw(Y,j),-1)),b))
    return prod(prod(A,G[2:]),dtheta)
a=F(5,4)
A=[F(1),-2*a]+[F(j+1,j+3) for j in range(2,n)]
B=ratio(A)
print('normalized rates first terms',B[:4])
assert B[:3]==[F(1),-a,A[2]/2]
for k in range(2,n-3):
    A1=A[:]
    b=F(2*k+1,k)
    A1[k]+=b*(-1)**k
    B1=ratio(A1)
    assert B1[:k]==B[:k] and B1[k]-B[k]==b*(-1)**k/2
    print('degree',k,'pass')
