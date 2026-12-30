#!/usr/bin/env python3
from math import comb
from collections import Counter
def signs(r,S):
 s=min(S); c=r-s; L=(r+c-1)//c
 alpha=[sum((-1)**(t-u)*comb(t,u) for u in S if u<=t) for t in range(r+1)]
 states={(0,1)}
 for _ in range(L):
  states={(v+d,z*(1 if alpha[r-d]>0 else -1))
          for v,z in states for d in range(c+1)
          if v+d<=r and alpha[r-d]}
 return L,{z for v,z in states if v==r}
expected={2:{2:1},3:{2:2,3:1},4:{2:6,4:1},5:{2:12,3:2,5:1},6:{2:28,3:2,6:1}}
for r in range(2,7):
 count=Counter()
 for mask in range(1,1<<(r-1)):
  S={j for j in range(1,r) if mask>>(j-1)&1}
  L,z=signs(r,S)
  assert len(z)==1,(r,S,z)
  count[L]+=1
 assert dict(count)==expected[r]
 print(r, sorted(count.items()), 'all',sum(count.values()),'PASS')

