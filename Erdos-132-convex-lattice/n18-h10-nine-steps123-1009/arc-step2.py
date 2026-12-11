"""Recover the exact circular arcs from all step-two terminal words."""
from itertools import combinations,accumulate
from fractions import Fraction as Q
import json
from pathlib import Path

E=list(combinations(range(10),2))
idx={e:i for i,e in enumerate(E)}
rows=json.loads(Path('masks-10-2.json.circle-terminal').read_text())
words=sorted({tuple(w) for r in rows for w in r['words']})
assert len(words)==14
arc=[2,3,4,5,6,7,8,9,0]
seen=set()
for w in words:
 def rank(i,j):return w[idx[tuple(sorted((i,j)))]]
 assert sum(r==8 for r in w)==11
 assert all(rank(1,j)==8 for j in arc)
 assert rank(0,2)==9
 byrank={}
 for i,j in combinations(range(9),2):
  byrank.setdefault(rank(arc[i],arc[j]),[]).append([int(i<=k<j) for k in range(8)])
 rows=[[Q(a-b) for a,b in zip(v,L[0])]+[Q(0)] for L in byrank.values() for v in L[1:]]
 rows += [[Q(a) for a in byrank[8][0]]+[Q(1)]]
 for i in range(8):
  p=next(j for j in range(i,len(rows)) if rows[j][i])
  rows[i],rows[p]=rows[p],rows[i]
  factor=rows[i][i]; rows[i]=[x/factor for x in rows[i]]
  for j in range(len(rows)):
   if j!=i:
    f=rows[j][i];rows[j]=[x-f*y for x,y in zip(rows[j],rows[i])]
 assert all(not any(r) for r in rows[8:])
 g=tuple(r[-1] for r in rows[:8])
 assert min(g)>0 and sum(g)<3
 order=42 if g==(Q(1,7),)*8 else 48
 positions=(0,*[int(x*order/6) for x in accumulate(g)])
 assert all(Q(6*a,order)==b for a,b in zip(positions, (Q(0),*accumulate(g))))
 assert len(byrank)==(8 if order==42 else 9)
 seen.add((order,positions))
expected={(42,tuple(range(9))),(48,(0,2,3,4,5,6,7,8,10))}
for i in range(1,7):
 g=[1]*8;g[i]=2
 expected.add((48,(0,*accumulate(g))))
assert expected==seen
print('PASS',len(words),'rank words force precisely',len(seen),'regular-42 or regular-48 arc patterns.')
