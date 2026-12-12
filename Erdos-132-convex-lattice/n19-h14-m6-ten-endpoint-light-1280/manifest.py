"""Usage: node independent.cjs 6 >masks.json; python3 -B manifest.py >coverage.tsv.
Python-independent full type selector; cap/mask counts from separate JS census.
--subset independently replays all positive JS rows with at most 200 masks."""
import hashlib,json,sys
from pathlib import Path
from collections import Counter
P=Path(__file__).resolve().parent
sys.path.insert(0,str(P))
from generate import solve,fullmasks
def key(U):
 return min(tuple(sorted(tuple(sorted(((k+s*a)%14,(k+s*b)%14))) for a,b in U)) for s in (-1,1) for k in range(14))
R=solve(6)
J=json.loads((P/'masks.json').read_bytes())
J={key(r['U']):(r['off'],r['count']) for r in J}
A={i:U for i,U in enumerate(R) if len(set(sum(U,())))==10}
assert len(R)==9409 and len(A)==len(J)==1246
assert hashlib.sha256((','.join(map(str,A))+'\n').encode()).hexdigest()=='150492f926149ba7cca584ac5b9f2152fd1ba4c807ed557444f0e6723c3f094f'
if '--subset' in sys.argv:
 from spoke_cap import evaluate
else:print('id\tdegree_max\toff_cap\traw_masks\tdiameter_edges')
for i,U in A.items():
 off,n=J.pop(key(U)); d=max(Counter(sum(U,())).values())
 if '--subset' in sys.argv:
  if 0<n<=200:
   L=fullmasks(U,20-off); assert len(L)==n
   old,new,joint,c=evaluate(U,L);assert old==off
   print(i,n,joint,c['pass'],flush=True)
 else:print(i,d,off,n,','.join('%d-%d'%e for e in U),sep='\t')
assert not J
