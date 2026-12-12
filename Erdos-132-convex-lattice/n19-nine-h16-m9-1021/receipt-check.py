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
S=json.loads((P/'summary.json').read_text());assert S['m']==9 and S['types']==19398 and S['initialNodes']==308192 and S['retryTypes']==43 and S['retryNodes']==64875 and S['alternateNodes']==357515 and S['fallbackNodes']==93116
r={k:[json.loads(x)for x in gzip.decompress(saved(f'{k}9.out.gz')).decode().splitlines()]for k in ['direct','retry','alternate']}
A={x['path']:x for x in r['direct']};B={x['path']:x for x in r['retry']};C={x['path']:x for x in r['alternate']}
assert len(A)==len(C)==19398 and len(B)==43 and set(C)==set(A)
assert set(B)=={p for p,x in A.items()if x['closed']<10}
target='graphs9/u6824.json'
assert [x for x in r['retry']if x['closed']<10]==S['unresolved']
assert [x for x in r['alternate']if x['closed']<10]==S['alternateUnresolved']
assert {p for p,x in B.items()if x['closed']<10}=={target}=={p for p,x in C.items()if x['closed']<10}
for p,a in A.items():
 assert len(a['U'])==9 and C[p]['U']==a['U']and C[p]['off']==a['off']
 if p in B:assert B[p]['U']==a['U']and B[p]['off']==a['off']
 if p!=target:
  b=B.get(p,a);assert b['closed']==10 and not b['opens']and C[p]['closed']==10 and not C[p]['opens']
for k,f in [('direct','initialNodes'),('retry','retryNodes'),('alternate','alternateNodes')]:assert sum(x['nodes']for x in r[k])==S[f]
u=json.loads((P/'u6824.json').read_text());v=json.loads((P/'dfirst.out').read_text())
assert v['U']==u['U']==A[target]['U']and v['off']==u['off']==A[target]['off']==6
assert v['closed']==10 and v['opens']==[]and v['nodes']==93116
assert {(x['c'],x['nodes'])for x in B[target]['opens']}=={(0,20000),(1,20000)}
print('PASS19398 independently enumerated graphs;standard complete closures exceptu6824;rank8-first fallback closes all10targetchambers in93116visits;all193980cases covered')
