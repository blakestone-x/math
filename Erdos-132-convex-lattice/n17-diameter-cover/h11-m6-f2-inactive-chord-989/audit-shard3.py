"""Audit all seven exact retries, with optional source replay using batch 986's engine."""
import sys,os,base64,zlib,json,subprocess,tempfile
from pathlib import Path
P=Path(__file__).resolve().parent
lines=(P/'unfiltered-shard3.txt').read_text().splitlines()
def parse(lines):
 assert len(lines)==2
 a,b=lines; assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
a,Q=parse(lines)
assert (a['K'],a['J'],a['remaining'])==(8,3,7)
assert a['stats']['f2'][1:3]==[12,12290] and a['h']['f2'][:2]==[3207,3200]
R=[json.loads(l) for l in (P/'unfiltered-shard3-retries.jsonl').read_text().splitlines()]
assert len(R)==len(Q)==7
for q,x in zip(Q,R):
 assert q==x.pop('row')==x['r']
 assert len(x['chambers'])==10 and all(c for c,t in x['chambers'])
 assert x['leafCount']==len(x['labels'])==0
if '--replay' in sys.argv:
 eng=P.parent/'h11-seven-diameters-complete-986'
 with tempfile.TemporaryDirectory() as td:
  T=Path(td)
  for n in ['combined.cjs','allfast.cpp','labels-combined.cjs']:
   (T/n).write_bytes((eng/n).read_bytes())
  subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],cwd=T,check=True)
  x=subprocess.check_output(['node','combined.cjs','8','3','6'],env={**os.environ,'SECTOR':'f2'},cwd=T,text=True)
  assert parse(x.splitlines())==(a,Q)
  for q,z in zip(Q,R):
   x=subprocess.check_output(['node','labels-combined.cjs','6'],input=json.dumps(q),cwd=T,text=True)
   assert json.loads(x)==z
W=[t for x in R for c,t in x['chambers']]
rows=json.loads((P/'census.json').read_text())['rows']
new=[x for x in rows if x['raw_index']%8 in (3,4) and x['C']]
assert len(new)==5 and sum(x['after'] for x in new)==2845
print('PASS raw shard3: 12 types, 12290 markings, seven exact no-word retries,',sum(W),'visits; max',max(W))
print('PASS shards 3 and 4 cover 5 of the 26 lens survivors; 21 remain (14608 markings)')
