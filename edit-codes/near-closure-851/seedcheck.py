from itertools import combinations
from collections import Counter
for t in ('000001 023222 111102 133331 203113 222300 312211 321033 330120','000012 011130 102200 113021 120333 222111 231003 321222 333310'):
 d=Counter()
 for x,y in combinations(t.split(),2):
  assert sum(a!=b for a,b in zip(x,y))==5
  p=list(range(7))
  for i,a in enumerate(x,1):
   q=[i]
   for j,b in enumerate(y,1):q.append(min(p[j]+1,q[-1]+1,p[j-1]+(a!=b)))
   p=q
  d[p[6]]+=1
  if p[6]!=5:print(x,y,p[6])
 assert d=={4:1,5:35}
 print(sorted(d.items()))
