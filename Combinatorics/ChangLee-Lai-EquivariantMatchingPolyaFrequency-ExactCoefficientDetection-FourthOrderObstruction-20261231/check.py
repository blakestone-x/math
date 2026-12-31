#!/usr/bin/env python3
from functools import lru_cache
from itertools import permutations
from collections import Counter
E1=((1,8),(2,7),(3,6),(3,10),(4,5),(4,9),(5,9),(6,10),(7,9),(7,10),(8,9),(8,10))
E2=((1,8),(1,9),(2,7),(3,6),(3,10),(4,5),(4,9),(5,9),(6,10),(7,9),(7,10),(8,10))
P=[(p,(-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))) for p in permutations(range(4))]

def run(E,expected):
 n=len(E); full=(1<<n)-1
 by_size=[[] for _ in range(n+1)]
 for mask in range(1<<n):
  used=set(); good=True
  for i,(u,v) in enumerate(E):
   if mask>>i&1:
    if u in used or v in used:good=False;break
    used.update((u,v))
  if good:by_size[mask.bit_count()].append(mask)
 @lru_cache(None)
 def coefficient(rest, sizes):
  if not sizes:return int(rest==0)
  if sizes[0]<0 or sizes[0]>n:return 0
  return sum(coefficient(rest^m,sizes[1:]) for m in by_size[sizes[0]] if m&rest==m)
 group=Counter()
 for p,sgn in P:
  sizes=tuple(sorted(3+p[i]-i for i in range(4)))
  group[sizes]+=sgn
 total=0
 for sizes,sgn in sorted(group.items()):
  c=coefficient(full,sizes); total+=sgn*c
  if sgn and c:print('  ',sizes,sgn,c,sgn*c)
 assert total==expected,(total,expected)
 # Independently compute virtual-character Fourier coefficient over all swaps.
 # For g with swap mask s, a matching fixed by g uses only unswapped edge copies.
 # Each usable edge has two copies; a k-matching has 2^k fixed lifts.
 fourier=0
 for s in range(1<<n):
  allowed=full^s
  vals=[(1<<k)*sum(m&allowed==m for m in B) for k,B in enumerate(by_size)]
  det=0
  for p,sgn in P:
   prod=1
   for i in range(4):
    k=3+p[i]-i
    prod*=vals[k] if 0<=k<=n else 0
   det+=sgn*prod
  fourier+=(-1)**s.bit_count()*det
 assert fourier==(1<<n)*expected,(fourier,expected)
 print('PASS',len(E),'edges; weighted squarefree',total,'character Fourier numerator',fourier,'multiplicity',fourier//(1<<n))
run(E1,-64)
run(E2,-40)
