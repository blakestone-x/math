"""Exact algebraic checks of the rank-one Gaussian projection covariance."""
from fractions import Fraction as F
from itertools import product
import random
rng=random.Random(7001)
checks=0
for n in range(2,21):
  for _ in range(20):
    # Stereographic rational unit vector; no floating-point rounding.
    t=[F(rng.randrange(1,20),rng.randrange(1,20)) for i in range(n-1)]
    d=1+sum(x*x for x in t)
    w=[2*x/d for x in t]+[(1-sum(x*x for x in t))/d]
    assert sum(x*x for x in w)==1
    P=[[F(i==j)-w[i]*w[j] for j in range(n)] for i in range(n)]
    assert all(sum(P[i][k]*P[k][j] for k in range(n))==P[i][j] for i,j in product(range(n),repeat=2))
    assert all(sum(P[i][j]*w[j] for j in range(n))==0 for i in range(n))
    assert sum(P[i][i] for i in range(n))==n-1 and all(P[i][i]==1-w[i]**2 for i in range(n))
    checks+=1
print('Exact rank-one Gaussian projection systems:',checks)
