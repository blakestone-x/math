from fractions import Fraction as F
from math import factorial
from itertools import combinations
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
D=F('1.115')
assert c6(F('.322'))>(D+1)/(2*D) and c6(F('.458'))>1/D
assert F('6.928')**2<48 and F('6.928')*F('.322')+2*F('.458')>F(22,7)
assert F('.131')**2+F('1.732')*F('.131')>D*D-1
assert F('1.732')**2<3 and D+3*F('.131')<F('1.732') and F(16,15)>8*F('.131')
for s in range(6):
 assert max(1+min(abs(k-j) for j in range(s,s+3)) for k in range(8))<=6
assert 7+3*(9-8)==10
assert all(any(set(range(k,k+4))<=set(Q) for k in range(1,5))
           for Q in combinations(range(1,8),7))
assert [Q for Q in combinations(range(9),5) if all(b-a>1 for a,b in zip(Q,Q[1:]))]==[(0,2,4,6,8)]
assert 8-2*(9-6)==2
assert all(6-(7-L)>max((L+1)//2,L//2) for L in (5,6))
print("angular scale, isolate geodesic, original sibling and retained-run guards: exact")
for u in (3,4):
 for i in range(6-u):
  I=12-u;B=I-i;G=(0,3,6)[i]
  fmax=I+u+B+G-22
  if i==0: assert fmax<0
  if (u,i)==(4,1):assert (fmax,u+i+2)==(0,7)
  if (u,i)==(3,1):assert (fmax,u+i+2)==(1,6)
  if (u,i)==(3,2):
   J=7
   assert I-2+u+B+G-22==1 and I-1+u+B+G-22==2
   assert J==B==u+i+2
  print(u,i,I,B,fmax)
