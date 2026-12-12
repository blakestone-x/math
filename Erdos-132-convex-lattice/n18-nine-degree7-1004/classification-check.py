from fractions import Fraction as F
from itertools import combinations
from math import ceil
hits=[]
for p in range(1,7):
 r=7-p
 for twice_b in range(3,2*p,2):
  b=F(twice_b,2);T={F(k)for k in range(p+1)}|{b+k for k in range(r)}
  assert len(T)==8 and min(T-{0})==1
  diffs={abs(x-y)for x,y in combinations(T,2)}
  formula=max(p,r-1)+ceil(max(b+r-1,p-b));assert len(diffs)==formula
  if formula<=8:hits.append((p,r,b))
assert hits==[(3,4,F(3,2)),(4,3,F(3,2))]
shapes=[set(range(8))]+[set(range(9))-{j}for j in range(1,8)]+[{0,2,3,4,5,6,7,9}]
assert [len({abs(a-b)for a,b in combinations(T,2)})for T in shapes]==[7]+[8]*8
print('PASS two half-integral cases; all nine listed shapes have the asserted seven/eight positive differences.')
