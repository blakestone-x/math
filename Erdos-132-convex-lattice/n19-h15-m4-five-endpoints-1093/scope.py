"""Check every necessary four-diameter graph with at most five active endpoints."""
from collections import Counter
from generate import n,solve
from pathlib import Path
import re
assert n==15
C=Counter()
N=set()
rows=solve(4); assert len(rows)==631
for i,U in enumerate(rows):
 V=set(sum(U,()))
 assert len(V)>=5
 if len(V)>5: continue
 A={min(V)}
 while True:
  B=A|{v for e in U for u,v in (e,e[::-1]) if u in A}
  if B==A:break
  A=B
 assert A==V
 d=tuple(sorted(sum(x in e for e in U) for x in V))
 t=sum((x+1)%n in V for x in V)
 C[d,bool(t)]+=1
 category='star' if max(d)==4 else 'separated path' if t==0 else 'new'
 if category=='new':N.add(i)
 print(i,U,d,t,category)
assert C=={((1,1,1,1,4),True):1,((1,1,1,2,3),True):14,((1,1,2,2,2),True):13,((1,1,2,2,2),False):5}
s=Path(__file__).with_name('forward.txt').read_text()
assert N==set(map(int,re.findall(r'^PASS u(\d+)[: ]',s,re.M)))
assert 'PASS all 27 diameter types' in s
print('PASS 33 exact five-endpoint shapes partition into 27 new, five separated paths, and one star')
