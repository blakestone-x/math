from itertools import combinations
from sympy import Matrix
from math import gcd
import json
rows=[]
for length in [8,9,10]:
 for inside in combinations(range(1,length),7):
  A=(0,)+inside+(length,);g=0
  for a in A:g=gcd(g,a)
  assert g==1
  differences={b-a for a,b in combinations(A,2)}
  if len(differences)>9:continue
  first={};relations=[]
  for i,j in combinations(range(9),2):
   d=A[j]-A[i];row=[0]*9;row[i]=-1;row[j]=1
   if d in first:relations.append([u-v for u,v in zip(row,first[d])])
   else:first[d]=row
  rank=Matrix(relations).rank();assert rank==7
  rows.append(dict(A=A,differences=sorted(differences),relation_rank=rank))
expected=[tuple(range(9))]+[tuple(a for a in range(10) if a!=missing) for missing in range(1,9)]+[(0,2,3,4,5,6,7,8,10)]
assert len(rows)==10 and {tuple(r['A']) for r in rows}==set(expected)
json.dump(rows,open('classification.json','w'));print('PASS ten normalized integer patterns, all equal-difference relation matrices have rank7.')
for r in rows:print(r)
