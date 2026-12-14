from itertools import combinations, product
from fractions import Fraction as F
assert F(16,15)>10*F('.105') and 7*F('.105')<1
A,I,B=12,9,7
for f,min_g,min_M in [(0,4,7),(1,5,8),(2,6,9)]:
 assert 22-(I+2+B-f)==min_g and 22-(2+B-f+6)==min_M
assert max(f for f in range(8) if I+2+B-f+6>=22)==2
assert min(j for j in range(B+1) if 9+B+j>=22)==6
assert all(any(set(range(k,k+4))<=set(J) for k in range(1,6))
           for size in (7,8) for J in combinations(range(1,9),size))
print("original counts, safe connected min thresholds and four-run cap: exact")
for fans in ((1,1),(1,8),(8,8)):
 edges=[]; hidden={i:[] for i in range(1,9)}
 for v,j in zip((10,11),fans): hidden[j].append(v)
 for i in range(9):
  edges.append((i+1,i) if i%2 else (i,i+1))
  for v in hidden.get(i+1,[]):
   edges.append((i+1,v) if i%2 else (v,i+1))
 marks=[]
 for a,b,c in zip(edges,edges[1:],edges[2:]):
  if a[0]!=b[0] and b[1]!=c[1]: marks.append((a[0],c[1]))
  if a[1]!=b[1] and b[0]!=c[0]: marks.append((a[1],c[0]))
 assert len(marks)==7
 marks.extend(((0,8),(1,9)))
 count=0
 for P in combinations(range(10),5):
  M=set(P)|{10,11}
  if any(set(e)<=M for e in edges): continue
  assert all((0 if j==1 else 9) in M for j in set(fans))
  assert any(set(e)<=M for e in marks)
  count+=1
 print("ornament fans", *fans, "f=0 independent matched boards:", count)
plain_counts=[(6,3),(7,4)]
assert all(6-(8-L)>p for L,p in plain_counts)
print("f=2 forces both plain parities; actual f=0 switch/leg slots: exact")
