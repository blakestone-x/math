from fractions import Fraction
from collections import defaultdict
from pathlib import Path
import json
from gaps import determinant
W=json.loads(Path('forest-open.json').read_text())
closed=set()
for path in ('gap-lp.json','recovered.json'):
 for r in json.loads(Path(path).read_text()):
  if not r['proof']: continue
  j=r['index']; assert j not in closed
  p=defaultdict(Fraction)
  for desc,f in r['proof']:
   for m,x in determinant(W[j]['word'],desc).items(): p[m]+=Fraction(f)*x
  assert p and min(p.values())>=0 and max(p.values())>0
  closed.add(j)
assert closed=={0,1,3,4}
from itertools import combinations
E=list(combinations(range(10),2)); R=dict(zip(E,W[2]['word']))
for f in (lambda i:(i+2)%10,lambda i:(-i)%10):
 assert all(R[tuple(sorted((f(i),f(j))))]==v for (i,j),v in R.items())
assert {e for e,v in R.items() if v==7}=={(i,i+5) for i in range(5)}
print('PASS: exact positive gap certificates close classes 0, 1, 3, 4.')
print('PASS: class 2 admits the required rotation and reflection; its D is a perfect matching.')
