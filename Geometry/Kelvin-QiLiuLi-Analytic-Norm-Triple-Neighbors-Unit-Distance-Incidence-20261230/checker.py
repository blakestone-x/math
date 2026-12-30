# Finite exact checks of the exposed-difference and circular-graph certificates.
# Analytic finiteness, smooth gauge, and existence of large-p coefficients
# are mathematical proofs in the associated manuscript, not numerical tests.
from fractions import Fraction as Q
from itertools import combinations
import random
def dot(a,b):return sum(x*y for x,y in zip(a,b))
nex=checks=0
for k in range(1,13):
 for m in range(1,13):
  S=[Q(i,k+1) for i in range(1,k+1)]
  T=[Q(j,m+1) for j in range(1,m+1)]
  D={(i,j):(10-s*s-t*t,-s,t) for i,s in enumerate(S) for j,t in enumerate(T)}
  assert len(set(D.values()))==k*m
  for (i,j),d in D.items():
   s,t=S[i],T[j];n=(1,-2*s,2*t)
   assert d[0]+d[1]**2+d[2]**2==10 and d[0]>8
   vmax=dot(n,d)
   for (a,b),e in D.items():
    v=dot(n,e)
    assert v==10+s*s+t*t-(S[a]-s)**2-(T[b]-t)**2
    assert v>8 and v<=vmax and (v==vmax)==((a,b)==(i,j))
    assert -v<vmax
    checks+=1
  nex+=1
print('exposure grids',nex,'exact dot checks',checks)
cc=bc=0
for q in range(2,301):
 p=6*q-1
 def edge(a,b):
  d=abs(a-b);return min(d,p-d)>=q
 C=[q,2*q,3*q,4*q,5*q]
 assert all(edge(a,b) for a,b in combinations(C,2))
 for j in range(1,q):
  assert not edge(0,j)
  assert 0 not in C and j not in C
  assert all(edge(0,a) or edge(j,a) for a in C)
  cc+=1
 A=[0,1,2];B=list(range(q+2,5*q))
 assert len(B)==4*q-2 and not set(A)&set(B)
 assert all(edge(a,b) for a in A for b in B)
 bc+=len(A)*len(B)
print('q cases',299,'collapse witnesses',cc,'biclique checks',bc)
