from fractions import Fraction as F
from math import factorial
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
D=F('1.092')
assert c6(F('.291'))>(D+1)/(2*D)
assert c6(F('.413'))>1/D
assert 8*F('.291')+2*F('.413')>F(22,7)
assert F('1.732')**2<3
assert F('.105')**2+F('1.732')*F('.105')>D**2-1
assert D+3*F('.105')<F('1.732') and F(16,15)>10*F('.105')
assert F(1,169)+F('1.732')/13>F(16,15)**2-1
print("retained ten-vertex angle, support-normal and far-pair scale: exact")
expected=[
 (0,0,10,8,5,1),(0,1,10,9,7,1),(1,0,9,7,3,0),(1,1,9,8,5,0),(2,0,8,6,1,0)
]
out=[]
for u in range(5):
 A,I=10+u,11-u
 for i in range(5-u):
  if u<3 and i!=1:
   continue
  G=(0,3)[i]
  B=I-i
  Fmax=min(A,I)+u+B+G-22
  if u>=3:
   assert Fmax<0
   continue
  assert Fmax<=1
  for f in range(Fmax+1):
   k=22-B-G-i-2*u+f
   E=max(0,2*k-11)
   cap=max(0,B-9)*max(0,B-8)//2
   out.append((u,f,B,k,E,cap))
   assert E>cap
assert out==expected
for row in out:
 print(*row)
print("five one-pin boundary rows excluded; three-omission roster by count")
