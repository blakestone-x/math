"""Independent enumeration from a forced inactive chord, not from all hull edge subsets."""
from itertools import combinations,product
import json
from pathlib import Path
N=11
def canon(U):
 return min(tuple(sorted(tuple(sorted(((s*a+j)%N,(s*b+j)%N))) for a,b in U))
            for j in range(N) for s in (-1,1))
def generate(m):
 raw=[]
 for z in range(6,11):
  A=[1,2,3,4];B=[v for v in range(6,11) if v!=z]
  matched=list(zip(A,B))
  for gaps in combinations(range(3),m-4):
   for signs in product((0,1),repeat=len(gaps)):
    ext=[(A[i+s],B[i+1-s]) for i,s in zip(gaps,signs)]
    raw.append(matched+ext)
 return raw
raw=generate(6)
assert len(raw)==60
L={canon(u) for u in raw}
rows=json.loads(Path('census.json').read_text())['rows']
T={canon(x['U']) for x in rows if x['C']}
assert len(T)==26 and L==T
print('PASS 60 labeled forced-chord skeletons give exactly the same 26 viable dihedral orbits')
