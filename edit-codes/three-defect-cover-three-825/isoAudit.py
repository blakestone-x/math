from functools import lru_cache
from collections import defaultdict,Counter
from itertools import permutations
import sys
@lru_cache(None)
def dec(i):
 return tuple((i>>(2*j))&3 for j in range(5,-1,-1))
@lru_cache(None)
def geo(a,b):
 x,y=dec(a),dec(b)
 m=sum(i==j for i,j in zip(x,y))
 p=list(range(7))
 for i,u in enumerate(x,1):
  q=[i]
  for j,v in enumerate(y):q.append(min(q[-1]+1,p[j+1]+1,p[j]+(u!=v)))
  p=q
 return m,p[6]==6-m
def audit(path,r):
 C=set()
 for l in open(path):
  if l.startswith('HALF: '): C.add(tuple(map(int,l[6:].split())))
 counts=Counter(); usable=Counter(); counts2=Counter(); P=tuple(permutations(range(4)))
 tab=[[sum(p[z]<<(2*(5-j)) for j,z in enumerate(dec(i))) for i in range(4096)] for p in P]
 for a in C:
  assert len(a)==len(set(a))==9 and tuple(sorted(a))==a
  assert min(tuple(sorted(g[x] for x in a)) for g in tab)==a
  assert all(sorted(Counter(dec(x)[i] for x in a).values())==[2,2,2,3] for i in range(6))
  t=0; b=0; active=set()
  for i in range(9):
   for j in range(i+1,9):
    k,ok=geo(a[i],a[j]);assert ok and 0<=k<=2
    t+=k==2;b+=k==0
    if k!=1:active.update([i,j])
  ni=9-len(active);assert ni>=r and t==b
  counts[t]+=1;counts2[t,ni]+=1
 print('canonical balanced and scalar-edit-geodesic halfsets:',len(C),'pair distances independently audited:',geo.cache_info().currsize)
 print('by defect and isolated-row counts:',sorted(counts2.items()))
if __name__=='__main__':audit(sys.argv[1],int(sys.argv[2]))
