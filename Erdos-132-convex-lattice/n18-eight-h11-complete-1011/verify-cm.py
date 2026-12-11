from itertools import combinations
from fractions import Fraction
from collections import defaultdict
from pathlib import Path
import json
from gaps import determinant
W=json.loads(Path('forest-open.json').read_text())
closed=set()
for path in ('gap-lp.json','recovered.json'):
 for r in json.loads(Path(path).read_text()):
  if not r['proof']:continue
  j=r['index'];assert j not in closed
  p=defaultdict(Fraction)
  for desc,f in r['proof']:
   for m,x in determinant(W[j]['word'],desc).items():p[m]+=Fraction(f)*x
  assert p and min(p.values())>=0 and max(p.values())>0
  closed.add(j)
left=sorted(set(range(len(W)))-closed)
assert len(closed)==20 and left==[18]
w=W[18]['word'];E=list(combinations(range(11),2));R=dict(zip(E,w));V=set(range(11))-{1};Z=[]
for a,b,c,d in combinations(range(11),4):
 if R[a,c]==R[b,d] and (R[a,b]==R[c,d] or R[a,d]==R[b,c]):
  S={a,b,c,d};i=0
  while i<len(Z):
   if len(S&Z[i])>=3:S|=Z.pop(i);i=0
   else:i+=1
  Z.append(S)
assert V in Z and sum(v==8 and set(e)<=V for e,v in R.items())==9
print('PASS 20 exact positive combinations; last class has nine diameters within ten proven cocircular sites.')
