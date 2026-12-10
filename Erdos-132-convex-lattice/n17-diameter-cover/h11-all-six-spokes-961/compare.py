"""Compare complete independent grouping tables, including each degree and component stratum."""
from pathlib import Path
from ast import literal_eval
import json
h=Path(__file__).resolve().parent
A={}
for line in (h/'python-census.out').read_text().splitlines():
 m,v=line.split(' ',1); A[int(m)]={','.join(map(str,key)):count for key,count in literal_eval(v)}
B={}
for line in (h/'js-census.out').read_text().splitlines():
 m,v=line.split(' ',1); B[int(m)]=json.loads(v)
assert A==B and sorted(A)==list(range(4,11))
groups=[(sum(z.values()),max(int(t.split(',')[-1]) for t in z)) for _,z in sorted(A.items())]
assert [g[0] for g in groups]==[10,91,373,833,834,432,88]
assert all(int(t.split(',')[1])==2 for v in A.values() for t in v)
assert max(g[1] for g in groups)==6
print('2661 shapes; all joint capacity/degree/component groups agree, maximum per-site second-degree 2')
