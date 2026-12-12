"""Independent exact labelled count and bivariate coefficient checks."""
from math import comb, factorial
from fractions import Fraction as F
N=45
# R counts ordered levels in decreasing size order (levels of tied size
# are still ordered). Appending a final level of current size k gives
# binomial(m,k) choices of its labels.
R=[1]+[0]*N
for k in range(1,N+1):
    for m in range(k,N+1): R[m]+=comb(m,k)*R[m-k]
Q=[[0]*(N+1) for _ in range(N+1)]
Q[0][0]=1
for n in range(1,N+1):
    for k in range(1,n+1):
        Q[n][k]=sum(comb(n-1,j-1)*R[j]*Q[n-j][k-1] for j in range(1,n+1))
assert [sum(row) for row in Q[:4]]==[1,1,4,20]
published=[1,4,20,133,1047,9754,103203,1229330,16198452,234110702,3675679471,62287376870,1132138152251,21963847972941,452786198062541,9881445268293457,227522503290656371,5510876754647261442,140040543831299600637,3724688873146823853387]
assert [sum(row) for row in Q[1:21]]==published
# Separately form the ordinary series of the factorial-normalized counts.
r=[F(1)]+[F(0)]*N
for k in range(1,N+1):
    for j in range(k,N+1):r[j]+=r[j-k]/factorial(k)
assert all(r[n]*factorial(n)==R[n] for n in range(N+1))
s=[F(1)]+[F(0)]*N
assert Q[0][0]==1 and all(x==0 for x in Q[1][2:])
for k in range(1,N+1):
    s=[sum((s[n-i]*r[i] for i in range(1,n+1)),F(0))/k for n in range(N+1)]
    assert all(s[n]*factorial(n)==Q[n][k] for n in range(N+1))
print(f'PASS {N+1} labelled clique counts and {N*(N+1)} marked society coefficients; 20 canonical OEIS values.')
