from pathlib import Path
import gzip,json
P=Path(__file__).resolve().parent
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def saved(name):
 spec=BLOBS[name]
 data=base64.b64decode(''.join((P/part).read_text().strip() for part in spec['parts']),validate=True)
 assert len(data)==spec['size'] and hashlib.sha256(data).hexdigest()==spec['sha256']
 return data
S=json.loads((P/'summary.json').read_text())
assert {int(m):r['types']for m,r in S.items()}=={10:23837}
for m,st in S.items():
 def read(p):return [json.loads(x)for x in gzip.decompress(saved(f'{p}{m}.out.gz')).decode().splitlines()]
 a,b,c=read('direct'),read('retry'),read('alternate')
 assert len(a)==len(c)==st['types']
 A={r['path']:r for r in a};assert len(A)==len(a)
 B={r['path']:r for r in b};C={r['path']:r for r in c};assert len(B)==len(b)and set(C)==set(A)
 assert set(B)=={p for p,r in A.items()if r['closed']<10}
 for p,r in A.items():
  assert len(r['U'])==int(m)and 0<=r['closed']<=10 and len(r['opens'])==10-r['closed']
  assert C[p]['U']==r['U']and C[p]['off']==r['off']and C[p]['closed']==10 and not C[p]['opens']
  if p in B:assert B[p]['U']==r['U']and B[p]['off']==r['off']and B[p]['closed']==10 and not B[p]['opens']
  else:assert r['closed']==10 and not r['opens']
 assert dict(types=len(a),initialNodes=sum(r['nodes']for r in a),retryTypes=len(b),retryNodes=sum(r['nodes']for r in b),alternateNodes=sum(r['nodes']for r in c))==st
 print('PASS',m,st)
assert sum(s['types']for s in S.values())==23837
print('PASS all238370 graph/chamber cases closed in both traversals;12 initial unresolved graphs reconciled by complete retries')
