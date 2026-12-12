import json,base64,zlib,hashlib
from pathlib import Path
M=json.loads(Path('packed.json').read_text())
def load(k):
 h=M[k];raw=zlib.decompress(base64.b64decode(''.join(Path(p).read_text().strip()for p in h['parts']),validate=True))
 assert hashlib.sha256(raw).hexdigest()==h['sha256']
 obj=json.loads(raw)
 if Path(k).exists():assert json.loads(Path(k).read_text())==obj
 return obj
J=load('result.json');P=load('audit-rows.json');L=J[-1]
assert len(J)-1==42 and all(r['total']==0 for r in J[:-1])
assert L['works']==3570 and L['fails']==0 and L['survival']==0
assert len(P)==3570 and all(r['survivors']==0 for r in P)
assert L['candidateCounts']==[r['candidates'] for r in P]
assert sum(r['multiset_choices'] for r in P)==2661570
print('PASS3570 row-by-row matched marked lattice cases;2661570 independent Python multisets;42 polygon cases;zero survivors.')
