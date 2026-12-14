"""Exact scalar and ledger diagnostics. No geometric search."""
from fractions import Fraction as Q
from itertools import product

p=Q(3,10)
d0,d1=Q(57,50),Q(1141,1000)
s=Q(547,1000)
assert d0*d0<1+p<d1*d1 and s*s<p
r0=Q(239,200)
rad=p*(8-p)*(3*d0+1)*(d0-1)
assert rad>r0*r0
upper=(2-p)*(1+d1)-r0
lower=4*d0*s
assert upper==Q(24447,10000)<lower
assert 1+p<Q(8,7)**2<Q(5,4)**2
assert Q(19,4)> (Q(8,7)+Q(1,2))**2
print("Exact p=3/10 angular comparison:", upper, "<", lower)

# q=h=2. beta is 1 or 2 in a nonstar forest; all defect terms are integers.
rows=[]
for beta,i,u,k,G in product((1,2),range(4),range(4),range(4),range(4)):
    excess=2-beta-i-u-k-G
    if excess>=1:rows.append((beta,i,u,k,G,excess))
assert rows==[(1,0,0,0,0,1)]
print("Saturated nonstar ledger (beta,i,u,k,g-2,N-19):", rows[0])
