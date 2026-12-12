import hashlib,json,re
from pathlib import Path
def js(x):return json.dumps(x,separators=(',',':'))
def sh(b):return hashlib.sha256(b).hexdigest()
rows=[]
for i in range(1,18):
 b=json.loads(Path(f'block59-{i}.ndjson').read_text())
 assert b['selector']=='59' and b['block']==i and b['item']['lo']==len(rows)
 z=b['rows']
 assert sh(''.join(js(r)+'\n' for r in z).encode())==b['item']['rowDigest']
 rows+=z
assert len(rows)==1284 and rows[340]['V']==[59,101,2477] and rows[340]['slots']==3
m=json.loads(Path('p59-bounded-selectors.json').read_text()); assert len(m)==41
meta=[]; seen=set(); cursor=0
for j,(lo,hi,n,t,dig) in enumerate(m,1):
 assert lo==cursor; cursor=hi
 s=rows[lo:hi]
 if lo<=340<hi:s.pop(340-lo)
 data=''.join(js(r)+'\n' for r in s).encode()
 assert len(s)==n<=80 and sum(r['slots'] for r in s)==t<=55000 and sh(data)==dig
 keys={tuple(r['V']) for r in s}; assert len(keys)==n and not seen&keys
 seen.update(keys)
 c=[sum(r[k] for r in s) for k in ('first','honly','windows','slots')]
 z=[max(r[k] for r in s) for k in ('zMax','powerBits','slots')]
 meta.append(dict(range=[lo,hi],supports=n,first=s[0]['V'],last=s[-1]['V'],counts=c,ceilings=z,bytes=len(data),inputDigest=dig))
 Path(f'b{j}.ndjson').write_bytes(data)
assert cursor==1284 and len(seen)==1283 and sum(x['counts'][-1] for x in meta)==2033551
print(f'Authenticated {len(seen)} supports in {len(meta)} blocks; {sum(x["counts"][-1] for x in meta)} slots. Original index 340 omitted.')
