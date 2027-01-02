"""Exact finite arithmetic checks of the divided-moment constants and Legendre moments."""
from fractions import Fraction as F
from math import factorial, prod
import random,json

def solve(A,b):
    M=[list(map(F,row))+[F(y)] for row,y in zip(A,b)]
    n=len(b)
    for i in range(n):
        j=next(j for j in range(i,n) if M[j][i])
        M[i],M[j]=M[j],M[i]
        a=M[i][i];M[i]=[v/a for v in M[i]]
        for j in range(n):
            if j!=i:
                a=M[j][i]
                M[j]=[v-a*w for v,w in zip(M[j],M[i])]
    return [row[-1] for row in M]

def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return c

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):c[i+j]+=v*w
    return c

def scale(a,b):return [F(b)*v for v in a]
def shifted_legendre(k):
    if k==0:return [F(1)]
    P=[F(1)];Q=[F(-1),F(2)]
    for j in range(1,k):
        P,Q=Q,scale(add(scale(mul([F(-1),F(2)],Q),2*j+1),scale(P,-j)),F(1,j+1))
    return Q
def moment(p,k):return sum(v/F(i+k+1) for i,v in enumerate(p))
rng=random.Random(20270102)
cases=0
for d in range(1,9):
    for _ in range(25):
        rates=sorted(F(x,7) for x in rng.sample(range(1,161),d))
        V=[[(-r)**j/F(factorial(j)) for j in range(d)] for r in rates]
        beta=solve(V,[1/r for r in rates])
        assert beta[-1]==F(factorial(d-1))/prod(rates)
        p=shifted_legendre(d-1)
        for j in range(d-1):assert moment(p,j)==0
        assert moment(p,d-1)==F(factorial(d-1)**2,factorial(2*d-1))
        assert moment(mul(p,p),0)==F(1,2*d-1)
        coeff=F(factorial(2*d-1))/(F(factorial(d-1))*prod(rates))
        v=scale(p,coeff)
        assert moment(v,d-1)==beta[-1]
        C=sum(rates)/2*moment(mul(v,v),0)
        assert C==sum(rates)/F(2*(2*d-1))*coeff**2
        cases+=1
print(json.dumps({"status":"PASS","rate_vectors":cases,"dimensions":"1..8","scope":"exact Vandermonde coefficient and shifted-Legendre moment/norm identities; not numerical nonlinear-control verification"},indent=2))
