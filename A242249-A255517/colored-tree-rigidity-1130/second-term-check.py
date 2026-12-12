"""Independent exact Euler-transform counts for the diagonal rigidity correction."""
from fractions import Fraction
from math import exp,log

def F(n,k,s):
    b=[0]*(n+1)
    b[1]=k
    L=[0]*n
    for j in range(1,n):
        for d in range(j,n,j): L[d]+=j*b[j]*(s if d//j%2==0 else 1)
        b[j+1],r=divmod(sum(L[d]*b[j+1-d] for d in range(1,j+1)),j)
        assert r==0
    return b[n]
a=exp(-2)
for n in [20,40,80,160,320]:
    q=Fraction(F(n,n,-1),F(n,n,1))
    z=log(float(q))
    print(n,'exact ratio rounded',float(q),'scaled second correction',n*(z+a),
          'remaining O(n^-2) diagnostic',n*n*(z+a+(a+a*a)/n))
print('Second correction prediction',-a-a*a)
