from pathlib import Path
from functools import lru_cache
from math import comb
from hashlib import sha256
import json
SRC=Path('census.txt').read_bytes()
assert sha256(SRC).hexdigest()=='7693fb79b00cbbb89c6518bd9d1010df62ad72bd2d695b0b0c6cfb993edbc9ba'
def ccount(active,C,n):
 @lru_cache(None)
 def go(a,k):
  if k==0:return 1
  if k>a.bit_count():return 0
  D=[((C[i]&a).bit_count(),i) for i in range(n) if a>>i&1]
  power,i=max(D)
  if power==0:return comb(a.bit_count(),k)
  b=a^(1<<i)
  return go(b,k)+go(b&~C[i],k-1)
 return go(active,11)
def analyze(z,g,edges):
 n=16;m=24;adj=[set() for _ in range(n)];idx={}
 for k,(a,b) in enumerate(edges):adj[a].add(b);adj[b].add(a);idx[(a,b)]=idx[(b,a)]=k
 def cycles(k):
  def go(s,seq):
   if len(seq)==k:
    if s in adj[seq[-1]] and seq[1]<seq[-1]:yield seq
    return
   for j in sorted(adj[seq[-1]]):
    if j>s and j not in seq:yield from go(s,seq+(j,))
  for a in range(n):yield from go(a,(a,))
 def clean(ring):
  k=len(ring);S=set(ring)
  ports=[]
  for j,v in enumerate(ring):
   w=adj[v]-S
   if len(w)!=1:return None
   ports.append(next(iter(w)))
  if len(set(ports))!=k:return None
  seen={ports[0]};st=list(seen)
  while st:
   for x in adj[st.pop()]-S-seen:seen.add(x);st.append(x)
  if len(seen)!=n-k:return None
  return [idx[v,ring[(j+1)%k]] for j,v in enumerate(ring)],[idx[v,p] for v,p in zip(ring,ports)]
 q=list(cycles(4));p=list(cycles(5))
 assert (g==4)==bool(q)
 banned=0; C=[0]*m; used=0
 def link(i,j):
  assert i!=j
  C[i]|=1<<j;C[j]|=1<<i
 for row in q:
  x=clean(row);assert x is not None
  sides,ports=x
  for i in sides:banned|=1<<i
  link(ports[0],ports[2]);link(ports[1],ports[3])
 active=((1<<m)-1)^banned
 sc=ccount(active,C,m)
 for row in p:
  x=clean(row)
  if x is None:continue
  used+=1;sides,ports=x
  for i in range(5):
   for j in range(i+1,5):link(sides[i],sides[j])
   for j in (i,(i+1)%5,(i+3)%5):link(sides[i],ports[j])
 pc=ccount(active,C,m)
 assert pc<=sc<=comb(24,11)
 return [z,g,len(q),len(p),used,banned,C,sc,pc]
rows=[]
for l in SRC.decode().splitlines():
 if l.startswith('SEED '):
  _,z,g,*E=l.split()
  rows.append(analyze(int(z),int(g),[tuple(map(int,e.split('-'))) for e in E]))
assert len(rows)==607
data=''.join(json.dumps(x,separators=(',',':'))+'\n' for x in rows).encode()
Path('gate-rows.ndjson').write_bytes(data)
print('all',len(rows),sum(r[7] for r in rows),sum(r[8] for r in rows),sha256(data).hexdigest())
for k in (4,5):
 t=[r for r in rows if r[1]==k];p=[r for r in t if r[8]]
 print(k,len(t),len(p),sum(r[7] for r in t),sum(r[8] for r in t),max(r[8] for r in t),[(r[0],r[8],r[4]) for r in sorted(p,key=lambda x:x[8])[:8]])
