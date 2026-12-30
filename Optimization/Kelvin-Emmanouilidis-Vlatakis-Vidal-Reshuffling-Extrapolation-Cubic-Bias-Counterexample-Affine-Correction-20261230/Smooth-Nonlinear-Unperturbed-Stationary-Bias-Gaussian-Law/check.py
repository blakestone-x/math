#!/usr/bin/env python3
"""Exact finite diagnostics for nonlinear RR mean and centered covariance."""
from random import Random
from math import factorial
import itertools as it
import sympy as s

rng=Random(62011)
d=2
Nfixtures=Nperms=Nassert=0

def bilinear(H,x,y):
    return s.Matrix([(x.T*h*y)[0] for h in H])

for n in range(2,6):
  for t in range(3):
    A=[]; H=[]; b=[]
    for i in range(n):
      A.append(s.Matrix([[rng.randrange(4,8),rng.randrange(-2,3)],
                         [rng.randrange(-2,3),rng.randrange(4,8)]]))
      H.append(tuple(s.Matrix([[rng.randrange(-2,3), (z:=rng.randrange(-2,3))],
                                [z,rng.randrange(-2,3)]]) for _ in range(d)))
      if i<n-1:b.append(s.Matrix([rng.randrange(-3,4),rng.randrange(-3,4)]))
    b.append(-sum(b,s.zeros(d,1)))
    S=sum(A,s.zeros(d)); Htot=tuple(sum((H[i][j] for i in range(n)),s.zeros(d)) for j in range(d))
    B2=sum((A[j]*b[i] for i,j in it.permutations(range(n),2)),s.zeros(d,1))/2
    B3=sum((A[k]*A[j]*b[i] for i,j,k in it.permutations(range(n),3)),s.zeros(d,1))/6
    D3=(sum((bilinear(H[k],b[i],b[i]) for k,i in it.permutations(range(n),2)),s.zeros(d,1))/4+
        sum((bilinear(H[k],b[i],b[j]) for i,j,k in it.permutations(range(n),3)),s.zeros(d,1))/6)
    D3alt=(sum((bilinear(H[k],b[i],b[i]) for k in range(n) for i in range(n)),s.zeros(d,1))+
           sum((bilinear(H[k],b[k],b[k]) for k in range(n)),s.zeros(d,1)))/12
    assert D3==D3alt; Nassert+=1
    def L2(x):
      return sum((A[j]*A[i]*x+bilinear(H[j],x,b[i]) for i,j in it.permutations(range(n),2)),s.zeros(d,1))/2
    u=S.inv()*B2
    v=S.inv()*(L2(u)-bilinear(Htot,u,u)/2-B3-D3)
    # Independently expand literal step x <- x-g*(b+A x+H[x,x]/2) at 
    # x=g*u+g²*v, keeping coefficients of g, g², g³.
    # At each step x0=0 and coefficients (x1,x2,x3) updated exactly.
    drift1=s.zeros(d,1); drift2=s.zeros(d,1); drift3=s.zeros(d,1)
    bperm=[]
    for perm in it.permutations(range(n)):
      x1,x2,x3=u.copy(),v.copy(),s.zeros(d,1)
      for i in perm:
        x1,x2,x3=x1-b[i],x2-A[i]*x1,x3-A[i]*x2-bilinear(H[i],x1,x1)/2
      drift1+=x1-u; drift2+=x2-v; drift3+=x3
      z=sum((A[perm[j]]*b[perm[i]] for j in range(n) for i in range(j)),s.zeros(d,1))
      bperm.append(z)
      Nperms+=1
    assert drift1==s.zeros(d,1);assert drift2==s.zeros(d,1);assert drift3==s.zeros(d,1);Nassert+=3
    # Covariance from all literal permutations, versus shared-vertex formula.
    assert sum(bperm,s.zeros(d,1))/factorial(n)==B2;Nassert+=1
    cov=sum(((z-B2)*(z-B2).T for z in bperm),s.zeros(d))/factorial(n)
    ds=[A[j]*b[i]-A[i]*b[j] for i,j in it.combinations(range(n),2)]
    ts=[S*x for x in b]
    cov2=sum((v*v.T for v in ds+ts),s.zeros(d))/12
    assert cov==cov2;Nassert+=1
    Nfixtures+=1
print(f"PASS nonlinear fixtures={Nfixtures}, permutations={Nperms}, exact identity checks={Nassert}.")

