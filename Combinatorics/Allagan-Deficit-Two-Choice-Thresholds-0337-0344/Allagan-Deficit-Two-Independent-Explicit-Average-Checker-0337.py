from pathlib import Path
from itertools import combinations,permutations
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import lcm
import json, sys
# Usage: python checker.py /path/to/certificate-directory
base=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent/'asymptotic-certificates'
patterns=[(),(3,),(3,5),(3,5,9),(3,5,9,17),(3,5,6)]
# Exponents encoded as integer digits base 8: degree <= 6, addition has no carries.
for i,E0 in enumerate(patterns):
 E=set(E0)
 data=json.loads((base/f'choiceS-cert-{i}-6.json').read_text())
 assert tuple(data['E'])==E0
 rows=[1<<j for j in range(5)] + [sum(1<<j for j in ab) for ab in combinations(range(5),2) if sum(1<<j for j in ab) not in E]+[31-e for e in sorted(E)]
 assert len(rows)==15
 units=[8**j for j in range(10)]
 U=[{0:1,**{units[j]:-1 for j,v in enumerate(rows[5:]) if v & (1<<r)}} for r in range(5)]+[{z:1} for z in units]
 @lru_cache(None)
 def prod(q):
  if not q:return {0:1}
  p=defaultdict(int)
  for a,v in prod(q[:-1]).items():
   for b,w in U[q[-1]].items():p[a+b]+=v*w
  return {a:v for a,v in p.items() if v}
 # Direct coefficient aggregation of unaveraged residual.
 co=[(tuple(a),Fraction(b)) for a,b in data['coefficients']]
 D=lcm(5,*[c.denominator for _,c in co])
 R=defaultdict(int)
 covers=0
 for subset in range(1,1<<15):
  idx=[j for j in range(15) if subset>>j&1]
  mult=[sum(bool(rows[j]&(1<<r)) for j in idx) for r in range(5)]
  if min(mult)==0 or any(not any(mult[r]==1 and rows[j]&(1<<r) for r in range(5)) for j in idx):continue
  covers+=1
  for a,v in prod(tuple(idx)).items():R[a]+=D*v
 R[0]-=D*2//5
 for a,c in co:
  assert 0<=c and len(a)<=6
  w=int(D*c)
  for b,v in prod(a).items():R[b]-=w*v
 R={a:v for a,v in R.items() if v}
 def permute(mask,p):return sum(1<<p[j] for j in range(5) if mask>>j&1)
 G=[]
 for p in permutations(range(5)):
  if {permute(m,p) for m in E}==E:
   G.append([rows.index(permute(m,p))-5 for m in rows[5:]])
 # Explicit average after expansion of the entire residual, no orbit canonicalization.
 V=defaultdict(int)
 for a,v in R.items():
  digits=[a//units[j]%8 for j in range(10)]
  for p in G:
   b=sum(digits[j]*units[p[j]] for j in range(10))
   V[b]+=v
 err=Fraction(sum(abs(v) for v in V.values()),D*len(G))
 assert err==Fraction(data.get('error_bound',0)),(i,err,data.get('error_bound'))
 assert err<=Fraction(1,10000)
 print(i,covers,len(G),len(V),err,flush=True)
print('PASS independent exponent-digit polynomial expansion and explicit full group averaging')

