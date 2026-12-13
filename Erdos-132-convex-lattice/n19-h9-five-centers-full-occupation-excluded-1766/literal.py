from itertools import combinations
from collections import Counter
pairs=[(i,j) for j in range(9) for i in range(j)]
allmask=(1<<36)-1
def idx(a,b):return 1<<(max(a,b)*(max(a,b)-1)//2+min(a,b))
def bits(b):
 while b:
  v=b&-b
  yield v.bit_length()-1
  b-=v
def diag(e,f):
 a,b=pairs[e];c,d=pairs[f]
 if len({a,b,c,d})<4 or (a<c<b)!=(a<d<b):return 0
 i,j,k,l=sorted([a,b,c,d])
 return idx(i,k)|idx(j,l)
Q=[[diag(i,j) for j in range(36)] for i in range(36)]
adj=[sum(1<<f for f in range(36) if not Q[e][f]) for e in range(36)]
def gen(d,b):
 if d.bit_count()>=4:yield d
 while b:
  z=b&-b;b-=z
  yield from gen(d|z,b&adj[z.bit_length()-1])
def cl(k,b,c):
 if k.bit_count()>=5:yield k
 if k.bit_count()<7:
  while b:
   z=b&-b;b-=z
   yield from cl(k|z,b&c[z.bit_length()-1],c)
CT=Counter()
for g in gen(0,allmask):
 active=set();c=set();rays={}
 for i in range(9):
  h=[j%9 for j in range(i+1,i+9) if idx(i,j%9)&g];rays[i]=h
  if h:active.add(i);c.update((h[0],h[-1]))
 if len(active)<8 or len(c)!=5:continue
 b=sum(1<<e for e in range(36) if not (g>>e)&1 and all((Q[e][f]&g)==Q[e][f] for f in bits(g)))
 compat={e:sum(1<<f for f in bits(b) if not Q[e][f] or Q[e][f]&g) for e in bits(b)}
 for u in cl(0,b,compat):
  if any(sum(bool(idx(i,j)&u) for j in c)>1 for i in set(range(9))-active):continue
  ok=True
  for i in active:
   h=[j%9 for j in range(i+1,i+9) if idx(i,j%9)&(g|u)]
   if any(j in c and idx(i,j)&u for j in h[1:-1]):ok=False;break
  if not ok:continue
  n=sum(len(rays[i])>1 for i in c)
  CT[n,u.bit_count()]+=1
print('literal by (pivots,marks)',sorted(CT.items()))
