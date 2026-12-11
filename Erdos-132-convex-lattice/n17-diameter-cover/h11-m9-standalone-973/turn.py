import json,sys
from math import comb
from itertools import combinations
r=json.load(sys.stdin)
def find(a):
 n=11;w=dict(zip(combinations(range(n),2),a))
 def e(i,j):return w[tuple(sorted([i%n,j%n]))]
 for L in sorted(set(a)):
  M={}
  for j in range(n):
   if e(j-1,j)==e(j,j+1)==L:M.setdefault(e(j-1,j+1),set()).add(j)
  for c,V in M.items():
   if len(V)<6:continue
   for j in sorted(V):
    if (j+1)%n not in V:continue
    x=e(j-1,j+2)
    for i in range(n):
     if e(i-1,i)<=L and e(i,i+1)<=L and e(i-1,i+1)>=x:return [L,c,sorted(V),[j-1,j,j+1,j+2],i]
 return None
for a in r["labels"]:
 z=find(a);assert z;print(z)