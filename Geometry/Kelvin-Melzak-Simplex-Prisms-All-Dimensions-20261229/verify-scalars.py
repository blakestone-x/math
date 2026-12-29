from fractions import Fraction as F
for lo,hi,c,goal,poly in [
 (F(523,1000),F(524,1000),F(3,4),F(1,81),lambda p:9*p*p-20*p+8),
 (F(464,1000),F(465,1000),F(1,2),F(8,729),lambda p:3*p*p-10*p+4)]:
 assert poly(lo)>0>poly(hi)
 u=hi**4*(1-2*lo+c*lo*lo)
 assert u<goal
 print(u,goal)
assert F(1,675**2*15)<F(2,2592**2)
assert F(194481,16000000)<F(1,81)
print('all exact inequalities verified')
from math import comb
# Coefficientwise nonnegativity for the analytic all-d simplex-prism envelope.
for q in range(3,65):
 b=[F(comb(q,2*j),2*j+1) for j in range(q//2+1)]
 assert b[1]>=b[0]
 assert all((j+1)*(b[j+1] if j+1<len(b) else 0)+(j-1)*b[j]>=0 for j in range(1,len(b)))
print("62 exact polynomial coefficient checks passed")
