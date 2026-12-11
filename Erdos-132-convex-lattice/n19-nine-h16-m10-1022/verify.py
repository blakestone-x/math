from pathlib import Path
import json,subprocess,tempfile,shutil,os,gzip
from generate import solve,profilecaps,edge,n
P=Path(__file__).resolve().parent
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def saved(name):
 spec=BLOBS[name]
 data=base64.b64decode(''.join((P/part).read_text().strip() for part in spec['parts']),validate=True)
 assert len(data)==spec['size'] and hashlib.sha256(data).hexdigest()==spec['sha256']
 return data
S=json.loads((P/'summary.json').read_text());assert S=={'10':{'types':23837,'initialNodes':290052,'retryTypes':12,'retryNodes':9593,'alternateNodes':294269}}
def canon(U):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in U))for a in range(n)for s in [-1,1])
U=solve(10);caps=[profilecaps(u)for u in U];A={canon(u):c for u,c in zip(U,caps)}
J=json.loads(subprocess.check_output(['node','--max-old-space-size=512',str(P/'graph-only.cjs'),'10'],text=True));assert len(A)==len(J)==23837
for r in J:assert A.pop(canon(r['U']))==r['off']
assert not A;del A,J
outputs={k:[]for k in ['direct','retry','alternate']}
with tempfile.TemporaryDirectory(prefix='n19-h16-m10-stream-')as t:
 T=Path(t);(T/'graphs10').mkdir()
 for f in ['direct.cjs','alternate.cjs']:shutil.copy2(P/f,T/f)
 order=sorted(range(len(U)),key=lambda i:f'u{i}.json')
 for j in range(0,len(order),200):
  ids=order[j:j+200];names=[f'graphs10/u{i}.json'for i in ids]
  for i,name in zip(ids,names):(T/name).write_text(json.dumps(dict(n=n,U=U[i],D=[],off=caps[i])))
  def run(engine,names,budget):
   if not names:return ''
   return subprocess.check_output(['node','--max-old-space-size=512',engine,*names],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
  text=run('direct.cjs',names,200);outputs['direct'].append(text)
  rows=[json.loads(x)for x in text.splitlines()];assert len(rows)==len(names)
  outputs['retry'].append(run('direct.cjs',[r['path']for r in rows if r['closed']<10],20000))
  outputs['alternate'].append(run('alternate.cjs',names,20000))
  for name in names:(T/name).unlink()
for kind,pieces in outputs.items():assert ''.join(pieces)==gzip.decompress(saved(f'{kind}10.out.gz')).decode()
subprocess.run(['python3',str(P/'receipt-check.py')],check=True)
print('PASS full streamed mD10 regeneration:23837 graph/cap crosswalks;both exact rank traversals;maximum200 temporary graph inputs')
