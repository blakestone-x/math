"""Cross-check every terminal receipt ID against explicit directed cut edge orbits."""
from pathlib import Path
from collections import Counter
import csv, json, subprocess
from generate import solve
P=Path(__file__).resolve().parent
R=solve(7)
def canon(U,N=15):
 def key(F):
  return ';'.join(sorted(','.join(map(str,sorted(e))) for e in F))
 return min(key([((i+s*a)%N,(i+s*b)%N) for a,b in U]) for i in range(N) for s in [-1,1])
groups=json.loads(subprocess.check_output(['node',str(P/'two-path-edges.cjs'),'--diff'],text=True))
K={x:k for k,v in groups.items() for x in v}
assert len(K)==1233
ids=[int(r[0]) for r in csv.reader((P/'receipts.csv').open())]
assert len(ids)==len(set(ids))==1233
rows={i:canon(R[i]) for i in ids}
assert set(rows.values())==set(K)
print('Exact canonical edge orbits match all terminal receipt IDs:',dict(Counter(K[k] for k in rows.values())))
