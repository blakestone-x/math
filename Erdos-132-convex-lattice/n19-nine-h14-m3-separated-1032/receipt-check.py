from pathlib import Path
import gzip,json
P=Path(__file__).resolve().parent
S=json.loads((P/'summary.json').read_text());assert S=={'174':[107847,82842,145,74,8248,0,0],'175':[134764,97684,1341,664,52412,0,0],'177':[134764,108400,1653,822,163076,8,77832],'181':[143967,189470,14514,7123,1793761,47,384622]}
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def text(i,k):
 r=BLOBS[f'u{i}-{k}.gz']
 data=base64.b64decode(''.join((P/part).read_text().strip() for part in r['parts']),validate=True)
 assert len(data)==r['size'] and hashlib.sha256(data).hexdigest()==r['sha256']
 return gzip.decompress(data).decode()
for i,(masks,visits,residuals,nt,initial,retries,rv)in S.items():
 G=json.loads(text(i,'grouped.json'));T=json.loads(text(i,'terminal-inputs.json'))
 assert sum(r['masks']for r in G)==masks and sum(int(r['out'].split('group visits ')[1].split()[0])for r in G)==visits
 assert sum(len(r['residual'])for r in G)==residuals
 import itertools
 pairs=list(itertools.combinations(range(14),2));inds=sorted({tuple(sorted(r['D']))for g in G for r in g['residual']})
 assert len(inds)==len(T)==nt
 for d,z in zip(T,inds):assert d==dict(n=14,U=G[0]['U'],D=[list(pairs[k])for k in z],off=5)
 A={}
 for kind in ['forward.txt','reverse.txt']:
  rows=[json.loads(s)for s in text(i,kind).splitlines()];assert len(rows)==nt and sum(r['nodes']for r in rows)==initial
  D={r['path']:r for r in rows};assert len(D)==nt
  assert set(D)=={f'u{i}-t{j}.json'for j in range(nt)}
  todo=[r['path']for r in rows if r['closed']<10];assert len(todo)==retries
  for r in rows:assert r['U']==G[0]['U']and r['off']==5 and len(r['opens'])==10-r['closed']
  if A:assert set(A)==set(todo)
  A=todo
  if retries:
   k='retry.txt'if kind=='forward.txt'else'retryreverse.txt'
   R=[json.loads(s)for s in text(i,k).splitlines()];assert [r['path']for r in R]==todo and sum(r['nodes']for r in R)==rv
   assert all(r['closed']==10 and not r['opens']and r['U']==G[0]['U']and r['off']==5 for r in R)
  else:assert all(r['closed']==10 and not r['opens']for r in rows)
print('PASS fixed exact receipts:4 types;521342 masks;478396 grouped visits;17653 residual rows;8683 terminal masks;all86830 chambers covered in both orders;55 cutoffs explicitly reconciled.')
