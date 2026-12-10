from pathlib import Path
import json,base64,zlib
p=Path(__file__).resolve().parent
r=json.loads((p/'receipt.json').read_text())
assert set(r['raw'])=={f'f2-{i}' for i in range(8)}
co=[0,0,0,0,0,0,0,0,0]
for k,v in r['raw'].items():
 a,b=v.splitlines()
 a=json.loads(a.split(' ',1)[1])
 assert a['K']==8 and a['J']==int(k[3:]) and a['remaining']==0
 assert b.startswith('openzip ') and json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))==[]
 s=a['stats']['f2'];t=a['h']['f2']
 assert s[-1]==t[0]==t[1]
 for k,v in enumerate(s[:3]+t[:3]):
  co[k]+=v
 co[6]=max(co[6],t[3])
assert co==[521,328,28552,11644,11644,24907982,5739,0,0]==r['stat']['f2']
print('All eight completed disjoint shards:',co)
